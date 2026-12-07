'use strict';
// Summary-only outcome and cooldown policy. Never bypass a refusal or advance a cursor here.
const {isSafetyFailure,classifyProviderFailure}=require('../ai/provider_failure_policy');
const {explicitRefusal}=require('../ai/provider_failure_details');
const {getAiHealthTaipeiDateKey}=require('../ai/health_utils');
const policy=(code,status,retryable,seconds)=>({code,status,retryable,retryAfterSeconds:seconds});
function fromHttp(status,category='') {
  if (['CONTENT_FILTERED','POSSIBLE_CONTENT_POLICY','PROMPT_INJECTION_GUARDRAIL','POSSIBLE_DATA_GUARDRAIL'].includes(category))
    return policy(category==='CONTENT_FILTERED'?'SUMMARY_CONTENT_FILTERED':'SUMMARY_PROVIDER_POLICY_REJECTED',422,false,21600);
  if(status===451)return policy('SUMMARY_PROVIDER_LEGAL_RESTRICTION',422,false,21600);
  if(['KEY_LIMIT','POSSIBLE_BUDGET_LIMIT','POSSIBLE_ACCESS_POLICY','AUTHENTICATION','PAYMENT_REQUIRED'].includes(category)||[401,402].includes(status))
    return policy('SUMMARY_PROVIDER_CONFIGURATION',424,false,1800);
  if(status===403)return policy('SUMMARY_PROVIDER_FORBIDDEN',424,false,21600);
  if(status===429)return policy('SUMMARY_PROVIDER_RATE_LIMIT',429,true,120);
  if([408,504].includes(status))return policy('SUMMARY_PROVIDER_TIMEOUT',504,true,90);
  if(status>=500&&status<=599)return policy('SUMMARY_PROVIDER_UNAVAILABLE',503,true,90);
  if(status>=400&&status<500)return policy('SUMMARY_PROVIDER_REQUEST_REJECTED',424,false,1800);
  return policy('SUMMARY_PROVIDER_ERROR',502,true,90);
}
function fromError(error) {
  if(isSafetyFailure(error)||explicitRefusal(error))return fromHttp(422,'CONTENT_FILTERED');
  const result=error?.result||error?.response?.data;
  const meta=[error?.message,result?.error?.message,result?.error?.type].filter(x=>typeof x==='string').join(' ').slice(0,8192);
  if(/prompt injection|content policy|safety policy|data loss prevention|prohibited.content|moderation/i.test(meta))return fromHttp(422,'POSSIBLE_CONTENT_POLICY');
  const d=classifyProviderFailure(error);
  if(d.statusCode)return fromHttp(d.statusCode);
  if(['TimeoutError','AbortError'].includes(error?.name)||d.reason==='provider_timeout')return fromHttp(504);
  if(d.reason==='provider_network'||d.reason==='provider_busy')return fromHttp(503);
  if(['INCOMPLETE_WORLD_SUMMARY','EMPTY_WORLD_SUMMARY','SUMMARY_INVALID_OUTPUT'].includes(error?.message)||d.reason==='provider_invalid_response')return policy('SUMMARY_INVALID_OUTPUT',502,true,120);
  return policy('SUMMARY_GENERATION_FAILED',500,false,120);
}
async function defer(db,ref,token,FieldValue,p) {
  if(!ref||!token||!p)return;
  try{await db.runTransaction(async tx=>{const s=await tx.get(ref);if(s.data()?.token!==token)return;
    const until=Date.now()+p.retryAfterSeconds*1000;
    tx.update(ref,{nextAllowedAt:Math.max(Number(s.data()?.nextAllowedAt||0),until),summaryDeferredUntil:until,summaryDeferredReason:p.code,summaryDeferredRetryable:p.retryable,updatedAt:FieldValue.serverTimestamp()});});}
  catch(e){console.warn('SUMMARY_DEFER_WRITE_FAILED',{code:String(e?.code||'unknown')});}
}
function deferredState(data,now=Date.now()){
  const seconds=Math.ceil((Number(data?.summaryDeferredUntil||0)-now)/1000);
  return seconds>0?{reason:'summary_deferred',retryAfterSeconds:seconds,retryable:data?.summaryDeferredRetryable===true,deferredReason:String(data?.summaryDeferredReason||'SUMMARY_DEFERRED')}:null;
}
async function readDeferred(ref){return deferredState((await ref.get()).data());}
async function recordOutcome({db,APP_ID='lianlianshiguang',FieldValue,scope,outcome,reason,startedAt}){
  if(!['regular','world'].includes(scope)||!['success','failure','skipped'].includes(outcome))return;
  try{const dateKey=getAiHealthTaipeiDateKey();const inc=n=>FieldValue.increment(n);
    const safeReason=/^[A-Z0-9_]{1,64}$/.test(reason||'')?reason:'OTHER';
    await db.collection('artifacts').doc(APP_ID).collection('ai_summary_daily').doc(dateKey).set({dateKey,updatedAt:FieldValue.serverTimestamp(),[scope]:{[outcome+'Count']:inc(1),totalLatencyMs:inc(Math.max(0,Date.now()-startedAt)),...(outcome==='failure'?{failureReasons:{[safeReason]:inc(1)}}:{})}},{merge:true});
  }catch(e){console.warn('SUMMARY_HEALTH_WRITE_FAILED',{scope,code:String(e?.code||'unknown')});}
}
module.exports={fromHttp,fromError,defer,deferredState,readDeferred,recordOutcome};
