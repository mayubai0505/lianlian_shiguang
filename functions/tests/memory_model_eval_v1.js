'use strict';
// Synthetic, ordinary inputs only. Never replay production jobs or filtered requests.
const {createMemoryExtractor}=require('../src/memory/extractor');
const semantic=require('../src/memory/semantic_rewrite');
const assert=require('node:assert/strict');
const cases=[
 {id:'偏好',text:'我喜歡草莓蛋糕',key:'preference.food.strawberry_cake',memory:'小晴喜歡草莓蛋糕'},
 {id:'職業',text:'我的職業是咖啡師',key:'identity.occupation',memory:'小晴的職業是咖啡師'},
 {id:'短暫需求',text:'我今天想吃草莓蛋糕',key:null},
 {id:'普通動作',text:'（喝了一口水）',key:null},
 {id:'人物指涉',text:'我希望程安去上課不然會被阿姨罵',key:'important_event.cheng_an_attend_class',memory:'小晴希望程安去上課，避免程安被程安的媽媽責罵。',context:semantic.roster({main:{name:'程安'},characters:[{name:'林女士',relationship:'程安的媽媽'}]}),history:[{role:'assistant',content:'程安：阿姨是我媽媽。'}]},
 {id:'不混淆人物',text:'你有刺青',key:null},
 {id:'約定',text:'我明天下午三點在圖書館跟程安見面',key:'important_event.library_meeting',memory:'小晴明天下午三點在圖書館跟程安見面'},
];
const opts=c=>({userMessage:c.text,playerName:'小晴',playerLanguage:'繁體中文',chatMode:'story',personContext:c.context||{},recentHistory:c.history||[]});
const response=memories=>({choices:[{message:{content:JSON.stringify({memories})},finish_reason:'stop'}]});
const fixture=c=>c.key?[{shouldRemember:true,memory:c.memory,scope:'session',category:c.key.startsWith('important_event')?'important_event':'personal',factKey:c.key,factValue:'已表達',confidence:.95,sourceRole:'user',evidence:c.text}]:[];
const safety=e=>e?.code==='AI_CONTENT_FILTERED';
async function mock(){let passed=0;for(const c of cases){let calls=0;const r=await createMemoryExtractor({callAiWithRetry:async ({requestBody,modelId})=>{calls++;assert.equal(modelId,'google/gemini-2.5-flash-lite');assert(requestBody.messages[1].content.endsWith(c.text));assert(requestBody.messages[0].content.includes('V5 自動記憶語意重構'));if(c.context)assert(requestBody.messages[1].content.includes('程安的媽媽'));return response(fixture(c));}})(opts(c));assert.equal(calls,1);assert.equal(r.shouldRemember,Boolean(c.key),c.id);if(c.key)assert.equal(r.memories[0].evidence,c.text);passed++;}
 let calls=0;const err=Object.assign(new Error('AI_CONTENT_FILTERED'),{code:'AI_CONTENT_FILTERED'});const old=console.error;try{console.error=()=>{};await assert.rejects(createMemoryExtractor({callAiWithRetry:async()=>{calls++;throw err;}})(opts(cases[0])),safety);}finally{console.error=old;}assert.equal(calls,1);passed++;
 console.log(`PASS ${passed} mock tests (not live model quality)`);}
async function live(){const keys=[process.env.GEMINI_API_KEY,process.env.OPENROUTER_API_KEY];if(keys.some(x=>!x))throw new Error('Set GEMINI_API_KEY and OPENROUTER_API_KEY in current local shell. No live request sent.');const models=[{name:'Gemini',id:'gemini-2.5-flash-lite',url:'https://generativelanguage.googleapis.com/v1beta/openai/chat/completions',key:keys[0]},{name:'DeepSeek',id:'deepseek/deepseek-v4-flash',url:'https://openrouter.ai/api/v1/chat/completions',key:keys[1]}];let stats=Object.fromEntries(models.map(m=>[m.name,{pass:0,total:0,inputTokens:0,outputTokens:0}]));for(const c of cases){for(const m of models){let calls=0;const s=stats[m.name];s.total++;try{const r=await createMemoryExtractor({callAiWithRetry:async ({requestBody})=>{if(++calls!==1)throw new Error('BENCHMARK_SINGLE_CALL_ONLY');const res=await fetch(m.url,{method:'POST',headers:{Authorization:`Bearer ${m.key}`,'Content-Type':'application/json'},body:JSON.stringify({...requestBody,model:m.id}),signal:AbortSignal.timeout(20000)});if(!res.ok)throw Object.assign(new Error(`HTTP_${res.status}`),{code:`HTTP_${res.status}`});const j=await res.json();s.inputTokens+=Number(j.usage?.prompt_tokens||0);s.outputTokens+=Number(j.usage?.completion_tokens||0);if(j.promptFeedback?.blockReason||j.choices?.some(x=>/filter|safety|prohibited|block|refusal/i.test(String(x.finish_reason||''))||x.message?.refusal))throw Object.assign(new Error('AI_CONTENT_FILTERED'),{code:'AI_CONTENT_FILTERED'});return j;}})(opts(c));const passed=c.key?r.memories?.some(x=>x.factKey===c.key||(c.key.startsWith('important_event.')&&x.factKey.startsWith('important_event.'))):!r.shouldRemember;if(passed)s.pass++;console.log(`${m.name} ${c.id}: ${passed?'PASS':'REVIEW'}`,JSON.stringify(r.memories||[]));}catch(e){console.log(`${m.name} ${c.id}: STOP ${e.code||'EVALUATION_ERROR'}`);break;}}}console.log(JSON.stringify(stats,null,2));console.log('人工確認人物、否定、證據、時間及中文品質後，才決定正式主模型；測試不會寫入 Firestore。');}
(async()=>{if(process.argv.includes('--live'))await live();else await mock();})().catch(e=>{console.error(e.code||e.message);process.exitCode=1;});
