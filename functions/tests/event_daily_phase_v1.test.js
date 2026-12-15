'use strict';
const {test}=require('node:test');
const assert=require('node:assert/strict');
const fs=require('node:fs');
const vm=require('node:vm');
const path=require('node:path');
const {createEventTaskUtils,taipeiTaskDay,eventTaskDayState,eventTaskClaimId}=require('../src/events/task_utils');
const {createTaskProgressRecorder}=require('../src/events/task_progress_recorder');
const {createEventDailyCheckInHandler}=require('../src/events/event_daily_checkin');
const {eventCollection,assertEventAccess,ADMIN_UID}=require('../src/events/event_access');
const {isPublicChatRoom}=require('../open_world/chat_count');
const APP_ID='demo';
const ts=(s)=>({toDate:()=>new Date(s)});
const start='2026-12-19T16:00:00Z', earnEnd='2026-12-26T16:00:00Z', end='2026-12-29T16:00:00Z';
const day1='2026-12-20T10:00:00+08:00', day2='2026-12-21T00:00:00+08:00', grace='2026-12-27T00:00:00+08:00';
const config={isActive:true,startAt:ts(start),endAt:ts(end),earnEndAt:ts(earnEnd),taskResetDaily:true,includeWorldTasks:true,hasTasks:true,hasShop:true,dailyCheckIn:{enabled:true,rewardType:'flowerPoints',rewardAmount:10},currencyName:'雪花'};
const eventPath='artifacts/demo/events/x', prog='artifacts/demo/event_progress/u/events/x';
const FieldValue={serverTimestamp:()=>({stamp:true}),increment:(n)=>({increment:n})};
class HttpsError extends Error {constructor(code,msg){super(msg);this.code=code;}}
// In-memory transactional contract mock: reads-before-writes, merge-map behavior,
// create preconditions, atomic commit, serialized competing transactions.
function fakeDb(seed={}) {
 const records=new Map(Object.entries(seed)); let sequence=0, tail=Promise.resolve();
 const snapshot=(ref)=>({ref,id:ref.id,exists:records.has(ref.path),data:()=>records.get(ref.path)});
 const ref=(p)=>({path:p,id:p.split('/').at(-1),collection:(n)=>collection(`${p}/${n}`),get:async()=>snapshot(ref(p))});
 const collection=(p, filters=[],limit=Infinity)=>({doc:(id)=>ref(`${p}/${id??`auto_${++sequence}`}`),where:(key,op,v)=>collection(p,[...filters,[key,op,v]],limit),limit:(n)=>collection(p,filters,n),get:async()=>({docs:[...records.keys()].filter(k=>k.startsWith(p+'/')&&!k.slice(p.length+1).includes('/')).filter(k=>filters.every(([key,op,v])=>op==='=='&&records.get(k)?.[key]===v)).slice(0,limit).map(k=>snapshot(ref(k)))})});
 const plain=(v)=>v&&typeof v==='object'&&!Array.isArray(v)&&!v.toDate;
 const materialize=(old,v,merge)=>{if(plain(v)&&'increment' in v)return Number(old||0)+v.increment;if(plain(v)&&merge&&Object.keys(v).length){const out={...(plain(old)?old:{})};for(const [k,x] of Object.entries(v))out[k]=materialize(out[k],x,true);return out;}return v;};
 const db={collection:(p)=>collection(p),records,runTransaction(fn){const run=tail.then(async()=>{let wrote=false;const pending=[];const tx={get:async(r)=>{assert.equal(wrote,false,'read after write');return snapshot(r);},set(r,v,o){wrote=true;pending.push(['set',r,v,o]);},update(r,v){wrote=true;pending.push(['update',r,v]);},create(r,v){wrote=true;pending.push(['create',r,v]);}};const result=await fn(tx);const staged=new Map(records);for(const [kind,r,v,o] of pending){const old=staged.get(r.path);if(kind==='create')assert.equal(staged.has(r.path),false);if(kind==='update')assert.ok(old);const next=(kind==='update'||o?.merge)?{...old}:{};for(const [k,x] of Object.entries(v))next[k]=materialize(old?.[k],x,!!o?.merge);staged.set(r.path,next);}records.clear();for(const [k,v] of staged)records.set(k,v);return result;});tail=run.catch(()=>{});return run;}};return db;
}
const core=fs.readFileSync(path.join(__dirname,'../src/core.js'),'utf8');
function setup(overrides={},seed={}){
 const db=fakeDb({[eventPath]:{...config,...overrides},[eventPath+'/tasks/a']:{taskType:'any_chat',target:1,rewardAmount:2,title:'a'},[eventPath+'/tasks/b']:{taskType:'any_chat',target:5,rewardAmount:3,title:'b'},[eventPath+'/tasks/c']:{taskType:'any_chat',target:10,rewardAmount:5,title:'c'},[eventPath+'/shop_items/frame']:{itemType:'avatar_frame',price:15,maxRedemptions:1,name:'frame'},'users/u':{flowerPoints:100},...seed});
 const utils=createEventTaskUtils({db,APP_ID});
 const ctx={db,APP_ID,FieldValue,HttpsError,eventCollection,assertEventAccess,eventTaskDayState,eventTaskClaimId,...utils,Date,console:{log(){}}};
 const extract=(name,endMarker)=>vm.runInNewContext(core.slice(core.indexOf('const '+name),core.indexOf(endMarker,core.indexOf('const '+name)))+'\n'+name,ctx);
 const claim=extract('_claimEventTaskRewardHandler','exports.claimEventTaskReward =');
 const redeem=extract('_redeemEventShopItemHandler','exports.redeemEventShopItem =');
 const record=createTaskProgressRecorder({db,APP_ID,FieldValue,...utils});
 const checkin=createEventDailyCheckInHandler({db,APP_ID,FieldValue,HttpsError,...utils});
 const req=(data)=>({auth:{uid:'u'},data:{eventId:'x',...data}});
 return {db,utils,record:(id,extra={})=>record({userId:'u',sessionId:'s',messageId:id,chatMode:'gemini',billingType:'chat',...extra}),claim:(taskId)=>claim(req({taskId})),checkin:()=>checkin(req({})),redeem:()=>redeem(req({itemId:'frame'})),state:()=>db.records.get(prog)};
}
const clock=(t,s=day1)=>t.mock.timers.enable({apis:['Date'],now:new Date(s)});
const advance=(t,s)=>t.mock.timers.setTime(new Date(s).getTime());
const rejects=(p,code)=>assert.rejects(p,e=>e.code===code);
test('Taipei midnight date boundary',()=>{assert.equal(taipeiTaskDay(new Date('2026-12-20T15:59:59.999Z')),'2026-12-20');assert.equal(taipeiTaskDay(new Date('2026-12-20T16:00:00Z')),'2026-12-21');});
test('earning stops at exact cutoff; shop remains open until exact close',()=>{const u=createEventTaskUtils({});assert.equal(u.reusableEventEarningIsOpen(config,new Date('2026-12-26T15:59:59.999Z')),true);assert.equal(u.reusableEventEarningIsOpen(config,new Date(earnEnd)),false);assert.equal(u.reusableEventIsRunning(config,new Date(earnEnd)),true);assert.equal(u.reusableEventIsRunning(config,new Date(end)),false);});
test('legacy event retains single-window behavior',()=>{const u=createEventTaskUtils({});const c={...config,earnEndAt:null};assert.equal(u.reusableEventEarningIsOpen(c,new Date(grace)),true);assert.equal(u.reusableEventIsRunning(c,new Date(end)),true);});
test('invalid earning cutoff fails closed',()=>{const u=createEventTaskUtils({});for(const e of ['bad',ts('2026-12-01'),ts('2027-01-01'),ts('invalid')])assert.equal(u.reusableEventEarningIsOpen({...config,earnEndAt:e},new Date(day1)),false);});
test('daily state excludes all yesterday progress and claims',()=>{const s=eventTaskDayState(config,{taskProgressDayKey:'2026-12-20',taskProgress:{a:1},claimedTasks:{a:true}},new Date(day2));assert.deepEqual(s.taskProgress,{});assert.deepEqual(s.claimedTasks,{});assert.equal(s.dayKey,'2026-12-21');});
test('legacy state retains progress and stable claim ID',()=>{const s=eventTaskDayState({}, {taskProgress:{a:1},claimedTasks:{a:true}},new Date(day2));assert.deepEqual(s.taskProgress,{a:1});assert.equal(eventTaskClaimId('a',s.dayKey),'a');});
test('ten free chat replies unlock three tasks for ten snowflakes, not thirty',async t=>{clock(t);const a=setup();for(let i=0;i<10;i++)await a.record(`r${i}`);assert.deepEqual(a.state().taskProgress,{a:1,b:5,c:10});await a.claim('a');await a.claim('b');await a.claim('c');assert.equal(a.state().currency,10);});
test('duplicate reply cannot increment progress even with replay on next day',async t=>{clock(t);const a=setup();await a.record('r');await a.record('r');assert.equal(a.state().taskProgress.b,1);advance(t,day2);await a.record('r');assert.equal(a.state().taskProgressDayKey,'2026-12-20');await a.record('new');assert.equal(a.state().taskProgress.b,1);});
test('next day cannot claim yesterday progress and can earn again after new reply',async t=>{clock(t);const a=setup();await a.record('r');await a.claim('a');advance(t,day2);await rejects(a.claim('a'),'failed-precondition');await a.record('new');assert.deepEqual(a.state().claimedTasks,{});await a.claim('a');assert.equal(a.state().currency,4);assert.ok(a.db.records.has(prog+'/claims/2026-12-20_a'));assert.ok(a.db.records.has(prog+'/claims/2026-12-21_a'));});
test('daily reset preserves balances, totals, ownership and redemption counts',async t=>{clock(t,day2);const a=setup({}, {[prog]:{currency:40,totalEarned:55,totalSpent:15,ownedEventItems:{frame:{count:1}},redeemedShopItems:{frame:1},lastCheckInDate:'2026-12-20',taskProgressDayKey:'2026-12-20',taskProgress:{a:1,b:5,removed:9},claimedTasks:{a:true,b:true}}});await a.record('new');const s=a.state();assert.deepEqual(s.taskProgress,{a:1,b:1,c:1});assert.deepEqual(s.claimedTasks,{});assert.equal(s.currency,40);assert.equal(s.totalEarned,55);assert.deepEqual(s.ownedEventItems,{frame:{count:1}});assert.equal(s.redeemedShopItems.frame,1);assert.equal(s.lastCheckInDate,'2026-12-20');});
test('concurrent claims grant only once',async t=>{clock(t);const a=setup();await a.record('r');const r=await Promise.allSettled([a.claim('a'),a.claim('a')]);assert.equal(r.filter(x=>x.status==='fulfilled').length,1);assert.equal(a.state().currency,2);});
test('signed-in player gets ten flowers daily without affecting snowflake balance',async t=>{clock(t);const a=setup();await a.record('r');await a.claim('a');await a.checkin();await rejects(a.checkin(),'already-exists');advance(t,day2);await a.checkin();assert.equal(a.db.records.get('users/u').flowerPoints,120);assert.equal(a.state().currency,2);});
test('grace period blocks both tasks and checkin; shop redemption succeeds',async t=>{clock(t,grace);const a=setup({}, {[prog]:{currency:70,taskProgress:{a:1},taskProgressDayKey:'2026-12-26'}});await a.record('late');await rejects(a.claim('a'),'failed-precondition');await rejects(a.checkin(),'failed-precondition');await a.redeem();assert.equal(a.state().currency,55);assert.equal(a.state().ownedEventItems.frame.itemType,'avatar_frame');await rejects(a.redeem(),'already-exists');advance(t,end);await rejects(a.redeem(),'failed-precondition');assert.equal(a.state().currency,55);});
test('world counting opt in; old events remain regular only',async t=>{clock(t);const a=setup({includeWorldTasks:false});await a.record('w',{source:'world',chatMode:'story'});assert.equal(a.state(),undefined);await a.record('r');assert.equal(a.state().taskProgress.b,1);const b=setup();await b.record('w',{source:'world',chatMode:'story'});assert.equal(b.state().taskProgress.b,1);});
test('regeneration continuation test opening and gifts do not increment any_chat',async t=>{clock(t);const a=setup();for(const [i,flags] of [{isRegenerate:true},{isContinue:true},{isTestChat:true},{isQixiOpening:true},{billingType:'gift'},{billingType:'interaction'}].entries())await a.record(`x${i}`,flags);assert.equal(a.state(),undefined);});
test('disabled and admin-only public event task progress are blocked',async t=>{clock(t);for(const c of [{hasTasks:false},{isActive:false},{audience:'admin_only'}]){const a=setup(c);await a.record('r');assert.equal(a.state(),undefined);}});
test('legacy one-time claims stay one-time across days',async t=>{clock(t);const a=setup({taskResetDaily:false,earnEndAt:null});await a.record('r');await a.claim('a');advance(t,day2);await a.record('r2');await rejects(a.claim('a'),'already-exists');assert.equal(a.state().currency,2);});
test('public-room policy excludes private trials and unpublished worlds',()=>{const w={isPublic:true,publicPlayable:true,status:'public',createdBy:'owner'};assert.equal(isPublicChatRoom({userId:'u',entrySource:'public'},w),true);assert.equal(isPublicChatRoom({userId:'u',entrySource:'public',isPrivateTest:true},w),false);assert.equal(isPublicChatRoom({userId:'owner',entrySource:'private'},w),false);assert.equal(isPublicChatRoom({userId:'u',entrySource:'public'},{...w,isDraft:true}),false);});
