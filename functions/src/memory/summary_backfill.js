'use strict';
// A cursor is an exact Firestore timestamp + document ID, never a mutable count.
const {FieldPath,Timestamp}=require('firebase-admin/firestore');
const crypto=require('crypto');
const cursorOf=doc=>({at:doc.data().timestamp,id:doc.id});
const validCursor=c=>Boolean(c?.at && Number.isInteger(c.at.seconds) && Number.isInteger(c.at.nanoseconds) && typeof c.id==='string' && c.id);
function sameTime(a,b){return a?.seconds===b?.seconds && a?.nanoseconds===b?.nanoseconds;}
function sameVersion(a,b){return Boolean(a?.exists && b?.exists && a.updateTime && b.updateTime && sameTime(a.updateTime,b.updateTime));}
function sameCursor(a,b){return !validCursor(a)&&!validCursor(b) || validCursor(a)&&validCursor(b)&&a.id===b.id&&sameTime(a.at,b.at);}
function legacyMillisBoundary(ms){return Number.isFinite(ms)&&ms>0?Timestamp.fromMillis(Math.floor(ms)+1):null;}
async function readPage(messages,{cursor,boundary,limit=64}={}){
 let query=messages.orderBy('timestamp','asc').orderBy(FieldPath.documentId(),'asc');
 if(validCursor(cursor))query=query.startAfter(cursor.at,cursor.id);
 else if(boundary)query=query.startAt(boundary);
 return (await query.limit(limit+1).get()).docs;
}
// Do not split equal timestamp groups (world user + AI are committed together).
// Do not mark a trailing unanswered user message as summarized.
function selectBatch(docs,{render,maxMessages=40,maxChars=60000,scanLimit=64,requireAi=true}={}){
 let used=[], selected=[], chars=0, lastComplete=0, lastCompleteSelected=0;
 for(let i=0;i<docs.length;){
  let j=i+1;while(j<docs.length && sameTime(docs[i].data().timestamp,docs[j].data().timestamp))j++;
  if(j>scanLimit || (j===docs.length && docs.length>scanLimit))break;
  const group=docs.slice(i,j);
  // Keep paired user before AI, independently of document-ID sorting.
  const ordered=group.slice().sort((a,b)=>{const rank=d=>d.data().sender==='ai'?1:0;return rank(a)-rank(b);});
  const items=ordered.map(d=>({doc:d,...render(d)})).filter(x=>x.text);
  const extra=items.reduce((n,x)=>n+x.text.length+1,0);
  if(selected.length+items.length>maxMessages || chars+extra>maxChars)break;
  used.push(...group);selected.push(...items);chars+=extra;
  if(items.some(x=>x.role==='assistant') || !items.length && lastComplete===used.length-group.length){lastComplete=used.length;lastCompleteSelected=selected.length;}
  i=j;
 }
 if(requireAi){used=used.slice(0,lastComplete);selected=selected.slice(0,lastCompleteSelected);}
 return {docs:used,items:selected,cursor:used.length?cursorOf(used[used.length-1]):null,hasMore:used.length<docs.length};
}
async function claimLease(db,ref,FieldValue,{cooldownMs=60000,leaseMs=120000,budgetRef=null,dailyCap=24}={}){
 const token=crypto.randomUUID();
 return db.runTransaction(async tx=>{const old=(await tx.get(ref)).data()||{};const budget=budgetRef?(await tx.get(budgetRef)).data()||{}:{};const now=Date.now();
  if(Number(old.until||0)>now || Number(old.nextAllowedAt||0)>now || budgetRef&&Number(budget.count||0)>=dailyCap)return null;
  tx.set(ref,{token,until:now+leaseMs,nextAllowedAt:now+cooldownMs,updatedAt:FieldValue.serverTimestamp()},{merge:true});if(budgetRef)tx.set(budgetRef,{count:FieldValue.increment(1),updatedAt:FieldValue.serverTimestamp()},{merge:true});return token;});
}
async function releaseLease(db,ref,token,FieldValue){
 await db.runTransaction(async tx=>{const s=await tx.get(ref);if(s.data()?.token===token)tx.update(ref,{until:0,token:FieldValue.delete()});}).catch(()=>{});
}
function digestOf(batch){return crypto.createHash('sha256').update(JSON.stringify(batch.items.map(x=>[x.doc.id,x.role,x.text]))).digest('hex');}
module.exports={validCursor,sameCursor,sameVersion,legacyMillisBoundary,readPage,selectBatch,claimLease,releaseLease,digestOf};
