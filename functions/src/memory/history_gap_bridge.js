'use strict';
const MAX_SCAN=72, MAX_CHARS=12000, MAX_MESSAGE=900, RECENT_OVERLAP=4;
const ms=t=>typeof t?.toMillis==='function'?t.toMillis():0;
function boundedText(text,max=MAX_MESSAGE){
 const s=String(text||'').trim();if(s.length<=max)return s;
 const head=s.slice(0,Math.floor(max*0.55)),tail=s.slice(-(max-head.length-7));
 return head+' […] '+tail;
}
function buildGap(docs,{render,excludeId='',maxChars=MAX_CHARS}={}){
 const eligible=docs.filter(d=>d.id!==excludeId && ['user','ai'].includes(d.data()?.sender) && d.data()?.type!=='callEnded');
 const older=eligible.slice(RECENT_OVERLAP);
 // Share the budget across the uncovered window rather than silently dropping
 // its oldest half when replies are long. Short player facts keep their full
 // text; longer entries receive the remaining budget. No invented summaries.
 const candidates=older.map(doc=>({doc,raw:String(render(doc)||'').trim()})).filter(r=>r.raw);
 const rows=[];let remaining=Math.max(0,maxChars-candidates.length);
 const lengths=candidates.map(r=>Math.min(MAX_MESSAGE,r.raw.length));
 const sorted=[...lengths].sort((a,b)=>a-b);
 let cap=MAX_MESSAGE;
 for(let i=0;i<sorted.length;i++){
  const share=Math.floor(remaining/(sorted.length-i));
  if(sorted[i]>share){cap=Math.max(0,share);break;}
  remaining-=sorted[i];
 }
 let used=0;
 for(const item of candidates){
  const text=cap>=16?boundedText(item.raw,cap):'';
  if(!text || used+text.length+1>maxChars)continue;
  rows.push({doc:item.doc,text});used+=text.length+1;
 }
 rows.reverse();
 // Preserve user before paired AI when timestamps are equal.
 for(let i=1;i<rows.length;i++)if(rows[i].doc.data()?.sender==='user'){
  const j=rows.findIndex((r,k)=>k<i&&r.doc.id==='ai_'+rows[i].doc.id);
  if(j>=0){const [r]=rows.splice(i,1);rows.splice(j,0,r);}
 }
 return {text:rows.map(r=>r.text).join('\n'),count:rows.length,scanned:docs.length,limited:docs.length>=MAX_SCAN||rows.length<candidates.length||candidates.some(r=>r.raw.length>cap)};
}
async function readHistoryGap(messages,{cursor,render,excludeId='',logger=console}={}){
 try{
  let q=messages.orderBy('timestamp','desc');
  if(ms(cursor?.at)>0)q=q.where('timestamp','>',cursor.at);
  const snap=await q.limit(MAX_SCAN).get();
  return buildGap(snap.docs,{render,excludeId});
 }catch(error){logger.warn('STORY_HISTORY_GAP_READ_FAILED',{code:error?.code||error?.name});return {text:'',count:0,scanned:0,limited:true};}
}
module.exports={readHistoryGap,buildGap,boundedText};
