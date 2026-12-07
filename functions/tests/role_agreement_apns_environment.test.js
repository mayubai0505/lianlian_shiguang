'use strict';
const test=require('node:test');
const assert=require('node:assert/strict');
const {environmentOrder,deliverToken,sendVoipToUser}=require('../src/agreements/apns_voip');
const ok={status:200,body:''};
const bad={status:400,body:'{"reason":"BadDeviceToken"}'};
async function simulate(knownEnvironment,results,preferSandbox=false){
  const calls=[];
  const result=await deliverToken({token:'a'.repeat(64),knownEnvironment,preferSandbox,sendRequest:async env=>{calls.push(env);assert.ok(results.length,'unexpected retry');return results.shift();}});
  return {result,calls};
}
test('unknown defaults to production',()=>assert.deepEqual(environmentOrder(undefined),['production','sandbox']));
test('sandbox preference for unknown only',()=>assert.deepEqual(environmentOrder(undefined,true),['sandbox','production']));
test('known environment overrides preference',()=>assert.deepEqual(environmentOrder('production',true),['production','sandbox']));
test('unknown production success sends once',async()=>{const r=await simulate(undefined,[ok]);assert.deepEqual(r.calls,['production']);assert.equal(r.result.environment,'production');});
test('unknown BadDeviceToken probes sandbox once',async()=>{const r=await simulate(undefined,[bad,ok]);assert.deepEqual(r.calls,['production','sandbox']);assert.equal(r.result.environment,'sandbox');});
test('sandbox preference can discover production',async()=>{const r=await simulate(undefined,[bad,ok],true);assert.deepEqual(r.calls,['sandbox','production']);assert.equal(r.result.environment,'production');});
test('both rejected never a success',async()=>{const r=await simulate(undefined,[bad,bad]);assert.equal(r.result.ok,false);assert.equal(r.calls.length,2);});
test('known sandbox never probes production on bad token',async()=>{const r=await simulate('sandbox',[bad]);assert.equal(r.result.ok,false);assert.deepEqual(r.calls,['sandbox']);});
for(const [label,response] of [['timeout',{status:0,body:'{"reason":"TransportTimeout"}'}],['auth',{status:403,body:'{"reason":"InvalidProviderToken"}'}],['topic',{status:400,body:'{"reason":"DeviceTokenNotForTopic"}'}],['unregistered',{status:410,body:'{"reason":"Unregistered"}'}],['server error',{status:503,body:''}]]) test('no alternate endpoint on '+label,async()=>{const r=await simulate(undefined,[response]);assert.equal(r.calls.length,1);assert.equal(r.result.ok,false);});
test('missing config returns safely, reports names only',async()=>{const names=['APPLE_VOIP_APNS_PRIVATE_KEY','APPLE_VOIP_TEAM_ID','APPLE_VOIP_KEY_ID','APPLE_VOIP_BUNDLE_ID'];const saved=names.map(n=>process.env[n]);names.forEach(n=>delete process.env[n]);try{const logs=[];const result=await sendVoipToUser({logger:{warn:(...v)=>logs.push(v)}});assert.deepEqual(result,{successCount:0,configured:false});assert.deepEqual(logs[0][1].missing,names);}finally{names.forEach((n,i)=>{if(saved[i]!==undefined)process.env[n]=saved[i];});}});
