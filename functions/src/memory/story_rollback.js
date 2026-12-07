'use strict';
// Server-only checkpoints and atomic selected-message deletion. No payment,
// affinity, receipt, quota, manual note, or reward-accounting writes here.
const crypto=require('node:crypto');
const MAX_SELECTED=100, MAX_SCAN=240, MAX_DERIVED=180;
const FIELDS={regular:['lastStoryTime','lastStoryLocation','latestStatusBar','fictionalTaskRewardsV1'],world:['storyClock','storyClockUpdatedAt','fictionalStoryClock','storyTimeAnchor','storyTimeAnchorUpdatedAt','creatorClockVersion','creatorAncientTimeCarry','creatorCountdownState','creatorCountdownTemplateHash','lastCreatorStatus','lastCreatorStatusTemplateHash','fictionalTaskRewardsV1']};
const millis=t=>typeof t?.toMillis==='function'?t.toMillis():t instanceof Date?t.getTime():0;
const revision=d=>Math.max(0,Number.isSafeInteger(d?.storyRollbackRevision)?d.storyRollbackRevision:0);
const validId=v=>typeof v==='string'&&v.length>0&&v.length<=150&&!/[\/\\#?\[\]\s]/u.test(v)&&v!=='.'&&v!=='..';
const isAi=m=>(m?.sender==='ai'||m?.role==='assistant')&&m?.type!=='callEnded';
const visible=m=>m?.sender!=='control'&&m?.type!=='callEnded';
function fingerprint(kind,m){
 const data=kind==='world'?(Array.isArray(m?.segments)?m.segments:[]).map(s=>[s?.kind||'',s?.npcId||'',s?.name||'',String(s?.text||''),s?.isStatusBar===true]):[String(m?.text||m?.content||''),String(m?.storyTime||''),String(m?.storyLocation||''),Object.entries(m?.statusBar||{}).sort(([a],[b])=>a.localeCompare(b))];
 return crypto.createHash('sha256').update(JSON.stringify(data)).digest('hex');
}
function pickState(kind,base,changes={}){
 const out={};for(const k of FIELDS[kind]){const value=Object.hasOwn(changes,k)?changes[k]:base?.[k];if(value!==undefined&&value!==null)out[k]=value;}return out;
}
function checkpoint(tx,room,id,kind,message,base,changes,npcNarrative){
 tx.set(room.collection('story_state_checkpoints').doc(id),{kind,hash:fingerprint(kind,message),state:pickState(kind,base,changes),...(npcNarrative?{npcNarrative}:{})});
}
function legacyState(kind,m){
 if(!m)return {};
 if(kind==='regular')return pickState(kind,{}, {lastStoryTime:m.storyTime||null,lastStoryLocation:m.storyLocation||null,latestStatusBar:m.statusBar&&typeof m.statusBar==='object'?m.statusBar:null});
 const hasStatus=(Array.isArray(m.segments)?m.segments:[]).some(s=>s?.isStatusBar===true&&String(s.text||'').trim());
 const status=hasStatus&&typeof m.creatorStatusContinuity==='string'?m.creatorStatusContinuity.trim():'';
 return pickState(kind,{}, {lastCreatorStatus:status||null,lastCreatorStatusTemplateHash:status?m.creatorStatusTemplateHash||null:null});
}
function restore(kind,m,snapshot){
 if(m&&snapshot?.kind===kind&&snapshot.hash===fingerprint(kind,m)&&snapshot.state&&typeof snapshot.state==='object')return pickState(kind,snapshot.state);
 return legacyState(kind,m);
}
function beforeCutoff(kind,data,cutoff){
 if(!cutoff)return false;
 const t=millis(data?.sourceCursor?.at)||millis(data?.sourceThrough?.at)||Number(data?.sourceThroughMillis||0)||((kind==='regular'&&data?.summaryVersion===4)?millis(data.createdAt):0);
 return t>0&&t<cutoff;
}
function resetSummary(kind,rolling,kept,epoch){
 if(kind==='regular')return {revision:(Number(rolling?.revision)||0)+1,backfillPending:true,editRebuildEpoch:epoch,publishedTurns:Math.max(0,...kept.map(d=>Number(d.throughTurn)||0))};
 return {manualRevision:(Number(rolling?.manualRevision)||0)+1,backfillPending:true,editRebuildEpoch:epoch,editRebuildUntil:Math.max(0,...kept.map(d=>Number(d.checkpoint)||0))};
}
function sourceAffected(kind,m,ids){
 if(m?.source==='manual'||m?.deletedByUser===true||m?.active===false)return false;
 const source=kind==='world'?m?.sourceRequestId:m?.sourceMessageId;
 // Unbound automated memory cannot be proven safe after deletion. Do not touch
 // separately authored shared notes or user deletion tombstones.
 return !source||ids.has(source)||require("./semantic_rewrite").contextRefs(m).some(r=>ids.has(r.id));
}
function latestText(kind,m){
 if(!m)return '';
 if(kind==='world'&&isAi(m))return String((m.segments||[]).findLast(s=>!s.isStatusBar)?.text||'').slice(0,180);
 return String(m.text||m.content||'').slice(0,180);
}
// A segment request changes only the chosen segment, not the rest of the message.
// All reads precede writes. The bounded transaction fails without deleting
// anything if a very large room cannot be handled safely in one operation.
async function deleteSelection({db,FieldValue,HttpsError,room,uid,kind,worldId,ids,segment,segments,lockRef,now}){
 const bad=()=>new HttpsError('invalid-argument','刪除範圍不正確（單次最多100則或段）');
 if(!Array.isArray(ids)||ids.some(id=>!validId(id))||ids.length>MAX_SELECTED)throw bad();
 const whole=new Set(ids), bySegment=new Map();
 if(segment){if(kind!=='world'||whole.size!==1||segments)throw bad();const id=ids[0];whole.clear();segments=[{id,index:segment.index}];}
 if(segments!==undefined){if(kind!=='world'||!Array.isArray(segments)||segments.length+whole.size>MAX_SELECTED)throw bad();
  for(const item of segments){if(!validId(item?.id)||!Number.isInteger(item.index)||item.index<0||item.index>100)throw bad();if(whole.has(item.id))continue;
   if(!bySegment.has(item.id))bySegment.set(item.id,new Set());bySegment.get(item.id).add(item.index);}}
 const selected=[...new Set([...whole,...bySegment.keys()])];
 if(!selected.length||selected.length>MAX_SELECTED||kind==='world'&&whole.has('opening'))throw bad();
 const epoch=crypto.randomUUID();
 return db.runTransaction(async tx=>{
  const roomSnap=await tx.get(room), rd=roomSnap.data()||{};
  if(!roomSnap.exists||rd.userId!==uid||(kind==='world'&&rd.worldId!==worldId))throw new HttpsError('permission-denied','沒有操作此聊天室的權限');
  const lock=lockRef?await tx.get(lockRef):null;
  if(rd.processing===true||lock?.exists&&Date.now()-Number(lock.data()?.lockedAtMillis||0)<360000)throw new HttpsError('failed-precondition','請等回覆完成後再刪除');
  const messages=room.collection('messages');
  const targets=await Promise.all(selected.map(id=>tx.get(messages.doc(id))));
  if(targets.some(s=>!s.exists))throw new HttpsError('not-found','部分訊息已不存在，請重新選取');
  const targetIds=new Set(selected),changed=new Map();let removeCount=0;
  for(const d of targets){const indexes=bySegment.get(d.id),m=d.data()||{};
   if(!indexes){removeCount++;continue;}
   if(!isAi(m)||!Array.isArray(m.segments)||[...indexes].some(i=>i>=m.segments.length))throw new HttpsError('invalid-argument','段落不存在');
   const kept=m.segments.filter((_,i)=>!indexes.has(i));
   if(!kept.length&&d.id!=='opening'){removeCount++;continue;}
   const next={...m,segments:kept};delete next.creatorStatusContinuity;delete next.creatorStatusRulesV2;changed.set(d.id,next);
  }
  const recent=await tx.get(messages.orderBy('timestamp','desc').limit(MAX_SCAN));
  // Firestore world user + AI use the same timestamp. AI is the later event.
  const ordered=recent.docs.slice().sort((a,b)=>millis(b.data()?.timestamp)-millis(a.data()?.timestamp)||(a.id===`ai_${b.id}`?-1:b.id===`ai_${a.id}`?1:0));
  const oldAi=ordered.find(d=>isAi(d.data()));
  const remaining=ordered.flatMap(d=>targetIds.has(d.id)?(changed.has(d.id)?[{id:d.id,data:()=>changed.get(d.id)}]:[]):[d]);
  const latest=remaining.find(d=>visible(d.data()));const nextAi=remaining.find(d=>isAi(d.data())&&(kind!=='world'||(d.data().segments||[]).length));
  if(recent.size===MAX_SCAN&&(!latest||!nextAi))throw new HttpsError('resource-exhausted','無法安全判定剩餘故事狀態，請縮小刪除範圍');
  const stateChanged=Boolean(oldAi&&targetIds.has(oldAi.id));
  const stateDoc=stateChanged&&nextAi&&!targetIds.has(nextAi.id)?await tx.get(room.collection('story_state_checkpoints').doc(nextAi.id)):null;
  const state=stateChanged?restore(kind,nextAi?.data(),stateDoc?.data()):pickState(kind,rd);
  const cutoff=Math.min(...targets.map(d=>millis(d.data()?.timestamp)));
  const userRoot=db.collection('users').doc(uid);
  if(kind==='regular'&&!validId(rd.characterId))throw new HttpsError('failed-precondition','聊天室角色資料不完整');
  const summaryRoot=kind==='world'?room:userRoot.collection('friendships').doc(rd.characterId).collection('chat_sessions').doc(room.id);
  const rollingRef=kind==='world'?room.collection('world_memory').doc('story'):summaryRoot.collection('memory_context').doc('recent');
  const entriesRef=kind==='world'?room.collection('story_summary_entries'):summaryRoot.collection('summaries');
  const autoRef=kind==='world'?userRoot.collection('worlds').doc(worldId).collection('sessions').doc(room.id).collection('memories'):room.collection('memories');
  const [rolling,entries,autos,affinities]=await Promise.all([tx.get(rollingRef),tx.get(entriesRef.limit(MAX_DERIVED+1)),tx.get(autoRef.limit(MAX_DERIVED+1)),kind==='world'&&stateChanged?tx.get(room.collection('character_affinities').limit(81)):null]);
  if(affinities?.size>80)throw new HttpsError('resource-exhausted','人物狀態過多，無法安全回溯');
  if(entries.size>MAX_DERIVED||autos.size>MAX_DERIVED)throw new HttpsError('resource-exhausted','此聊天室衍生記憶過多，需分批回溯');
  const kept=entries.docs.filter(d=>beforeCutoff(kind,d.data(),cutoff));const stale=entries.docs.filter(d=>!beforeCutoff(kind,d.data(),cutoff));
  const invalidAutos=autos.docs.filter(d=>sourceAffected(kind,d.data(),targetIds));
  if(selected.length*2+stale.length+invalidAutos.length+(affinities?.size||0)+2>480)throw new HttpsError('resource-exhausted','刪除範圍過大，請分批處理');
  for(const d of targets){if(changed.has(d.id)){tx.update(d.ref,{segments:changed.get(d.id).segments,editedAt:now,narrativeEditedAt:now,creatorStatusContinuity:FieldValue.delete(),creatorStatusRulesV2:FieldValue.delete()});}else tx.delete(d.ref);tx.delete(room.collection('story_state_checkpoints').doc(d.id));}
  if(lock?.exists)tx.delete(lockRef); // expired lock: fence an exceptionally late generation
  for(const d of stale)tx.delete(d.ref);
  // Reset rolling coverage only if the removed message could have contributed.
  // Increment its version even if retained, so old summary writes cannot win.
  const old=rolling.data()||{};
  if(!rolling.exists||!beforeCutoff(kind,old,cutoff))tx.set(rollingRef,{...resetSummary(kind,old,kept.map(d=>d.data()),epoch),updatedAt:now});
  else tx.set(rollingRef,{[kind==='regular'?'revision':'manualRevision']:(Number(old[kind==='regular'?'revision':'manualRevision'])||0)+1},{merge:true});
  for(const d of invalidAutos)tx.update(d.ref,{active:false,retrievalTerms:[],invalidatedByRollback:true,updatedAt:now});
  // Restore narrative NPC fields only. Real score, first-met entitlement and
  // billing/reward metadata are not reset or re-awarded.
  const savedNpc=stateDoc?.data()?.hash===fingerprint(kind,nextAi?.data())?stateDoc.data().npcNarrative:null;
  for(const d of affinities?.docs||[]){const n=savedNpc?.[d.id]||{};tx.update(d.ref,{currentThought:typeof n.currentThought==='string'?n.currentThought:FieldValue.delete(),currentRelationship:typeof n.currentRelationship==='string'?n.currentRelationship:FieldValue.delete(),relationshipUpdatedAt:now});}
  const patch={lastMessage:latestText(kind,latest?.data()),lastActivity:now,storyRollbackRevision:revision(rd)+1,storyRollbackAt:now};
  if(kind==='world'){patch.messageCount=Math.max(0,(Number(rd.messageCount)||0)-removeCount);if(targetIds.has(rd.lastSemanticSecretCheckedMessageId))patch.lastSemanticSecretCheckedMessageId=FieldValue.delete();}
  if(stateChanged)for(const k of FIELDS[kind])patch[k]=Object.hasOwn(state,k)?state[k]:FieldValue.delete();
  tx.update(room,patch);
  return {ok:true,removed:removeCount,storyTime:String(state.lastStoryTime||''),storyLocation:String(state.lastStoryLocation||''),restoredCheckpoint:Boolean(stateDoc?.exists&&stateDoc.data()?.hash===fingerprint(kind,nextAi?.data())),summaryRebuild:!rolling.exists||!beforeCutoff(kind,old,cutoff)};
 });
}
module.exports={deleteSelection,checkpoint,revision,validId,pickState,restore,fingerprint,beforeCutoff,resetSummary,sourceAffected};
