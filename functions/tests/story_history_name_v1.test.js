'use strict';
const test=require('node:test');
const assert=require('node:assert/strict');
const fs=require('node:fs');
const path=require('node:path');
const {clipStoryHistory,createHistoryUtils,STORY_STATE_DIRECTIVE}=require('../src/chat/history_utils');
const {normalizeAiResponseScript}=require('../src/text/normalization');
const {createWriterResponseUtils}=require('../src/ai/writer_response');
const {limitPromptText}=createHistoryUtils({fixMojibake:v=>v});
const {cleanAiResponseText}=createWriterResponseUtils();
test('short history remains exact',()=>assert.equal(clipStoryHistory('飛刀已取走。',1400),'飛刀已取走。'));
test('long history keeps setup and completed state, bounded',()=>{
 for(const max of [1400,1800,2200,3000,4200]){
  const value='桌上原有飛刀。'+'甲'.repeat(5000)+'離開前已將飛刀帶走。';
  const out=clipStoryHistory(value,max);
  assert.ok(out.length<=max);assert.ok(out.startsWith('桌上原有飛刀。'));assert.ok(out.endsWith('離開前已將飛刀帶走。'));assert.match(out,/\n……\n/);
 }
});
test('Unicode clipping leaves no split surrogate at the cuts',()=>{
 for(let i=8;i<80;i++){
  const out=clipStoryHistory('🦋'.repeat(100),i);
  assert.ok(out.length<=i);assert.ok(!/[\uD800-\uDFFF]/u.test(out));
 }
 assert.equal(clipStoryHistory('🦋甲乙',1),'');
});
test('regular story opts in, other modes keep old behavior',()=>{
 const input='開場'+'甲'.repeat(5000)+'我把飛刀帶走了。';
 assert.ok(limitPromptText(input,3000,false,true).endsWith('我把飛刀帶走了。'));
 assert.ok(!limitPromptText(input,3000,false).includes('我把飛刀帶走了。'));
 assert.equal(limitPromptText('  原始  ',1400,false,true),'原始');
});
test('state directive distinguishes history and current evidence and agency',()=>{
 for(const v of ['最新明確','舊摘要','尚未完成','不代替玩家','未曾得知'])assert.ok(STORY_STATE_DIRECTIVE.includes(v));
});
test('reported proper name survives old writer cleaner and conversion',()=>{
 const text='他望向顧昀，轻轻地说话。';
 assert.equal(normalizeAiResponseScript(cleanAiResponseText(text,'顧昀'),'zh_Hant',['顧昀']),'他望向顧昀，輕輕地說話。');
});
test('exact known names are preserved without blocking neighboring normal conversion',()=>{
 assert.equal(normalizeAiResponseScript('他看向方发，轻轻地说话。','zh_Hant',['方发']),'他看向方发，輕輕地說話。');
 assert.equal(normalizeAiResponseScript('他看向方发，轻轻地说话。','zh_Hant'),'他看向方發，輕輕地說話。');
});
test('wrong or unknown names not guessed or globally replaced',()=>{
 const text='顧 日公與顧日勻都来了。';
 assert.equal(normalizeAiResponseScript(text,'zh_Hant',['顧昀']),'顧 日公與顧日勻都來了。');
});
test('protect URL/code and nontraditional language',()=>{
 for(const text of ['https://x.cn/方发/轻轻','`方发轻轻`'])assert.equal(normalizeAiResponseScript(text,'zh_Hant',['方发']),text);
 assert.equal(normalizeAiResponseScript('方发轻轻','zh_Hans',['方发']),'方发轻轻');
});
test('actual callers use shared utility and preserve scoped diagnostics',()=>{
 const regular=fs.readFileSync(path.join(__dirname,'../src/core.js'),'utf8');
 const world=fs.readFileSync(path.join(__dirname,'../open_world/index.js'),'utf8');
 assert.match(regular,/!hasImageContext && \["story", "immersive", "resonance"\]\.includes\(chatMode\)/);
 assert.match(regular,/normalizeAiResponseScript\(cleanDisplayText, playerLanguage, \[playerName, name\]\)/);
 assert.equal((world.match(/clipStoryHistory\(m\.text,1800\)/g)||[]).length,2);
 assert.equal((world.match(/clipStoryHistory\(full,1400\)/g)||[]).length,2);
 assert.match(world,/unsafeHistory\.test\(full\)/);
 for(const source of [regular,world])assert.match(source,/llsgZhDebug\.content[^\n]+模型已解析正文（清理前）/);
});
