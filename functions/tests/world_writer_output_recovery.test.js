'use strict';
const test=require('node:test');
const assert=require('node:assert/strict');
const fs=require('node:fs');
const path=require('node:path');
const recovery=require('../open_world/writer_output_recovery');
const {isSafetyFailure}=require('../src/ai/provider_failure_policy');
const {hasModelMetaRefusal,isStandaloneRefusal}=require('../src/ai/writer_refusal_guard');
const {isChinesePlanningOutlineLeak}=require('../src/ai/internal_leak_detection');
const {isCreatorGuidance}=require('../open_world/status_template');
const {findRepeatedNarrative}=require('../src/chat/reply_duplicates');
const source=fs.readFileSync(path.join(__dirname,'../open_world/index.js'),'utf8');
// Exercise the actual deployed parser body without booting Firebase. Only the
// room-specific dependencies (including script normalization) are injected.
const block=source.slice(source.indexOf('      const speakerLabel = value'),source.indexOf('      let validation;',source.indexOf('      const speakerLabel = value')));
assert.match(block,/const parseWorldWriterResult/);
const dup=source.slice(source.indexOf('function normalizeWorldReplyForRepeat'),source.indexOf('// 世界觀房間專屬的低成本事件檢索'));
function makeParser(overrides={}) {
  const deps={profileNickname:'小雨',playerStoryLabel:'小雨',isWriterSafetyFailure:isSafetyFailure,hasModelMetaRefusal,isStandaloneRefusal,isChinesePlanningOutlineLeak,isCreatorGuidance,findRepeatedNarrative,normalizeAiResponseScript:s=>s,hasCustomStatusBar:true,wantsPlayerStatus:false,action:'send',statusCommand:null,worldRulePolicy:null,worldTaskPolicy:null,previousAiReplies:[],previousNarrativeSegments:[],customStatusTemplate:'',regenerateOriginalReply:'',...recovery,...overrides};
  return new Function(...Object.keys(deps),dup+'\n'+block+'\nreturn parseWorldWriterResult;')(...Object.values(deps));
}
const story='午後的陽光穿過圖書館的高窗，照在長桌上散落的書本與紙張。館員推著小車沿著木地板走過，將新到的書依照分類放回架上。遠處傳來鐘聲，幾位讀者輕聲交談之後收拾書包。'+
 '門邊的花瓶裡插著新鮮的百合，空氣中有淡淡的香氣。窗外的樹葉隨風搖動，街道上有人牽著狗散步。阿晴把桌上的茶杯移到窗邊，翻開新借的小說。她看著封面上的插圖，想起昨天在市集買到的書籤。'+
 '她將書籤放在第一頁，轉身對身旁的朋友說起附近新開的咖啡店。朋友笑著把地圖攤開，指向河岸旁的小路。兩人商量著等圖書館關門後再去散步，讓午後的時間慢慢流逝。';
