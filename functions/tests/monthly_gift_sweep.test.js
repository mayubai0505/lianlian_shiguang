'use strict';
const test=require('node:test');
const assert=require('node:assert/strict');
const {createMonthlyGiftSweep}=require('../src/notifications/monthly_gift_sweep');
const base='artifacts/lianlianshiguang';
const cfg=base+'/monthly_gift_config/v1';
const elig=base+'/monthly_gift_eligibility/';
const mail=uid=>`users/${uid}/mailbox/collectible_gift_monthly_v1`;
const refs=['frame','background','sticker_good_morning','sticker_good_night','sticker_miss_you','sticker_hug','sticker_hard_work','sticker_yay','sticker_sad','sticker_with_you'].map(itemId=>({eventId:'monthly_gifts_v1',itemId}));
function fixture({enabled=true,active=true,invalid=false,exclude=[],planFails=false,planNoop=false}={}) {
  const store=new Map([[cfg,{enabled,items:refs,sweepExcludedUids:exclude}]]);
  const add=(uid,state={eligible:true,issued:false},user={flowerPoints:250,monthlySubEndDate:'2020-01-01'})=>{store.set(elig+uid,state);if(user)store.set('users/'+uid,user);};
  function ref(path){return {path,id:path.split('/').pop(),collection:name=>col(path+'/'+name),get:async()=>snap(path)};}
  function snap(path){return {ref:ref(path),id:path.split('/').pop(),exists:store.has(path),data:()=>store.get(path)};}
  function col(path){return {doc:id=>ref(path+'/'+id),where:(field,op,value)=>{
    assert.equal(field,'issued');assert.equal(op,'==');assert.equal(value,false);
    function page(after){return {startAfter:s=>page(s.id),get:async()=>{
      const docs=[...store.keys()].filter(p=>p.startsWith(path+'/') && !p.slice(path.length+1).includes('/') && store.get(p).issued===false).map(snap).sort((a,b)=>a.id<b.id?-1:a.id>b.id?1:0).filter(s=>!after||s.id>after).slice(0,100);
      return {docs,empty:docs.length===0,size:docs.length};
    }}}return {limit:n=>{assert.equal(n,100);return page();}};
  }};}
  const db={collection:col,runTransaction:async fn=>{const writes=[];const tx={get:r=>r.get(),set:(r,value)=>writes.push(()=>store.set(r.path,{...store.get(r.path),...value})),create:(r,value)=>writes.push(()=>{assert.ok(!store.has(r.path));store.set(r.path,value);})};const out=await fn(tx);writes.forEach(w=>w());return out;}};
  const helpers={catalogItems:async()=>invalid?null:refs.map(r=>({...r,itemType:r.itemId==='frame'?'avatar_frame':r.itemId==='background'?'chat_background':'sticker'})),prepareMonthlyGift:async({tx,userRef,purchased,preview})=>{assert.equal(purchased,undefined);assert.equal(preview,false);if(planFails)throw Error('mock failure');if(planNoop)return ()=>{};return ()=>{tx.set(ref(elig+userRef.id),{issued:true});tx.create(ref(mail(userRef.id)),{attachments:refs});};}};
  const run=createMonthlyGiftSweep({db,FieldValue:{},helpers,isActive:()=>active,logger:{info(){},warn(){},error(){}}});
  return {store,add,run};
}
test('pending expired member receives all items, purchase data untouched; rerun no duplicate',async()=>{const f=fixture();f.add('a');const before={...f.store.get('users/a')};assert.equal((await f.run()).issued,1);assert.equal(f.store.get(mail('a')).attachments.length,10);assert.deepEqual(f.store.get('users/a'),before);assert.equal((await f.run()).issued,0);});
test('disabled and pre-launch make no writes',async()=>{for(const options of [{enabled:false},{active:false}]){const f=fixture(options);f.add('a');assert.equal((await f.run()).issued,0);assert.equal(f.store.get(elig+'a').issued,false);}});
test('invalid catalog refuses delivery',async()=>{const f=fixture({invalid:true});f.add('a');await assert.rejects(f.run(),/catalog invalid/);assert.equal(f.store.has(mail('a')),false);});
test('already issued, owner exclusion, existing mail, invalid eligibility, deleted and missing user',async()=>{const f=fixture({exclude:['owner']});f.add('owner');f.add('already',{eligible:true,issued:true});f.add('existing');f.store.set(mail('existing'),{claimed:true});f.add('bad',{eligible:false,issued:false});f.add('deleted',undefined,{accountDeleteRequested:true});f.add('missing',undefined,null);const s=await f.run();assert.equal(s.issued,0);assert.equal(s.excluded,1);assert.equal(s.review,4);assert.equal(f.store.get(mail('existing')).claimed,true);});
test('paginates beyond 100 records',async()=>{const f=fixture();for(let i=0;i<205;i++)f.add(String(i).padStart(4,'0'));assert.equal((await f.run()).issued,205);});
test('transaction failure is reported, no false success',async()=>{const f=fixture({planFails:true});f.add('a');await assert.rejects(f.run(),/incomplete/);assert.equal(f.store.has(mail('a')),false);});
test('no-op plan is flagged for review',async()=>{const f=fixture({planNoop:true});f.add('a');assert.equal((await f.run()).review,1);assert.equal(f.store.has(mail('a')),false);});
