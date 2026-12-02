'use strict';
// Read-only incident export, no transcript bodies, media URLs, tokens or write calls.
const fs = require('node:fs');
const path = require('node:path');
const crypto = require('node:crypto');
const {getApps, initializeApp, applicationDefault} = require('firebase-admin/app');
const {getFirestore, Timestamp} = require('firebase-admin/firestore');
const [uid, sid] = process.argv.slice(2);
const safeId = v => typeof v === 'string' && v.length > 0 && v.length <= 200 && !v.includes('/');
if (!safeId(uid) || !safeId(sid)) { console.error('Usage: node functions/tools/export_chat_incident.cjs UID SESSION_ID'); process.exit(1); }
const projectId = 'lianlianshiguang';
const app = getApps().find(a=>a.name==='[DEFAULT]') || initializeApp({projectId, credential:applicationDefault()});
if(app.options.projectId !== projectId) throw new Error('Unexpected Firebase project');
const db = getFirestore(app);
const windows = [
  ['2026-12-01 05:10–05:32 Taiwan', '2026-11-30T21:10:00Z', '2026-11-30T21:32:00Z'],
  ['2026-12-02 02:35–02:55 Taiwan', '2026-12-01T18:35:00Z', '2026-12-01T18:55:00Z'],
];
const key = crypto.randomBytes(32); // Never export the key. Equality can be compared only within this report.
const stamp = v => { try { return v?.toDate?.().toISOString() || null; } catch { return null; } };
const str = v => typeof v === 'string' ? v : '';
function fingerprint(s) { return s ? crypto.createHmac('sha256',key).update(s).digest('hex') : null; }
function messageRow(doc) {
  const d = doc.data() || {};
  const raw = str(d.text) || str(d.content);
  const normalized = raw.normalize('NFC').trim().replace(/\s+/gu,' ');
  return {id:doc.id, timeUtc:stamp(d.timestamp), sender:str(d.sender), role:str(d.role), type:str(d.type),
    clientRequestId:str(d.clientRequestId), userMessageId:str(d.userMessageId), chatMode:str(d.chatMode), billingType:str(d.billingType),
    textLength:[...raw.trim()].length, hasNonblankText:Boolean(raw.trim()), textFingerprint:fingerprint(normalized),
    isEdited:d.isEdited===true, editedAt:stamp(d.editedAt), isQixiOpening:d.isQixiOpening===true,
    hasStatusBar:d.statusBar!=null, hasCreatorStatusMetadata:Number.isInteger(d.creatorStatusBodyEnd),
    hasVoiceText:Boolean(str(d.voiceText).trim()), hasMediaPath:Boolean(str(d.path)), writerModelId:str(d.writerModelId)};
}
async function main(){
  const room=db.collection('artifacts').doc(projectId).collection('chat_sessions').doc(sid);
  const rs=await room.get();
  if(!rs.exists || rs.data()?.userId!==uid) throw new Error('Room missing or UID does not own room');
  const logs=db.collection('users').doc(uid).collection('flower_logs');
  const messages=room.collection('messages');
  const report={readOnly:true, projectId, uid, sessionId:sid, exportedAt:new Date().toISOString(),
    privacy:'No transcript text or media URL. Fingerprints compare normalized text equality only within this export; not semantic equality. Timing alone does not prove a message was retried or displayed.', windows:[]};
  for(const [label,start,end] of windows){
    const lower=Timestamp.fromDate(new Date(start)),upper=Timestamp.fromDate(new Date(end));
    const [ls,ms]=await Promise.all([
      logs.where('createdAt','>=',lower).where('createdAt','<',upper).orderBy('createdAt').limit(501).get(),
      messages.where('timestamp','>=',lower).where('timestamp','<',upper).orderBy('timestamp').limit(501).get()
    ]);
    const rows=new Map(ms.docs.slice(0,500).map(d=>[d.id,messageRow(d)]));
    const chargeRows=ls.docs.slice(0,500).map(doc=>{
      const d=doc.data()||{};
      return {logId:doc.id,timeUtc:stamp(d.createdAt),amount:typeof d.amount==='number'?d.amount:null,
        sessionId:str(d.sessionId),messageId:str(d.messageId),clientRequestId:str(d.clientRequestId),requestId:str(d.requestId),
        chatMode:str(d.chatMode),billingType:str(d.billingType),type:str(d.type),isTestMode:d.isTestMode===true,
        hasCharacterId:Boolean(str(d.characterId))};
    });
    const relevant=chargeRows.filter(r=>r.sessionId===sid && r.amount<0);
    // Look up the exact linked message even if it lies outside the time window.
    const ids=[...new Set(relevant.map(r=>r.messageId).filter(safeId))];
    const linked=new Map();
    for(let i=0;i<ids.length;i+=100){
      const docs=await db.getAll(...ids.slice(i,i+100).map(id=>messages.doc(id)));
      for(const d of docs) linked.set(d.id,d.exists?messageRow(d):null);
    }
    for(const r of relevant){r.linkedReply=safeId(r.messageId)?(linked.get(r.messageId)||null):null;}
    report.windows.push({label,startUtc:start,endUtcExclusive:end,logsTruncated:ls.size>500,messagesTruncated:ms.size>500,
      allFlowerLogs:chargeRows, roomChargeRows:relevant, messages:[...rows.values()]});
  }
  const out=path.resolve('chat_incident_20261202.json');
  fs.writeFileSync(out,JSON.stringify(report,null,2),'utf8');
  console.log('READ ONLY: export saved to '+out);
  console.log(report.windows.map(w=>`${w.label}: ${w.messages.length} messages, ${w.roomChargeRows.length} room charges`).join('\n'));
}
main().catch(e=>{console.error('Export failed:',e?.code||e?.name,e?.message);process.exitCode=1;});
