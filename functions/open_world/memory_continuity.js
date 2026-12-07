'use strict';
const crypto = require('node:crypto');
const semantic=require('../src/memory/semantic_rewrite');
const emptyQuery = () => ({docs:[],size:0,empty:true});
async function readMemoryLayer(read, fallback, logger, layer) {
  try { return await read(); } catch (error) {
    logger.warn('WORLD MEMORY LAYER READ FAILED', {layer,code:String(error?.code||error?.name||'unknown').slice(0,64)});
    return fallback;
  }
}
const validId = value => typeof value === 'string' && /^[A-Za-z0-9_-]{1,256}$/.test(value);
function sourceFingerprint(data) {
  const m = data || {};
  return crypto.createHash('sha256').update(JSON.stringify(m.sender==='ai' ? ['ai',(Array.isArray(m.segments)?m.segments:[]).filter(s=>s?.isStatusBar!==true).map(s=>[s?.kind||'',s?.npcId||'',s?.name||'',String(s?.text||'')])] : [m.sender||'',String(m.text||'')])).digest('hex');
}
// Existing records without source metadata are retained for compatibility.
// Known sources must still exist and match the original committed narrative.
async function filterWorldMemorySources({db,room,docs,kind,recentDocs=[],excludeAiId='',logger,uid,worldId,sessionId,rollbackApplied=false}) {
  const cache = new Map(recentDocs.map(d=>[d.id,d]));
  const candidates = [];
  for(const doc of docs) {
    const d=doc.data()||{};
    if(d.active===false||d.deletedByUser===true||d.supersededBy || (d.userId && d.userId!==uid)||(d.worldId&&d.worldId!==worldId)||(d.sessionId&&d.sessionId!==sessionId)) continue;
    const id=kind==='event'?d.requestId:d.sourceRequestId;
    if(kind!=='event' && (d.lockedByUser===true || d.source==='manual')) {candidates.push({doc,refs:[]});continue;}
    if(!id){if(!rollbackApplied||kind==='manual')candidates.push({doc,refs:[]});continue;}
    if(!validId(id))continue;
    const refs=kind==='event'?[{id,hash:d.sourceUserHash,role:['user','control']},{id:`ai_${id}`,hash:d.sourceAiHash,role:['ai']}]:[{id,hash:d.sourceUserHash,role:['user']}];
    for(const dep of semantic.contextRefs(d))refs.push({id:dep.id,hash:dep.hash,role:['user','ai','control']});
    if(excludeAiId && refs.some(r=>r.id===excludeAiId))continue;
    candidates.push({doc,refs});
  }
  const missing=[...new Set(candidates.flatMap(c=>c.refs.map(r=>r.id)))].filter(id=>!cache.has(id));
  // Bounded by the caller's existing candidate limits, reuse recent history reads.
  for(let i=0;i<missing.length;i+=50){
    const ids=missing.slice(i,i+50);
    const snapshots=await readMemoryLayer(()=>db.getAll(...ids.map(id=>room.collection('messages').doc(id))),[],logger,'source_validation');
    for(const s of snapshots)cache.set(s.id,s);
  }
  return candidates.filter(c=>c.refs.every(r=>{
    const s=cache.get(r.id); if(!s?.exists)return false;
    const m=s.data()||{}; if(!r.role.includes(m.sender))return false;
    return r.hash ? sourceFingerprint(m)===r.hash : !m.editedAt&&!m.regeneratedAt;
  })).map(c=>c.doc);
}
module.exports={emptyQuery,readMemoryLayer,sourceFingerprint,filterWorldMemorySources};
