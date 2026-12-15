'use strict';
const test=require('node:test');
const assert=require('node:assert/strict');
const fs=require('node:fs');
const path=require('node:path');
const {THOUGHT_OWNERSHIP_DIRECTIVE,guardPlayerThoughtRows:guard}=require('../src/chat/creator_advanced_status');
const opts={playerName:'顧昀',otherNames:['冷堯','韓獄'],template:'💭 內心話：\n顧昀：\n冷堯：\n地點：\n📱 群組：'};
const hidden='（未提供心聲）';
test('reported inline multi-actor thought: no invented player thought, no blind name swap',()=>{
 const input='💭 顧昀：我這輩子從來沒有維持過任何東西。\n\n冷堯：我不知道要怎麼維持這段關係。\n地點：貴賓室';
 assert.deepEqual(guard(input,opts),{text:'💭 顧昀：'+hidden+'\n\n冷堯：我不知道要怎麼維持這段關係。\n地點：貴賓室',changed:1});
});
test('only explicitly labelled player thought matching current evidence stays',()=>{
 const s='💭 心聲：\n顧昀：「我想回家。」\n冷堯：我想留下她。';
 assert.equal(guard(s,{...opts,playerInput:'（心想：我想回家。）'}).text,s);
 for(const input of ['我想回家。','「我想回家。」','（心想：我想出去。）'])assert.equal(guard(s,{...opts,playerInput:input}).changed,1);
 assert.equal(guard(s,{...opts,playerInput:'心聲：我想回家。',history:true}).changed,1);
});
test('known actor labels and unknown NPCs remain unchanged',()=>{
 const s='💭 內心話：\n冷堯：她還在生氣。\n韓獄：我先出門。\n路人：我不認識他。';assert.equal(guard(s,opts).text,s);
});
test('same name NPC is ambiguous, explicit player label still guarded',()=>{
 const s='💭 心聲：\n顧昀：我是同名 NPC。\n玩家：這是推測。';
 assert.equal(guard(s,{...opts,otherNames:['顧昀']}).text,'💭 心聲：\n顧昀：我是同名 NPC。\n玩家：'+hidden);
});
test('unrelated status and group chat are not thought',()=>{
 const s='💭 心聲：\n冷堯：我很平靜。\n📱 群組：\n顧昀：我到了。\n地點：客廳\n顧昀：已到家';assert.equal(guard(s,opts).text,s);
 const q='玩家：顧昀\n顧昀：位置未知\n玩家好感度：50\n顧昀的服裝：黑色';assert.equal(guard(q,opts).text,q);
});
test('plain declared heading terminates thought group',()=>{
 const s='內心話：\n冷堯：我想她。\n公會頻道：\n顧昀：收到。';assert.equal(guard(s,{...opts,template:'內心話：\n公會頻道：'}).text,s);
});
test('explicit named label and pipe layout keep formatting',()=>{
 for(const [s,expected] of [['顧昀的心聲：她想離開。','顧昀的心聲：'+hidden],['💭 顧昀｜她想離開。','💭 顧昀｜'+hidden],['💭 人物心聲｜顧昀：她想離開。','💭 人物心聲｜顧昀：'+hidden],['🗯️ 玩家內心話: 她想離開。','🗯️ 玩家內心話: '+hidden]])assert.equal(guard(s,opts).text,expected);
});
test('heading-only thought and quoted continuation are removed without changing other rows',()=>{
 const s='💭 人物心聲｜顧昀\n「我想他」\n📍 地點：家';
 const expected='💭 人物心聲｜顧昀\n'+hidden+'\n📍 地點：家';
 assert.equal(guard(s,opts).text,expected);assert.deepEqual(guard(expected,opts),{text:expected,changed:0});
 const s2='💭 顧昀：第一句\n  第二句\n冷堯：另一段';assert.equal(guard(s2,opts).text,'💭 顧昀：'+hidden+'\n冷堯：另一段');
});
test('unknown profile never guessed, generic explicit label supported',()=>{
 assert.equal(guard('💭 顧昀：心聲',{playerName:''}).changed,0);
 assert.equal(guard('💭 玩家：心聲',{playerName:''}).text,'💭 玩家：'+hidden);
});
test('same input is idempotent and CRLF retained',()=>{
 const s='💭 顧昀：無根據\r\n冷堯：原文\r\n地點：房間';const first=guard(s,opts);assert.equal(first.text,'💭 顧昀：'+hidden+'\r\n冷堯：原文\r\n地點：房間');assert.deepEqual(guard(first.text,opts),{text:first.text,changed:0});
});
test('shared directive protects actual actor viewpoint and preserves template',()=>{
 for(const word of ['思考者本人','不得依主角順序','不得將玩家的台詞','不得將','創作者其餘欄位'])assert.ok(THOUGHT_OWNERSHIP_DIRECTIVE.includes(word));
});
test('regular and world use same directive, scrub prior data and final creator footer before write',()=>{
 const read=f=>fs.readFileSync(path.join(__dirname,'..',f),'utf8');const r=read('src/core.js'),w=read('open_world/index.js');
 for(const s of [r,w])assert.match(s,/const statusPlayerNameDirectiveV1 = \[\s*THOUGHT_OWNERSHIP_DIRECTIVE/);
 assert.match(r,/guardRegularThoughtV2\(customStatusGuard\.clean\(extractPreviousCustomStatus\(chatHistory/);
 assert.match(r,/const footerV2=cleanDisplayText\.slice\(thoughtBodyV2\.length\)/);
 assert.ok(r.indexOf('STATUS_THOUGHT_OWNERSHIP_V2')<r.indexOf('creatorStatusDisplayMetadata = (() =>'));
 assert.match(w,/const previousCreatorStatus = guardWorldThoughtV2/);
 assert.match(w,/newCreatorStatusForPersistence=checkedStatus\(newCreatorStatusForPersistence\)/);
 assert.ok(w.indexOf('STATUS_THOUGHT_OWNERSHIP_V2')<w.indexOf('const visibleText=statusParts.filter(hasStatusContent)'));
});
