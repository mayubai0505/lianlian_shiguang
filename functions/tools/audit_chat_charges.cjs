'use strict';
// READ ONLY. No refund, no writes, no transcript text in output.
const uid=String(process.argv[2]||'').trim();
const days=Number(process.argv[3]||7);
const sessionFilter=String(process.argv[4]||'').trim();
if(!uid||uid==='玩家UID'||uid.includes('/')||uid.length>128||!Number.isInteger(days)||days<1||days>90) {
  console.error('Usage: node functions/tools/audit_chat_charges.cjs UID [days:1-90] [sessionId]');process.exit(1);
}
const appId='lianlianshiguang';
const {getApps, initializeApp, applicationDefault}=require('firebase-admin/app');
const {getFirestore, FieldValue, Timestamp}=require('firebase-admin/firestore');
const {createReplyReceipts}=require('../src/chat/reply_receipts');
const app=getApps().find(a=>a.name==='[DEFAULT]') || initializeApp({projectId:appId,credential:applicationDefault()});
if(app.options.projectId!==appId) throw new Error('Unexpected Firebase project');
const db=getFirestore(app);const receipts=createReplyReceipts({db,FieldValue,appId});
const safeId=x=>typeof x==='string'&&x.length>0&&x.length<=200&&!x.includes('/');
function stamp(v){return v?.toDate?.()?.toISOString()||null;}
async function main(){
 const user=await db.collection('users').doc(uid).get();
 if(!user.exists) throw new Error('Player UID not found; verify the actual Firebase Auth UID.');
 const cutoff=Timestamp.fromMillis(Date.now()-days*86400000);
 const logs=db.collection('users').doc(uid).collection('flower_logs');
 const rows=[];let cursor=null,scanned=0;const cap=5000;let truncated=false;
 while(scanned<cap){
  let q=logs.where('createdAt','>=',cutoff).orderBy('createdAt','desc').limit(Math.min(200,cap-scanned));
  if(cursor)q=q.startAfter(cursor);const batch=await q.get();if(batch.empty)break;
  scanned+=batch.size;cursor=batch.docs.at(-1);
  for(const snap of batch.docs){
   const x=snap.data();const amount=Number(x.amount);if(!Number.isFinite(amount)||amount>=0)continue;
   const sid=String(x.sessionId||'');const world=String(x.type||'').startsWith('world_')||Boolean(x.worldId&&x.requestId);
   const regular=Boolean(x.characterId&&x.chatMode&&sid);
   if(!world&&!regular)continue;
   if(sessionFilter&&sid!==sessionFilter)continue;
   const kind=world?'world':'regular';let id=String(world?x.requestId||'':x.clientRequestId||'');
   let mid=String(x.messageId||'');let receipt=null, marker=null, reply=null, roomOwned=false;
   if(x.isTestMode===true){rows.push({logId:snap.id,timeUtc:stamp(x.createdAt),kind,amount:-amount,sessionId:sid,requestId:id,messageId:mid,result:'test_chat_no_durable_reply'});continue;}
   if(safeId(sid)){
    const room=db.collection('artifacts').doc(appId).collection(world?'world_chat_sessions':'chat_sessions').doc(sid);
    const rs=await room.get();roomOwned=rs.exists&&rs.data()?.userId===uid;
    if(roomOwned){
     if(world&&safeId(id)){
      const mk=await room.collection('messages').doc(id).get();marker=mk.exists?mk.data():null;
      if(!mid)mid=marker?.operation==='regenerate'?String(marker.targetId||''):`ai_${id}`;
     }
     if(safeId(mid)){const ms=await room.collection('messages').doc(mid).get();reply=ms.exists?ms.data():null;}
     if(!id&&reply?.clientRequestId)id=String(reply.clientRequestId);
    }
    const rr=receipts.ref(uid,kind,sid,id);if(rr){const ss=await rr.get();receipt=ss.exists?ss.data():null;}
    if(receipt?.messageId&&safeId(receipt.messageId)&&roomOwned&&receipt.messageId!==mid){mid=receipt.messageId;const ms=await room.collection('messages').doc(mid).get();reply=ms.exists?ms.data():null;}
   }
   const validReply=reply&&(reply.sender==='ai'||reply.role==='assistant')&&(world?(Array.isArray(reply.segments)&&reply.segments.some(s=>String(s?.text||'').trim())):Boolean(String(reply.text||reply.content||'').trim()));
   let result;
   if(receipt?.status==='success'&&receipt.cost!==-amount)result='receipt_cost_mismatch_review';
   else if(receipt&&receipt.status!=='success')result='charge_without_success_receipt_review';
   else if(validReply&&world&&(x.type==='world_regenerate'||marker?.operation==='regenerate')&&reply.regenerationRequestId!==id)result='regenerated_reply_replaced_review';
   else if(validReply)result='linked_reply_exists';
   else if(receipt?.status==='success')result='committed_receipt_reply_now_missing_review';
   else if(!roomOwned)result='room_missing_or_not_owned_review';
   else result='no_linked_reply_found_review';
   rows.push({logId:snap.id,timeUtc:stamp(x.createdAt),kind,amount:-amount,sessionId:sid,requestId:id,messageId:mid,receiptStatus:receipt?.status||null,result});
  }
  if(batch.size<200)break;
 }
 if(scanned>=cap)truncated=true;
 const counts={};const groups=new Map();for(const row of rows){counts[row.result]=(counts[row.result]||0)+1;if(row.requestId){const k=JSON.stringify([row.kind,row.sessionId,row.requestId]);const g=groups.get(k)||[];g.push(row.logId);groups.set(k,g);}}
 const repeatedRequestIds=[...groups].filter(([,ids])=>ids.length>1).map(([key,logIds])=>({request:JSON.parse(key),logIds}));
 console.log(JSON.stringify({readOnly:true,uid,days,sessionFilter,scanned,truncated,counts,repeatedRequestIds,rows,note:'Missing current messages may reflect deletion, regeneration, reset or legacy records. These rows are review candidates, not automatic refund decisions.'},null,2));
}
main().catch(e=>{console.error('Audit failed:',e?.code||e?.name,e?.message);process.exitCode=1;});
