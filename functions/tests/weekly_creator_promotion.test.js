'use strict';
const test = require('node:test');
const assert = require('node:assert/strict');
const {weekNumber,weekEnd,validBanner,candidate,initialHistory,plan,fresh,createWeeklyPromotionService,LEGACY_NAMES} = require('../src/creator/weekly_promotion');
const start = Date.parse('2026-12-07T00:00:00+08:00');
const names = ['瑤妍','月什🌙','宥梨🌹','達達同學','小鯰','言之微','𝓧𝓲𝓷৲凝'];
const candidates = names.map((name,i)=>({creatorId:`id${i}`,creatorName:name,legacyName:name,bannerImageUrl:`https://example.test/${i}`}));
const opts = {candidates,week:361,now:start,salt:'test-salt'};
const ids = state => state.entries.map(e=>e.creatorId);
const approved = {creatorStatus:'approved',creatorVerified:true,creatorDashboardEnabled:true,nickname:'Name'};
const banner = id => ({creatorId:id,enabled:true,banned:false,bannerImageUrl:'https://example.test/banner',imageHash:'new'});
test('Taipei Monday boundary exactly matches supplied week 361',()=>{
  assert.equal(weekNumber(start-1),360); assert.equal(weekNumber(start),361);
  assert.equal(weekEnd(361),Date.parse('2026-12-14T00:00:00+08:00'));
});
test('first activation includes Yuri and Dada, exactly 5 unique slots',()=>{
  const result=plan(opts); assert.equal(result.entries.length,5); assert.equal(new Set(ids(result)).size,5);
  assert.ok(ids(result).includes('id2')); assert.ok(ids(result).includes('id3'));
  assert.equal(Object.keys(result.lastById).length,7);
});
test('same week stays fixed even after new candidate joins',()=>{
  const first=plan(opts); const next=plan({...opts,previous:first,candidates:[...candidates,{creatorId:'new',creatorName:'New',bannerImageUrl:'https://example.test/new'}],now:start+120000});
  assert.deepEqual(ids(first),ids(next)); assert.equal(next.lastById.new,undefined);
});
test('new week prioritizes both previously excluded; 7/5 necessarily overlaps three',()=>{
  const first=plan(opts); const next=plan({...opts,previous:first,week:362,now:weekEnd(361)});
  assert.equal(ids(next).filter(x=>ids(first).includes(x)).length,3);
  for(const p of candidates.filter(p=>!ids(first).includes(p.creatorId))) assert.ok(ids(next).includes(p.creatorId));
});
test('ten eligible: true one-week cooldown when enough candidates exist',()=>{
  const c=Array.from({length:10},(_,i)=>({creatorId:`x${i}`,creatorName:`X${i}`,bannerImageUrl:'https://example.test'}));
  const a=plan({...opts,candidates:c}); const b=plan({...opts,candidates:c,previous:a,week:362});
  assert.equal(ids(b).filter(x=>ids(a).includes(x)).length,0);
});
test('less than five eligible: all selected, no duplication',()=>{
  const result=plan({...opts,candidates:candidates.slice(0,3)}); assert.equal(result.entries.length,3); assert.equal(new Set(ids(result)).size,3);
});
test('empty pool returns empty roster without resetting prior history',()=>{
  const first=plan(opts); const next=plan({...opts,previous:first,candidates:[]});
  assert.deepEqual(next.entries,[]); assert.deepEqual(next.lastById,first.lastById);
});
test('removed creator is replaced, retained slots maintain ordering and history',()=>{
  const first=plan(opts); const removed=ids(first)[1]; const next=plan({...opts,previous:first,candidates:candidates.filter(c=>c.creatorId!==removed)});
  assert.equal(next.entries.length,5); assert.ok(!ids(next).includes(removed));
  assert.deepEqual(ids(next).slice(0,4),ids(first).filter(id=>id!==removed)); assert.equal(next.lastById[removed],361);
});
test('banner changes preserve current order and update URL',()=>{
  const first=plan(opts); const target=ids(first)[0]; const next=plan({...opts,previous:first,candidates:candidates.map(p=>p.creatorId===target?{...p,bannerImageUrl:'https://example.test/replaced'}:p)});
  assert.deepEqual(ids(next),ids(first)); assert.equal(next.entries[0].bannerImageUrl,'https://example.test/replaced');
});
test('reject disabled, banned, rejected hash, invalid uid, invalid URL, mismatched ID',()=>{
  for(const patch of [{enabled:false},{banned:true},{rejectedImageHash:'new'},{bannerImageUrl:'javascript:alert(1)'},{creatorId:'other'}]) assert.equal(validBanner('id',{...banner('id'),...patch}),false);
  assert.equal(validBanner('bad/id',banner('bad/id')),false); assert.equal(validBanner('id',banner('id')),true);
});
test('reject users lacking any creator qualification',()=>{
  for(const u of [null,{...approved,creatorStatus:'pending'},{...approved,creatorVerified:false},{...approved,creatorDashboardEnabled:false}]) assert.equal(candidate('id',banner('id'),u),null);
  assert.equal(candidate('id',banner('id'),approved).creatorName,'Name');
});
test('legacy seed only once, correct known names, ambiguous names skipped',()=>{
  assert.equal(initialHistory(candidates,361).size,5);
  assert.equal(initialHistory(candidates,362).get('id0'),361);
  assert.equal(initialHistory(candidates,360).size,0);
  assert.equal(initialHistory([...candidates,{...candidates[0],creatorId:'duplicate'}],361).has('id0'),false);
  assert.equal(LEGACY_NAMES.length,5);
});
test('deterministic tie break independent of candidate input order',()=>{
  assert.deepEqual(ids(plan(opts)),ids(plan({...opts,candidates:[...candidates].reverse()})));
});
test('cached state expires on week rollover even within cache TTL',()=>{
  const s=plan({...opts,now:weekEnd(361)-1}); assert.ok(fresh(s,weekEnd(361)-1)); assert.ok(!fresh(s,weekEnd(361)));
  assert.ok(!fresh(plan(opts),start+60000));
});
function mockDb() {
  let state; let scans=0; let writes=0; let queue=Promise.resolve();
  const doc = (id,data)=>({id,exists:data!==undefined,data:()=>data});
  const promos = new Map(candidates.map(p=>[p.creatorId,{...banner(p.creatorId),creatorName:p.creatorName}]));
  const users = new Map(candidates.map(p=>[p.creatorId,{...approved,nickname:p.creatorName,private:'not public'}]));
  const ref={get:async()=>doc('state',state)}; const query={};
  const db={collection(name){
    if(name==='_creator_promotion_internal')return {doc:()=>ref};
    if(name==='artifacts')return {doc:()=>({collection:()=>query})};
    if(name==='users')return {doc:id=>({id})};
    throw Error(name);
  },runTransaction(fn){
    const result=queue.then(()=>fn({get:async r=>{if(r===ref)return doc('state',state); if(r===query){scans++;return {docs:[...promos].map(([id,d])=>doc(id,d))};}throw Error('unknown ref');},getAll:async(...refs)=>refs.map(r=>doc(r.id,users.get(r.id))),set:(r,d)=>{assert.equal(r,ref);writes++;state=d;}}));
    queue=result.catch(()=>{});return result;
  }};
  return {db,promos,users,stats:()=>({scans,writes}),state:()=>state};
}
test('service shares one roster across concurrent calls, limits public fields and caches',async()=>{
  const m=mockDb(); let now=start; const service=createWeeklyPromotionService({db:m.db,appId:'test',clock:()=>now,randomSalt:()=> 'same'});
  const results=await Promise.all(Array.from({length:12},()=>service.refresh()));
  for(const r of results){assert.deepEqual(r,results[0]);assert.deepEqual(Object.keys(r).sort(),['entries','validUntilMs','week']);for(const p of r.entries)assert.deepEqual(Object.keys(p).sort(),['bannerImageUrl','creatorId','creatorName']);}
  assert.deepEqual(m.stats(),{scans:1,writes:1}); now+=30000; await service.refresh(); assert.equal(m.stats().scans,1);
  now+=31000; const r=await service.refresh();assert.deepEqual(r,results[0]);assert.equal(m.stats().scans,2);
});
test('service rechecks moderation and replaces removed entry after cache expiry',async()=>{
  const m=mockDb(); let now=start; const service=createWeeklyPromotionService({db:m.db,appId:'test',clock:()=>now,randomSalt:()=> 'same'});
  const r=await service.refresh(); const id=r.entries[0].creatorId; m.promos.get(id).banned=true; now+=60000;
  const after=await service.refresh(); assert.equal(after.entries.length,5);assert.ok(!ids(after).includes(id)); assert.equal(m.state().lastById[id],361);
  const second=after.entries[0].creatorId; m.users.get(second).creatorVerified=false; now+=60000;
  assert.ok(!ids(await service.refresh()).includes(second));
});
