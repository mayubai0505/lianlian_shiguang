'use strict';
// Read-only Firestore diagnostic exporter. Run from the project root.
const fs = require('node:fs');
const path = require('node:path');
const {createRequire} = require('node:module');
const PROJECT = 'lianlianshiguang';
const [uid, sid, targetId, flag] = process.argv.slice(2);
const valid = s => typeof s === 'string' && /^[A-Za-z0-9_-]{1,160}$/.test(s);
if (!valid(uid) || !valid(sid) || (targetId && !valid(targetId)) || (flag && flag !== '--profile')) {
  console.error('Usage: node export_chat_diagnostics.cjs USER_UID SESSION_ID [MESSAGE_ID] [--profile]'); process.exit(1);
}
const req = createRequire(path.resolve('functions/package.json'));
const {initializeApp,applicationDefault,deleteApp} = req('firebase-admin/app');
const {getFirestore,FieldPath} = req('firebase-admin/firestore');
const app = initializeApp({projectId:PROJECT,credential:applicationDefault()});
const db = getFirestore(app);
const base = db.collection('artifacts').doc(PROJECT);
const output = {project:PROJECT,exportedAt:new Date().toISOString(),uid,sessionId:sid,errors:[],limits:{messagesBefore:80,messagesAfter:20,recentMessages:100,memories:100,summaries:30},notes:['Current snapshots, not historical snapshots at reply generation.','Missing or limited records do not prove absence.','Review private story text before sharing.']};
const pick = (d, keys) => Object.fromEntries(keys.filter(k=>Object.prototype.hasOwnProperty.call(d||{},k)).map(k=>[k,d[k]]));
const roomKeys = ['userId','characterId','worldId','worldName','playerProfileId','playerWorldProfile','profileUpdatedAt','playerName','playerIdentity','createdAt','updatedAt','lastActivity','lastMessageTime','messageCount','chatMode','mode','memoryScopeVersion','storyClock','storyTime','status','statusBar','statusFields','statusState','storyState','isPrivateTest','entrySource'];
const msgKeys = ['sender','role','text','content','timestamp','createdAt','updatedAt','editedAt','regeneratedAt','orderIndex','chatMode','mode','model','modelUsed','modelName','provider','requestId','playerProfileId','playerName','status','statusBar','storyClock','storyTime','type','replyTo','replyToMessageId'];
const memoryKeys = ['text','content','title','subtitle','scope','category','factKey','factValue','active','confidence','important','timestamp','createdAt','updatedAt','playerProfileId','sourceMessageId','sourceAiMessageId','sourceUserMessageId','sourceMessageIds','sourceDigest','sourceFingerprint','sourceSessionId','sessionId','deletedByUser','supersededBy','source','evidence','summary','event','eventType','description','characters','participants'];
const workKeys = ['name','worldName','background','worldSetting','worldLore','coreCharacterSetting','detailedPersonality','personality','toneAndStyle','socialInteraction','initialRelationship','playerIdentity','npcCharacters','characters','mainCharacters','npcs','relationships','storyOpening','story','storySummary','storyModeFirstLine','firstLine','customOutputFormat','customStatusTemplate','statusTemplate','statusBarTemplate','statusBar','updatedAt','createdAt'];
const scrub = (key,val) => /^(?:email|phone|phoneNumber|password|apiKey|accessToken|refreshToken|idToken|fcmToken|deviceToken|token|authorization|avatarPath|imageUrl|imageURL|photoURL|coverImage|imagePath|voiceId|voice_id|voicePreviewUrl|voice_preview_url|privateKey|secret|secrets|secretChapters)$/i.test(key) ? undefined : val;
const pack = (s,keys) => ({id:s.id, ...pick(s.data(),keys)});
async function section(label, fn) {try {output[label]=await fn();}catch(e){output.errors.push({section:label,code:String(e.code||e.name||'unknown')});}}
async function list(ref,field,limit,keys) {const s=await ref.orderBy(field,'desc').limit(limit+1).get(); return {limit,truncated:s.size>limit,items:s.docs.slice(0,limit).map(d=>pack(d,keys))};}
async function doc(ref,keys) {const s=await ref.get();return s.exists ? pack(s,keys):null;}
const summaryKeys = ['content','factualContent','summary','pendingChapterDraft','sourceCursor','sourceThroughMillis','sourceDigest','totalTurns','publishedTurns','throughTurn','revision','summaryVersion','backfillPending','legacyCoverageUnknown','createdAt','updatedAt','generatedAt','sessionId','characterId','worldId','lastSummarizedAt','lastSummarizedMessageId','sourceThrough','messageCount','manualRevision'];
async function main(){
 const [normal,world] = await Promise.all([base.collection('chat_sessions').doc(sid).get(),base.collection('world_chat_sessions').doc(sid).get()]);
 const owned=[normal,world].filter(s=>s.exists && s.data().userId===uid);
 if(owned.length!==1) throw new Error('ROOM_NOT_FOUND_OR_OWNER_MISMATCH_OR_AMBIGUOUS');
 const room=owned[0], r=room.data(), isWorld=room.ref.parent.id==='world_chat_sessions';
 const workId=isWorld?r.worldId:r.characterId;
 if(!valid(workId))throw new Error('INVALID_WORK_ID');
 output.roomType=isWorld?'world':'character'; output.workId=workId; output.room=pack(room,roomKeys);
 const msgs=room.ref.collection('messages');
 await section('messages',async()=>{
   if(!targetId)return {...await list(msgs,'timestamp',100,msgKeys),order:'newest-first',warning:'No reported message ID: latest messages only.'};
   const target=await msgs.doc(targetId).get();
   if(!target.exists||!target.data().timestamp) return {targetMissing:true,...await list(msgs,'timestamp',100,msgKeys),order:'newest-first'};
   const ts=target.data().timestamp;
   const [before,after]=await Promise.all([
     msgs.orderBy('timestamp','desc').orderBy(FieldPath.documentId(),'desc').startAfter(ts,target.id).limit(80).get(),
     msgs.orderBy('timestamp','asc').orderBy(FieldPath.documentId(),'asc').startAfter(ts,target.id).limit(20).get()
   ]);
   return {targetId,order:'oldest-first',items:[...before.docs.reverse(),target,...after.docs].map(d=>pack(d,msgKeys))};
 });
 const user=db.collection('users').doc(uid);
 if(isWorld){
   const wm=user.collection('worlds').doc(workId).collection('sessions').doc(sid);
   await Promise.all([
    section('workSettings',()=>doc(base.collection('worlds').doc(workId),workKeys)),
    section('rollingSummary',()=>doc(room.ref.collection('world_memory').doc('story'),summaryKeys)),
    section('summaries',()=>list(room.ref.collection('story_summary_entries'),'createdAt',30,summaryKeys)),
    section('events',()=>list(room.ref.collection('world_memory_events'),'createdAt',100,memoryKeys)),
    section('manualMemories',()=>list(wm.collection('shared_memories'),'timestamp',100,memoryKeys)),
    section('autoMemories',()=>list(wm.collection('memories'),'timestamp',100,memoryKeys)),
    section('npcRelations',async()=>{const q=await room.ref.collection('character_affinities').limit(101).get();return {truncated:q.size>100,items:q.docs.slice(0,100).map(d=>pack(d,['score','currentRelationship','currentThought','updatedAt']))};})
   ]);
 }else{
   const session=user.collection('friendships').doc(workId).collection('chat_sessions').doc(sid);
   await Promise.all([
    section('workSettings',async()=>{const pub=await doc(base.collection('public_characters').doc(workId),workKeys);return pub||await doc(base.collection('users').doc(uid).collection('private_characters').doc(workId),workKeys);}),
    section('rollingSummary',()=>doc(session.collection('memory_context').doc('recent'),summaryKeys)),
    section('summaries',()=>list(session.collection('summaries'),'createdAt',30,summaryKeys)),
    section('sessionMemories',()=>list(room.ref.collection('memories'),'timestamp',100,memoryKeys)),
    section('legacyMemories',()=>list(user.collection('characters').doc(workId).collection('shared_memories'),'timestamp',100,memoryKeys)),
    section('binding',async()=>{const s=await user.get();const u=s.data()||{};const selected=u.roomProfiles?.[sid]||null;const mirror=r.playerProfileId||null;const effective=selected||mirror||null;const conflict=!!(selected&&mirror&&selected!==mirror);return {selected,mirror,effective,conflict,profileExists:effective==='default'||(Array.isArray(u.profiles)&&u.profiles.some(p=>p.id===effective))};}),
    section('existingRetrievalLogs',async()=>{const q=await base.collection('memory_debug_logs').where('sessionId','==',sid).limit(101).get();return {truncated:q.size>100,items:q.docs.filter(d=>d.data().userId===uid&&d.data().characterId===workId).slice(0,100).map(d=>pack(d,['createdAt','chatMode','playerProfileId','candidateCounts','selectedMemories','selectedLores']))};})
   ]);
   const b=output.binding;
   if(b && valid(b.effective) && !b.conflict && b.profileExists){
     const p=user.collection('profile_memories').doc(b.effective);
     await section('characterMemories',()=>list(p.collection('characters').doc(workId).collection('memories'),'timestamp',100,memoryKeys));
     if(flag==='--profile')await section('profileMemories',()=>list(p.collection('memories'),'timestamp',100,memoryKeys));
     else output.notes.push('Profile-wide memories omitted by default because they may include other conversations.');
   }else output.notes.push('Profile memory omitted: missing or conflicting binding.');
 }
 const filename=path.resolve(`chat_diagnostics_${Date.now()}.json`);
 fs.writeFileSync(filename,JSON.stringify(output,scrub,2),{flag:'wx'});
 console.log('EXPORT OK:',filename);console.log('Type:',output.roomType,'Partial errors:',output.errors.length);
 if(output.errors.length) console.log('Some sections failed; see errors in JSON.');
}
main().catch(e=>{console.error('EXPORT FAILED:',String(e.code||e.name),String(e.message||'').slice(0,250));process.exitCode=1;}).finally(()=>deleteApp(app));
