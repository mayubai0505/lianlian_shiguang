'use strict';
// Recovery is for completed, non-refused structured drafts only. Never use it
// to reconstruct blocked content, invent dialogue, or turn raw prose into JSON.
function isExplicitSegment(item) {
  return item && typeof item === 'object' && !Array.isArray(item) &&
    Object.keys(item).every(k=>['kind','npcId','name','text','isStatusBar'].includes(k)) &&
    ['narrator','npc'].includes(item.kind) && typeof item.text === 'string' &&
    item.text.trim().length > 0 && !item.isStatusBar &&
    (item.kind !== 'npc' || (typeof item.name === 'string' && item.name.trim().length > 0));
}
function narrativeOnly(segments) {
  // No model-produced state or facts may survive an incomplete draft.
  return {segments:segments.map(s=>({kind:s.kind,text:s.text,
    ...(s.kind==='npc'?{npcId:typeof s.npcId==='string'?s.npcId:'',name:s.name}:{})})),
    affinityChanges:[],relationshipUpdates:[],memoryEvents:[]};
}
function recoverSegmentArray(value, {finishReason, eligible, maxSegments, isPlayerSpeaker}) {
  if (!eligible || finishReason !== 'stop' || !Array.isArray(value) ||
      !value.length || value.length>maxSegments ||
      !value.every(isExplicitSegment) || value.some(isPlayerSpeaker)) return null;
  return narrativeOnly(value);
}
function recoverPlayerSpeechPrefix(value, {finishReason, eligible, maxSegments, isPlayerSpeaker, visibleText}) {
  if (!eligible || finishReason !== 'stop' || !Array.isArray(value?.segments)) return null;
  const all=value.segments;
  const first=all.findIndex(isPlayerSpeaker);
  if(first<1) return null;
  // Retain only the contiguous prefix before the first invalid player segment.
  // Later NPC responses might depend on dialogue the player never authored.
  const prefix=all.slice(0,Math.min(first,maxSegments));
  if(!prefix.every(isExplicitSegment) || prefix.some(isPlayerSpeaker))return null;
  const texts=prefix.map(visibleText);
  if(texts.some(t=>!t) || !/[。！？.!?…」』”’]$/u.test(texts.at(-1)))return null;
  const retained=texts.join('').length;
  const original=all.filter(s=>!s?.isStatusBar).map(visibleText).join('').length;
  // Don't charge a full-price turn for a fragment of the original draft.
  if(retained<200 || retained<original*.65)return null;
  return {parsed:narrativeOnly(prefix),removedSegments:all.length-prefix.length,retainedCharacters:retained};
}
const BACKUP_FORMAT='\n【備援輸出格式】只輸出一個完整 JSON 物件，不得輸出 Markdown、小說純文字或解釋。segments 為非空陣列，每段 kind 僅 narrator 或 npc，text 為字串；NPC 保留正確 npcId 與 name。不可把玩家姓名、玩家、user、player、你或妳當作發言者，也不可改名代寫玩家。遵守原有安全、人物、字數及狀態欄規則；statusBar、playerStatus 等適用欄位置於最外層。字串內換行、引號及反斜線須正確跳脫。';
const PLAYER_SPEAKER_REMINDER='\n【上一草稿發言者驗證失敗】不得代替玩家新增台詞、心聲或重大決定，也不可將玩家發言改標為 NPC 或旁白。僅續寫其他角色的反應及環境變化，保留玩家原始輸入及原有安全規則。';
function backupFormatReminder(reason) {
  return reason==='player_speaker_segment'?PLAYER_SPEAKER_REMINDER:'';
}
function standardStoryTierBudget({index,remaining,tiers}) {
  const limits=[45000,40000,65000];
  const later=Math.max(0,tiers-index-1);
  // Reserve 20s for every remaining tier when possible. If budget is already
  // tight, keep the existing 8s minimum-attempt gate rather than extending it.
  const reserve=Math.min(later*20000,Math.max(0,remaining-8000));
  return Math.min(limits[index]??35000,remaining-reserve);
}
module.exports={recoverSegmentArray,recoverPlayerSpeechPrefix,BACKUP_FORMAT,backupFormatReminder,standardStoryTierBudget};
