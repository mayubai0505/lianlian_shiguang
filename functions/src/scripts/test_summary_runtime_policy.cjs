'use strict';
const assert=require('node:assert/strict');
const {fromHttp,fromError,defer,deferredState,recordOutcome}=require('../src/memory/summary_runtime_policy');
const {createAiHealthRecorder}=require('../src/ai/health_recorder');
const {createAiRetryHandler}=require('../src/ai/retry_handler');
const {createAdminSystemHealthHandler}=require('../src/ai/health_admin_reader');
let count=0;
function test(name,f){return Promise.resolve().then(f).then(()=>{count++; console.log('PASS',name)});}
const V={increment:n=>n,serverTimestamp:()=>0};
(async()=>{
 for(const [status,category,code,retryable] of [
  [403,'POSSIBLE_CONTENT_POLICY','SUMMARY_PROVIDER_POLICY_REJECTED',false],
  [403,'','SUMMARY_PROVIDER_FORBIDDEN',false],
  [403,'PROMPT_INJECTION_GUARDRAIL','SUMMARY_PROVIDER_POLICY_REJECTED',false],
  [200,'CONTENT_FILTERED','SUMMARY_CONTENT_FILTERED',false],
  [401,'','SUMMARY_PROVIDER_CONFIGURATION',false],
  [402,'','SUMMARY_PROVIDER_CONFIGURATION',false],
  [429,'KEY_LIMIT','SUMMARY_PROVIDER_CONFIGURATION',false],
  [429,'LIMIT_REPORTED','SUMMARY_PROVIDER_RATE_LIMIT',true],
  [429,'','SUMMARY_PROVIDER_RATE_LIMIT',true],
  [408,'','SUMMARY_PROVIDER_TIMEOUT',true],
  [504,'','SUMMARY_PROVIDER_TIMEOUT',true],
  [503,'','SUMMARY_PROVIDER_UNAVAILABLE',true],
  [400,'','SUMMARY_PROVIDER_REQUEST_REJECTED',false],
  [451,'','SUMMARY_PROVIDER_LEGAL_RESTRICTION',false],
 ])await test('HTTP '+status+' '+category,()=>{const p=fromHttp(status,category);assert.equal(p.code,code);assert.equal(p.retryable,retryable);assert(p.retryAfterSeconds>0);});
 await test('HTTP 200 refusal',()=>assert.equal(fromError({result:{choices:[{message:{refusal:'refused'},finish_reason:'stop'}]}}).retryable,false));
 await test('403 ambiguous forbidden',()=>assert.equal(fromError({statusCode:403}).retryable,false));
 await test('timeout error',()=>assert.equal(fromError({name:'TimeoutError'}).retryable,true));
 await test('network error',()=>assert.equal(fromError({code:'ECONNRESET'}).retryable,true));
 await test('unknown program error',()=>assert.equal(fromError(new TypeError('test')).retryable,false));
 await test('deferred state expires',()=>{assert.equal(deferredState({summaryDeferredUntil:1000},1000),null);assert.deepEqual(deferredState({summaryDeferredUntil:2000,summaryDeferredReason:'X',summaryDeferredRetryable:false},1000),{reason:'summary_deferred',retryAfterSeconds:1,retryable:false,deferredReason:'X'});});
 const ref={};let data={token:'a',nextAllowedAt:0},writes=0;
 const db={runTransaction:async f=>f({get:async()=>({data:()=>data}),update:(_,v)=>{writes++;data={...data,...v}}})};
 await test('lease cooldown owned token',async()=>{await defer(db,ref,'a',V,fromHttp(403));assert.equal(writes,1);assert(data.nextAllowedAt>Date.now()+21000000);assert.equal(data.summaryDeferredRetryable,false);});
 await test('stale token cannot extend lease',async()=>{await defer(db,ref,'other',V,fromHttp(503));assert.equal(writes,1);});
 function fakeDb(){const writes=[], reads=[];const docs=new Map();function chain(path=''){return {collection:x=>chain(path+'/'+x),doc:x=>chain(path+'/'+x),set:async(v)=>{writes.push({path,v});},get:async()=>{reads.push(path);return {exists:docs.has(path),data:()=>docs.get(path)}}}}return {db:chain(),writes,reads,docs};}
 await test('summary metrics distinct from chat and provider metrics',async()=>{const x=fakeDb();await recordOutcome({db:x.db,FieldValue:V,scope:'regular',outcome:'failure',reason:'SUMMARY_PROVIDER_FORBIDDEN',startedAt:Date.now()});assert.equal(x.writes.length,1);assert.match(x.writes[0].path,/ai_summary_daily/);assert.equal(x.writes[0].v.regular.failureCount,1);assert.equal(x.writes[0].v.regular.failureReasons.SUMMARY_PROVIDER_FORBIDDEN,1);});
 await test('provider metrics retain aggregate and tag purpose',async()=>{const x=fakeDb();await createAiHealthRecorder({db:x.db,APP_ID:'app',FieldValue:V,getAiHealthTaipeiDateKey:()=> 'day',extractAiUsage:()=>({inputTokens:0,outputTokens:0,totalTokens:0})})({success:false,purpose:'world_summary',failureStatusCode:403});assert.equal(x.writes[0].v.failureCount,1);assert.equal(x.writes[0].v.purposeCounts.world_summary.failureCount,1);assert.equal(x.writes[0].v.failureReasonCounts.http403,1);});
 await test('admin keeps aggregate formula and separate summary results',async()=>{const x=fakeDb();x.docs.set('/artifacts/app/ai_usage_daily/day',{successCount:3,failureCount:1,purposeCounts:{world_summary:{failureCount:1}}});x.docs.set('/artifacts/app/ai_summary_daily/day',{world:{failureCount:1}});x.docs.set('/artifacts/app/ai_chat_daily/day_v2',{world:{story:{successCount:3}}});const r=await createAdminSystemHealthHandler({requireRewardCampaignAdmin:()=>{},getAiHealthTaipeiDateKey:()=> 'day',db:x.db,APP_ID:'app'})({});assert.equal(r.successRate,75);assert.equal(r.summaryHealth.world.failureCount,1);assert.equal(r.chatHealth.world.story.successCount,3);});
 async function retryCase(error,expectedCalls){let calls=0;const telemetry=[];const good={choices:[{message:{content:'summary'},finish_reason:'stop'}]};const {callAiWithRetry}=createAiRetryHandler({getAiProviderConfig:m=>({provider:'openrouter',modelIdForRequest:m}),callOpenRouter:async()=>{calls++;if(calls===1)throw error;return good;},isAiContentFiltered:()=>false,hasUsableAiContent:()=>true,isAiTimeoutError:()=>false,recordAiHealth:async r=>telemetry.push(r)});try{await callAiWithRetry({modelId:'a',fallbackModelId:'b',requestBody:{},retryPrimary:false,purpose:'world_summary'});}catch(e){assert.equal(expectedCalls,1);}assert.equal(calls,expectedCalls);assert.equal(telemetry.length,1);assert.equal(telemetry[0].purpose,'world_summary');}
 await test('world summary forbids fallback on 403',()=>retryCase(Object.assign(new Error('forbidden'),{statusCode:403}),1));
 await test('world summary forbids fallback on policy even HTTP 503',()=>retryCase(Object.assign(new Error('content policy'),{statusCode:503}),1));
 await test('world summary allows technical 503 fallback',()=>retryCase(Object.assign(new Error('unavailable'),{statusCode:503}),2));
 console.log('TOTAL',count);
})().catch(e=>{console.error(e);process.exitCode=1});
