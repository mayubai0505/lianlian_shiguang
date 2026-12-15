'use strict';
const {test}=require('node:test');
const assert=require('node:assert/strict');
const fs=require('node:fs'); const path=require('node:path');
const {CONTEXTUAL_REACTION_DIRECTIVE:d}=require('../src/chat/contextual_reaction_v1');
const core=fs.readFileSync(path.join(__dirname,'../src/core.js'),'utf8');
const world=fs.readFileSync(path.join(__dirname,'../open_world/index.js'),'utf8');
const rules=[
 ['latest intent',/本輪真正表達的內容、對象與目的/],
 ['regional language',/簡繁中文、地區口語/],
 ['nonliteral',/反話、玩笑、假設、轉述/],
 ['private thought',/不讓角色讀取未公開心聲/],
 ['ambiguity',/保留不確定性或自然確認/],
 ['ordinary concern',/普通問候、日常關心、詢問、禮物或不同意見/],
 ['proportionality',/無端升級成威脅、羞辱、懲罰、強制控制或傷害/],
 ['preserve characterization',/保留角色的冷淡、戒備、拒絕、嘴硬、個人立場與合理敵對/],
 ['existing danger',/已有明確危機、敵對行動、已確立的衝突或創作者具體場景觸發條件/],
 ['no forced romance',/不強制和好、示愛、順從或解除既有危機/],
 ['observed evidence',/本人可知證據為限/],
 ['boundary',/不把拒絕當成挑釁或默許/],
 ['memory',/較新的明確事實優先於過時記憶/],
 ['no padding escalation',/字數、重寫與備援皆不得以硬造危機/],
 ['format',/原模式要求的角色內容及既有結構/],
];
for(const [name,pattern] of rules)test('directive contract: '+name,()=>assert.match(d,pattern));
test('regular common prompt after mode selection and progression',()=>{const a=core.indexOf("systemPrompt += '\\n' + CONTEXTUAL_REACTION_DIRECTIVE;");assert.ok(a>core.indexOf('systemPrompt = buildResonancePrompt('));assert.ok(a>core.indexOf("systemPrompt += '\\n' + progressionInstruction({continuing: continuingStory"));assert.ok(a<core.indexOf('systemPrompt: systemPrompt, chatHistory'));assert.equal(core.split("systemPrompt += '\\n' + CONTEXTUAL_REACTION_DIRECTIVE;").length,2);});
test('world common prompt remains a single existing system part',()=>{assert.ok(world.includes("WORLD_PERSONHOOD_DIRECTIVE + '\\n' + LATEST_SETTINGS_DIRECTIVE + '\\n' + CONTEXTUAL_REACTION_DIRECTIVE,"));assert.match(world,/\{role:'system',content:system\}/);});
test('old unconditional answer avoidance removed',()=>{assert.ok(!core.includes('答非所問、轉移話題'));assert.ok(core.includes('有符合情境的角色動機才刻意迴避'));});
test('short body rewrite no forced conflict',()=>{assert.ok(core.includes('不為字數製造敵意'));assert.ok(core.includes('不要求每輪有衝突'));});
test('memory pilot remains authenticated and opt-in',()=>{const m=require('../src/memory/recall_pilot_v2');assert.equal(m.enabled('sample',''),false);assert.equal(m.enabled('sample','*'),false);assert.equal(m.enabled('sample','sample'),true);assert.ok(core.includes('recallPilotV2.directive'));assert.ok(world.includes('recallPilotV2.directive'));});