const narrator={kind:'narrator',text:story};
const npc={kind:'npc',npcId:'a',name:'阿晴',text:'「要不要去看看新書？」'};
const player={kind:'npc',npcId:'',name:'小雨',text:'「我要去。」'};
const obj=(segments,extra={})=>({segments,...extra});
const result=(value,finish_reason='stop',message={})=>({choices:[{finish_reason,message:{content:typeof value==='string'?value:JSON.stringify(value),...message}}]});
test('complete valid draft preserves original metadata',()=>{const a=obj([narrator,npc],{statusBar:'地點：圖書館',memoryEvents:[{fact:'a'}]});assert.deepEqual(makeParser()(result(a)).parsed,a)});
test('trailing forged player speech retains complete prefix, no generated state',()=>{const a=makeParser()(result(obj([narrator,npc,player],{statusBar:'不應保留',affinityChanges:[{delta:5}],relationshipUpdates:[{}],memoryEvents:[{}],creatorStatusEvents:[{}],taskRewardEvents:[{}],playerStatus:{x:'y'},storyMinutesElapsed:100})));assert.equal(a.parseStrategy,'player_speech_prefix_only');assert.equal(a.removedPlayerSegments,1);assert.deepEqual(a.parsed.segments,[narrator,npc]);assert.deepEqual(Object.keys(a.parsed).sort(),['affinityChanges','memoryEvents','relationshipUpdates','segments']);assert.deepEqual(a.parsed.memoryEvents,[])});
test('later reactions depending on forged player speech are discarded',()=>{const a=makeParser()(result(obj([narrator,player,npc])));assert.deepEqual(a.parsed.segments,[narrator]);assert.equal(a.removedPlayerSegments,2)});
test('reject player at beginning, or only player',()=>{for(const segs of [[player,narrator],[player]])assert.equal(makeParser()(result(obj(segs))).reason,'player_speaker_segment')});
test('reject too short or disproportionate prefix',()=>{for(const segs of [[npc,player],[narrator,{...player,text:story.repeat(3)}]])assert.equal(makeParser()(result(obj(segs))).reason,'player_speaker_segment')});
test('reject unfinished prefix and truncated draft',()=>{assert.equal(makeParser()(result(obj([{...narrator,text:story.slice(0,-1)},player]))).reason,'player_speaker_segment');assert.equal(makeParser()(result(obj([narrator,player]),'length')).reason,'player_speaker_segment')});
test('no prefix salvage in regeneration, status command, strict status or reward settlement',()=>{for(const opts of [{action:'regenerate'},{statusCommand:{}},{worldRulePolicy:{}},{worldTaskPolicy:{}}])assert.equal(makeParser(opts)(result(obj([narrator,player]))).reason,'player_speaker_segment')});
test('full structured array can be recovered without metadata',()=>{const a=makeParser()(result([narrator,npc]));assert.equal(a.parseStrategy,'segment_array_only');assert.deepEqual(a.parsed.segments,[narrator,npc])});
test('reject arrays with player speaker, malformed segment or ambiguous fields',()=>{for(const value of [[narrator,player],[{kind:'unknown',text:story}],[{...npc,name:''}],[{...narrator,hidden:'x'}],['text']])assert.equal(makeParser()(result(value)).parsed,null)});
test('raw unstructured prose remains invalid; never fabricated JSON',()=>{assert.equal(makeParser()(result(story)).reason,'invalid_json')});
test('explicit structured content filter always takes priority',()=>{assert.equal(makeParser()(result(obj([narrator,player]),'content_filter')).reason,'provider_refusal');assert.equal(makeParser()(result(obj([narrator,player]),'stop',{refusal:'declined'})).reason,'provider_refusal')});
test('refusal or internal instruction in discarded tail is not erased',()=>{assert.equal(makeParser()(result(obj([narrator,player,{...npc,text:'作為一個AI，我不能回答。'}]))).reason,'provider_refusal');assert.equal(makeParser()(result(obj([narrator,player,{...npc,text:'reasoning_content'}]))).reason,'unsafe_segments')});
test('retained prefix still passes original duplicate detection',()=>{assert.equal(makeParser({previousAiReplies:[story]})(result(obj([narrator,player]))).reason,'repeated_story_output')});
test('player name after display limit is also checked',()=>{const segs=[...Array(12).fill(narrator),player];assert.equal(makeParser()(result(obj(segs))).parsed,null)});
test('backup format reminder explicitly retains safety and player agency',()=>{assert.match(recovery.BACKUP_FORMAT,/原有安全/);assert.match(recovery.backupFormatReminder('player_speaker_segment'),/不得代替玩家/);assert.equal(recovery.backupFormatReminder('provider_refusal'),'')});
test('standard story budget reserves later tiers within existing deadline',()=>{const b=recovery.standardStoryTierBudget;assert.equal(b({index:0,remaining:155000,tiers:3}),45000);assert.equal(b({index:1,remaining:100000,tiers:3}),40000);assert.equal(b({index:1,remaining:30000,tiers:3}),10000);assert.equal(b({index:2,remaining:20000,tiers:3}),20000);assert.ok(b({index:2,remaining:7000,tiers:3})<8000)});
test('safety and cancellation guards precede next tier; final validation remains',()=>{assert.match(source,/if \(checked.reason === 'provider_refusal'\)[\s\S]{0,450}break;/);assert.match(source,/if \(!decision.allowFallback\) \{\s*stopReason = decision.reason;\s*break;/);assert.match(source,/state.cancelledRequestId === requestId/);assert.match(source,/if \(parsed.segments.some\(playerSpeakerSegment\)\) \{\s*throw new HttpsError/)});
