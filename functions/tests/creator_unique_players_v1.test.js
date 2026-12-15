'use strict';
const {test}=require('node:test');
const assert=require('node:assert/strict');
const {createCreatorUniquePlayers,eligible,markerId}=require('../src/creator/unique_players_v1');
const d={userId:'p1',characterId:'c1',billingType:'chat',isRegenerate:false,isContinue:false,referralEligible:true};
function mock(){
 const store=new Map(); const root='artifacts/app/';
 const ref=path=>({path,collection:n=>ref(path+'/'+n),doc:n=>ref(path+'/'+n),get:async()=>snap({path})});
 const snap=r=>({exists:store.has(r.path),data:()=>store.get(r.path)});
 const db={collection:n=>ref(n),runTransaction:async fn=>{
  const pending=[]; const out=await fn({get:async r=>snap(r),create:(r,v)=>pending.push(()=>{assert(!store.has(r.path));store.set(r.path,v)}),set:(r,v)=>pending.push(()=>{const old=store.get(r.path)||{}; const next={...old};for(const [k,x] of Object.entries(v))next[k]=x&&x.inc!==undefined?(next[k]||0)+x.inc:x;store.set(r.path,next)})});
  pending.forEach(f=>f());return out;
 }};
 store.set(root+'public_characters/c1',{createdBy:'owner',isPublic:true});
 store.set('users/owner',{creatorStatus:'approved',creatorVerified:true,creatorDashboardEnabled:true});
 class HttpsError extends Error{constructor(code,msg){super(msg);this.code=code}}
 return {store,root,api:createCreatorUniquePlayers({db,APP_ID:'app',FieldValue:{increment:inc=>({inc}),serverTimestamp:()=>1},HttpsError})};
}
test('one account, repeated events and multiple sessions count once',async()=>{const {api,store,root}=mock();assert.equal(await api.record('e1',d),true);assert.equal(await api.record('e2',{...d,sessionId:'another'}),false);assert.equal(store.get(root+'creator_unique_stats_v1/c1').uniquePlayerCount,1)});
test('two different accounts count twice',async()=>{const {api}=mock();await api.record('e1',d);await api.record('e2',{...d,userId:'p2'});const r=await api.getCounts({auth:{uid:'owner'},data:{characterIds:['c1']}});assert.equal(r.counts.c1,2)});
test('owner self-play excluded',async()=>{const {api}=mock();assert.equal(await api.record('e1',{...d,userId:'owner'}),false)});
test('regenerate, continue, gifts and worlds excluded',()=>{for(const x of [{isRegenerate:true},{isContinue:true},{billingType:'gift'},{referralEligible:false},{worldId:'w'}])assert.equal(eligible('e',{...d,...x}),false);assert.equal(eligible('world_x',d),false)});
test('missing or private characters excluded',async()=>{const {api,store,root}=mock();assert.equal(await api.record('e',{...d,characterId:'missing'}),false);store.set(root+'public_characters/c1',{createdBy:'owner',isPublic:false});assert.equal(await api.record('e',d),false)});
test('no unauthenticated access',async()=>{const {api}=mock();await assert.rejects(api.getCounts({data:{characterIds:['c1']}}),e=>e.code==='unauthenticated')});
test('non-owner cannot get count',async()=>{const {api,store}=mock();store.set('users/other',{creatorStatus:'approved',creatorVerified:true,creatorDashboardEnabled:true});await assert.rejects(api.getCounts({auth:{uid:'other'},data:{characterIds:['c1']}}),e=>e.code==='permission-denied')});
test('revoked creator cannot get count',async()=>{const {api,store}=mock();store.set('users/owner',{creatorStatus:'revoked'});await assert.rejects(api.getCounts({auth:{uid:'owner'},data:{characterIds:['c1']}}),e=>e.code==='permission-denied')});
test('zero count is valid, duplicate requested IDs collapse, no UID list returned',async()=>{const {api}=mock();const r=await api.getCounts({auth:{uid:'owner'},data:{characterIds:['c1','c1']}});assert.deepEqual(Object.keys(r.counts),['c1']);assert.equal(r.counts.c1,0);assert.deepEqual(Object.keys(r),['counts','scope'])});
test('different characters use separate markers',()=>{assert.notEqual(markerId('c1','p1'),markerId('c2','p1'));assert.match(markerId('c1','p1'),/^[a-f0-9]{64}$/)});
test('bad ids and overlarge requests rejected',async()=>{const {api}=mock();for(const ids of [['a/b'],Array(51).fill('c1')])await assert.rejects(api.getCounts({auth:{uid:'owner'},data:{characterIds:ids}}),e=>e.code==='invalid-argument')});
