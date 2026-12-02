'use strict';
// Server-only request receipts. Never authorize writes from Firestore clients.
const crypto = require('crypto');
const COLLECTION = '_chat_reply_receipts_v1';
const LEASE_MS = 360000;
const valid = (s, n=200) => typeof s === 'string' && s.length > 0 && s.length <= n && !/[\/\r\n\0]/u.test(s);
function createReplyReceipts({db, FieldValue, appId}) {
  function ref(uid, kind, sid, id) {
    if (!valid(uid) || !['regular','world'].includes(kind) || !valid(sid, 200) || !valid(id)) return null;
    return db.collection(COLLECTION).doc(crypto.createHash('sha256').update(JSON.stringify([appId,uid,kind,sid,id])).digest('hex'));
  }
  function start(tx, r, {uid,kind,sid,id,owner}) {
    if (!r) return;
    tx.set(r,{uid,kind,sessionId:sid,requestId:id,owner,status:'processing',leaseUntilMs:Date.now()+(kind==='world'?210000:LEASE_MS),updatedAt:FieldValue.serverTimestamp()});
  }
  function assertProcessing(snap, owner) {
    if (!snap) return;
    const d=snap.data();
    if (!snap.exists || d?.status !== 'processing' || d.owner !== owner || Date.now() >= Number(d.leaseUntilMs||0)) {
      const e=new Error('CHAT_REPLY_LEASE_LOST');e.code='CHAT_REPLY_LEASE_LOST';throw e;
    }
  }
  function success(tx,r,{messageId,cost,atomicRegenerate=false}) {
    if (!r) return;
    tx.update(r,{status:'success',messageId,atomicRegenerate,charged:Number(cost)>0,cost:Math.max(0,Number(cost)||0),updatedAt:FieldValue.serverTimestamp()});
  }
  async function finish(r,owner,status='failed',errorCode='') { // PROVIDER_FAILURE_DETAILS_V1_2
    if (!r) return;
    await db.runTransaction(async tx=>{
      const s=await tx.get(r);const d=s.data();
      if(s.exists && d?.status==='processing' && d.owner===owner) tx.update(r,{status,charged:false,cost:0,errorCode:status==='failed'&&['AI_CONTENT_FILTERED','AI_TIMEOUT','AI_PROVIDER_402','AI_PROVIDER_403','AI_INTERNAL_ERROR'].includes(errorCode)?errorCode:'',updatedAt:FieldValue.serverTimestamp()});
    });
  }
  async function read(uid,kind,sid,id) {
    const r=ref(uid,kind,sid,id);
    if(!r)return {status:'unknown'};
    let s=await r.get();let d=s.data();
    if(!s.exists || d?.uid!==uid || d.kind!==kind || d.sessionId!==sid || d.requestId!==id)return {status:'unknown'};
    if(d.status==='processing' && Date.now()>=Number(d.leaseUntilMs||0)) {
      // Expiry competes with the billing transaction on the same document.
      // A late writer cannot charge after this terminal state is committed.
      await db.runTransaction(async tx=>{
        const fresh=await tx.get(r);const f=fresh.data();
        if(fresh.exists && f?.status==='processing' && Date.now()>=Number(f.leaseUntilMs||0))tx.update(r,{status:'failed',charged:false,cost:0,updatedAt:FieldValue.serverTimestamp()});
      });
      s=await r.get();d=s.data();
    }
    const out={status:d.status,requestId:id,sessionId:sid,kind,messageId:d.messageId||'',atomicRegenerate:d.atomicRegenerate===true,charged:d.charged===true,cost:Number(d.cost)||0};
    if(d.status==='failed' && ['AI_CONTENT_FILTERED','AI_TIMEOUT','AI_PROVIDER_402','AI_PROVIDER_403','AI_INTERNAL_ERROR'].includes(d.errorCode))out.errorCode=d.errorCode;
    if(d.status==='success' && kind==='regular' && valid(d.messageId)) {
      // Never recover another player's room; receipt contains no chat text.
      const room=db.collection('artifacts').doc(appId).collection('chat_sessions').doc(sid);
      const rs=await room.get();
      if(rs.exists && rs.data()?.userId===uid) {
        const ms=await room.collection('messages').doc(d.messageId).get();const m=ms.data();
        if(ms.exists && m?.clientRequestId===id && (m.sender==='ai'||m.role==='assistant')) {
          out.response=String(m.text||m.content||'');
          out.voiceText=String(m.voiceText||'');out.affectionChange=0;
          for(const k of ['storyTime','storyLocation','statusBar','statusBarChanges','creatorStatusBodyEnd','creatorStatusTextHash'])if(m[k]!==undefined)out[k]=m[k];
        }
      }
    }
    return out;
  }
  return {ref,start,assertProcessing,success,finish,read};
}
module.exports={createReplyReceipts,LEASE_MS};
