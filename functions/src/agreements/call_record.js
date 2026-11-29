'use strict';
// Read before any transaction writes. Do not recreate a removed room or cross room ownership.
async function loadCallRecordRoom(tx,{db,APP_ID,uid,characterId,agreement}){
 const sid=agreement?.sessionId;
 if(typeof sid!=='string'||!sid||sid.includes('/'))return null;
 const ref=db.collection('artifacts').doc(APP_ID).collection('chat_sessions').doc(sid);
 const snap=await tx.get(ref), data=snap.data()||{};
 return snap.exists&&data.userId===uid&&data.characterId===characterId?{ref,data}:null;
}
function writeCallRecord(tx,{room,FieldValue,agreementId,agreement,status,durationSeconds=null,now=Date.now()}){
 if(!room||agreement?.method!=='call')return;
 const duration=Number.isFinite(durationSeconds)?Math.min(60,Math.max(0,Math.floor(durationSeconds))):null;
 const text=status==='completed'?(duration===null?'角色語音通話已結束':`角色語音通話　${String(Math.floor(duration/60)).padStart(2,'0')}:${String(duration%60).padStart(2,'0')}`):status==='missed'?'未接來電｜角色主動來電':'通話連線失敗｜未完成接通';
 const event={agreementId,status,durationSeconds:duration,reminderContent:String(agreement.reminderContent||agreement.content||'').slice(0,500),atMs:now};
 tx.set(room.ref.collection('messages').doc('role_call_'+agreementId),{sender:'system',type:'roleAgreementCall',text,path:'',timestamp:FieldValue.serverTimestamp(),...event});
 // Keep last event in this room only. No fabricated assistant dialogue or affinity increment.
 tx.update(room.ref,{lastRoleAgreementCall:event});
}
module.exports={loadCallRecordRoom,writeCallRecord};
