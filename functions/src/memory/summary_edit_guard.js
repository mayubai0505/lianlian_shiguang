'use strict';
// Non-destructive, room-scoped invalidation. A summary only becomes stale if
// an edit occurred AFTER its generation and within its covered history.
const ms=t=>typeof t?.toMillis==='function'?t.toMillis():0;
function coverage(data){return ms(data?.sourceCursor?.at)||ms(data?.sourceThrough?.at)||Number(data?.sourceThroughMillis||0)||ms(data?.createdAt)||ms(data?.updatedAt);}
function generationTime(data){return [data?.generatedAt,data?.updatedAt,data?.lastEditedAt,data?.createdAt].filter(t=>ms(t)>0).sort((a,b)=>ms(b)-ms(a))[0];}
function generation(data){return ms(generationTime(data));}
async function readEdits(messages,records,reader=q=>q.get()){
 const valid=records.filter(d=>d&&coverage(d)&&generation(d));
 if(!valid.length)return {edits:[],overflow:false};
 const earliest=valid.reduce((a,d)=>generation(d)<generation(a)?d:a);
 const at=generationTime(earliest);
 const snap=await reader(messages.where('editedAt','>',at).orderBy('editedAt','desc').limit(65));
 return {edits:snap.docs.slice(0,64).map(d=>{
   const m=d.data()||{},edited=ms(m.editedAt),status=ms(m.statusEditedAt);
   return {id:d.id,at:edited===status?ms(m.narrativeEditedAt):edited,source:ms(m.timestamp)};
 }).filter(e=>e.at>0),overflow:snap.docs.length>64,oldestScanned:ms(snap.docs[63]?.data()?.editedAt)};
}
function stale(data,scan){const end=coverage(data),made=generation(data);if(!end||!made)return false;
 if(scan.overflow&&made<=(scan.oldestScanned||Infinity))return true;
 return scan.edits.some(e=>e.at>made&&(!e.source||e.source<=end));}
function signature(scan){return JSON.stringify(scan);}
module.exports={readEdits,stale,signature};
