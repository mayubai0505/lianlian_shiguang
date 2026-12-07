'use strict';
const crypto = require('crypto');
const {indexPayload} = require('./search_index');
const {readableAutoRecord,validatePlayerSubject} = require('./subject_guard');
const clean = v => String(v ?? '').trim();
const validId = v => typeof v === 'string' && v.length > 0 && v.length <= 150 && !/[\/\x00-\x1f]/u.test(v) && v !== '.' && v !== '..';
const hash = v => crypto.createHash('sha256').update(String(v)).digest('hex');
const millis = v => typeof v?.toMillis === 'function' ? v.toMillis() : v instanceof Date ? v.getTime() : 0;
const factId = (profileId, factKey) => 'fact_' + hash(JSON.stringify([profileId, factKey])).slice(0,40);
function bindingMatches(room, owner, {uid, sessionId, characterId, profileId}) {
  if (!room || !owner || room.userId !== uid || clean(room.characterId) !== characterId) return false;
  const mirror = clean(room.playerProfileId), selected = clean(owner.roomProfiles?.[sessionId]);
  return validId(profileId) && profileId !== '__unresolved__' && Boolean(mirror || selected) &&
    (!mirror || mirror === profileId) && (!selected || selected === profileId) &&
    (profileId === 'default' || (Array.isArray(owner.profiles) && owner.profiles.some(p=>clean(p?.id)===profileId && clean(p?.name))));
}
function eligibleRecord(d, scope) {
  if (!d || d.source !== 'auto' || d.active === false || d.deletedByUser === true || d.migratedTo || d.supersededBy) return false;
  if (clean(d.playerProfileId) !== scope.profileId || clean(d.characterId) !== scope.characterId ||
      clean(d.sourceSessionId) !== scope.sessionId || clean(d.sourceAppId) !== scope.appId ||
      (d.sessionId && clean(d.sessionId) !== scope.sessionId)) return false;
  if (!validId(d.sourceMessageId) || !/^[a-f0-9]{64}$/.test(clean(d.sourceHash)) || d.sourceRole !== 'user' ||
      typeof d.text !== 'string' || !d.text.trim() || d.text.length > 900 || !clean(d.evidence) || !millis(d.timestamp) || !readableAutoRecord(d)) return false;
  return true;
}
function sourceMatches(d, m, profileId) {
  return Boolean(m && (m.sender === 'user' || m.role === 'user') && m.sender !== 'ai' && m.role !== 'assistant' &&
    (!m.playerProfileId || clean(m.playerProfileId) === profileId) && typeof m.text === 'string' &&
    hash(m.text) === d.sourceHash && m.text.includes(d.evidence) &&
    validatePlayerSubject({memory:d.text,evidence:d.evidence,source:m.text,playerName:d.playerNameSnapshot,factKey:d.factKey}));
}
// Idempotent bounded migration. Old source documents are never modified. A
// primary destination (even inactive/deleted) always wins over old records.
async function migrateSessionMemory({db, FieldValue, appId, uid, sessionId, characterId, profileId, canonicalize, pageSize=10}) {
  if (![appId,uid,sessionId,characterId,profileId].every(validId) || typeof canonicalize !== 'function') return {complete:false, skipped:true, copied:0};
  const scope={appId,uid,sessionId,characterId,profileId};
  const userRef=db.collection('users').doc(uid), roomRef=db.collection('artifacts').doc(appId).collection('chat_sessions').doc(sessionId);
  const marker=roomRef.collection('memory_migrations').doc('room_v1_'+hash(profileId).slice(0,24));
  const profile=userRef.collection('profile_memories').doc(profileId);
  const sources={profile:profile.collection('memories'),character:profile.collection('characters').doc(characterId).collection('memories')};
  if(profileId==='default')sources.legacy=userRef.collection('characters').doc(characterId).collection('memories');
  const cap=Math.max(1,Math.min(25,Number(pageSize)||10));
  // Fast path for finished rooms; no legacy queries per chat after completion.
  const markerBefore=await marker.get();
  if(markerBefore.data()?.complete===true)return {complete:true,copied:0};
  return db.runTransaction(async tx=>{
    const [room,owner,stateSnap]=await Promise.all([tx.get(roomRef),tx.get(userRef),tx.get(marker)]);
    if(!room.exists||!owner.exists||!bindingMatches(room.data(),owner.data(),scope))return {complete:false,skipped:true,copied:0};
    const state=stateSnap.data()||{};
    if(state.complete===true)return {complete:true,copied:0};
    const progress={...(state.progress||{})};
    const candidates=[]; let skipped=0;
    for(const [label,source] of Object.entries(sources)){
      if(progress[label]?.done===true)continue;
      let q=source.where('sourceSessionId','==',sessionId).orderBy('__name__').limit(cap+1);
      if(validId(progress[label]?.cursor))q=q.startAfter(progress[label].cursor);
      const page=await tx.get(q), docs=page.docs.slice(0,cap);
      for(const doc of docs){
        const d=doc.data()||{};
        if(!eligibleRecord(d,scope)){skipped++;continue;}
        const factKey=canonicalize(d.factKey,{category:d.category});
        if(!factKey){skipped++;continue;}
        candidates.push({doc,d,factKey});
      }
      progress[label]={done:page.docs.length<=cap,cursor:docs.at(-1)?.id||''};
    }
    const verified=[];
    const ids=[...new Set(candidates.map(c=>c.d.sourceMessageId))];
    const messages=new Map(await Promise.all(ids.map(async id=>[id,await tx.get(roomRef.collection('messages').doc(id))])));
    for(const c of candidates){
      const snap=messages.get(c.d.sourceMessageId);
      if(snap.exists&&sourceMatches(c.d,snap.data(),profileId))verified.push(c);else skipped++;
    }
    // Prefer newer verified facts within this bounded batch. Never overwrite a
    // fact previously written/edited/deleted in the destination room.
    verified.sort((a,b)=>millis(b.d.sourceTimestamp||b.d.timestamp)-millis(a.d.sourceTimestamp||a.d.timestamp));
    const dest=roomRef.collection('memories'), pending=[], seen=new Set();
    const unique=verified.filter(c=>{if(seen.has(c.factKey)){skipped++;return false;}seen.add(c.factKey);return true;});
    const checked=await Promise.all(unique.map(async c=>{
      const target=dest.doc(factId(profileId,c.factKey));
      const [existing,same]=await Promise.all([tx.get(target),tx.get(dest.where('factKey','==',c.factKey).limit(100))]);
      return {c,target,existing,same};
    }));
    for(const {c,target,existing,same} of checked){
      if(existing.exists||same.docs.length>=100||same.docs.some(x=>clean(x.data()?.playerProfileId)===profileId)){skipped++;continue;}
      const d=c.d;
      const record={text:d.text,scope:'session',playerProfileId:profileId,characterId,sessionId,
        playerNameSnapshot:clean(d.playerNameSnapshot),factKey:c.factKey,factValue:clean(d.factValue).slice(0,240),
        category:clean(d.category).slice(0,80)||'personal',source:'auto',active:true,isFavorite:d.isFavorite===true,
        confidence:Number.isFinite(d.confidence)?d.confidence:0,important:d.important===true,
        sourceMessageId:d.sourceMessageId,sourceSessionId:sessionId,sourceAppId:appId,sourceHash:d.sourceHash,sourceRole:'user',
        evidence:clean(d.evidence),sourceMessage:clean(d.sourceMessage).slice(0,500),timestamp:d.timestamp,
        sourceTimestamp:d.sourceTimestamp||d.timestamp,updatedAt:d.updatedAt||d.timestamp,
        subjectType:clean(d.subjectType)||'player',subjectSchemaVersion:Number(d.subjectSchemaVersion)||1,
        migrationSourcePath:c.doc.ref.path,migratedAt:FieldValue.serverTimestamp()};
      pending.push({target,record});
    }
    for(const {target,record} of pending)tx.create(target,{...record,...indexPayload(record)});
    const complete=Object.keys(sources).every(k=>progress[k]?.done===true);
    tx.set(marker,{complete,progress,profileId,characterId,copied:Number(state.copied||0)+pending.length,skipped:Number(state.skipped||0)+skipped,updatedAt:FieldValue.serverTimestamp()});
    return {complete,copied:pending.length,skipped};
  });
}
// Manually authored shared memories belong to the physical room path, never to
// a role-wide fallback. They are narrative hints, not authoritative facts.
async function loadRoomSharedMemories(roomRef, limit=10){
  const snap=await roomRef.collection('shared_memories').orderBy('timestamp','desc').limit(Math.max(1,Math.min(10,limit))).get();
  return snap.docs.map(doc=>{const d=doc.data()||{};return {id:'manual_'+doc.id,scope:'session',title:clean(d.title).slice(0,80),subtitle:clean(d.subtitle).slice(0,80),content:clean(d.content).slice(0,700),active:true,timestamp:d.timestamp||null,confidence:1};}).filter(m=>m.content);
}
module.exports={migrateSessionMemory,loadRoomSharedMemories,eligibleRecord,sourceMatches,bindingMatches,factId,validId};
