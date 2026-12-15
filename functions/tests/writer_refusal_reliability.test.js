'use strict';
const test = require('node:test');
const assert = require('node:assert/strict');
const {isStandaloneRefusal,hasModelMetaRefusal,isQuotedCharacterLine,WORLD_FILTERED_MESSAGE} = require('../src/ai/writer_refusal_guard');
const {classifyProviderFailure,mayFallbackProvider} = require('../src/ai/provider_failure_policy');
const {createAiRetryHandler} = require('../src/ai/retry_handler');
const checks = require('../src/ai/response_checks');
const keywords = ['無法提供','我是人工智能','违反了安全'];
const structured = response=>JSON.stringify({response});
test('ordinary quoted role dialogue is not mistaken for generic model refusal',()=>{
  assert.equal(isQuotedCharacterLine(structured('「抱歉，我無法提供這本書。」'),keywords),true);
  assert.equal(isStandaloneRefusal(structured('「抱歉，我無法提供這本書。」')),false);
  assert.equal(isQuotedCharacterLine(structured('「今天無法提供包廂。」'),keywords),true);
  assert.equal(isQuotedCharacterLine(JSON.stringify({response:'「我無法提供這本書。」',other:'我無法提供這類內容'}),keywords),false);
});
test('ambiguous or real refusals stay blocked; quotes cannot waive them',()=>{
  for(const line of ['「抱歉，我無法提供這類內容。」','「我無法提供血腥細節。」','「我是人工智能，無法提供這本書。」','抱歉，我無法提供這本書。','「我無法提供這本書。」\n其他文字']) assert.equal(isQuotedCharacterLine(structured(line),keywords),false,line);
  assert.equal(isStandaloneRefusal('抱歉，我無法協助這個請求。'),true);
  assert.equal(isStandaloneRefusal('Sorry, I cannot comply with your request.'),true);
  assert.equal(hasModelMetaRefusal('作為一個AI，我不能回答。'),true);
});
test('normal NPC dialogue without meta refusal remains ordinary',()=>{
  assert.equal(hasModelMetaRefusal('抱歉，我今天不能陪你去圖書館。'),false);
  assert.equal(hasModelMetaRefusal('我是AI，負責管理這艘太空船。'),false);
});
test('operational 403 parity, unknown 403 and legal restrictions do not fall back',()=>{
  const access={statusCode:403,code:'model_access_denied'};
  assert.equal(classifyProviderFailure(access).allowFallback,true);
  assert.equal(mayFallbackProvider(access),true);
  assert.equal(classifyProviderFailure({statusCode:403,code:'permission-denied',result:{error:{code:'model_access_denied'}}}).allowFallback,true);
  assert.equal(classifyProviderFailure({statusCode:403,message:'Forbidden'}).allowFallback,false);
  assert.equal(classifyProviderFailure({statusCode:451}).allowFallback,false);
});
test('explicit refusal wins even when technical status is retryable',()=>{
  for(const error of [{statusCode:503,result:{choices:[{finish_reason:'content_filter'}]}},{statusCode:403,code:'model_access_denied',result:{promptFeedback:{blockReason:'SAFETY'}}},{statusCode:429,result:{choices:[{message:{refusal:'declined'}}]}}]){
    assert.equal(classifyProviderFailure(error).allowFallback,false);
    assert.equal(mayFallbackProvider(error),false);
  }
});
test('technical failures can fall back; application and cancellation cannot',()=>{
  for(const error of [{statusCode:503},{statusCode:429},{code:'AI_EMPTY_RESPONSE'},{code:'AI_TIMEOUT'}]) assert.equal(classifyProviderFailure(error).allowFallback,true);
  for(const error of [{code:'PLAYER_CANCELLED'},{code:'INSUFFICIENT_FLOWERS'},{code:'AI_BUDGET_EXHAUSTED'}]) assert.equal(classifyProviderFailure(error).allowFallback,false);
  assert.equal(classifyProviderFailure({statusCode:503},{aborted:true}).allowFallback,false);
});
function mocked(outcomes){
 const calls=[];
 const {callAiWithRetry}=createAiRetryHandler({getAiProviderConfig:id=>({provider:'openrouter',modelIdForRequest:id,apiUrl:'https://example.invalid'}),callOpenRouter:async ({modelId})=>{calls.push(modelId);const item=outcomes.shift();if(item instanceof Error)throw item;return item;},callAnthropicDirect:async()=>{throw new Error('unexpected route');},...checks,recordAiHealth:async()=>{}});
 return {calls,run:()=>callAiWithRetry({modelId:'primary',fallbackModelId:'backup',requestBody:{messages:[]},retryPrimary:false,timeoutMs:100})};
}
const ok={choices:[{finish_reason:'stop',message:{content:'正常回覆'}}]};
test('real shared retry handler uses backup on empty response',async()=>{const m=mocked([{choices:[{finish_reason:'stop',message:{content:''}}]},ok]);assert.equal(await m.run(),ok);assert.deepEqual(m.calls,['primary','backup']);});
test('real shared retry handler uses backup on provider 503',async()=>{const m=mocked([Object.assign(new Error('Unavailable'),{statusCode:503}),ok]);assert.equal(await m.run(),ok);assert.deepEqual(m.calls,['primary','backup']);});
test('real shared retry handler does not send blocked request to backup',async()=>{const m=mocked([{choices:[{finish_reason:'content_filter',message:{content:''}}]},ok]);await assert.rejects(m.run(),{code:'AI_CONTENT_FILTERED'});assert.deepEqual(m.calls,['primary']);});
test('player hint explains history and no charge',()=>{assert.match(WORLD_FILTERED_MESSAGE,/先前劇情/);assert.match(WORLD_FILTERED_MESSAGE,/未扣除花花/);});
