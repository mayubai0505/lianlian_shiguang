'use strict';
// A visible edit can change only unambiguous, already-present creator rows.
// Never import extra player-selected/query rows, hidden state or instructions.
const row=/^(\s*([^:：\n]{1,80})[:：][ \t]*)(.*)$/u;
const key=s=>String(s||'').normalize('NFKC').replace(/[\s\uFE0E\uFE0F]/gu,'');
const clock=/日期|时间|時間|時辰|时辰|時刻|時鐘|紀元|倒[數数]|距離|^距|剩[餘余下]|天數|日數|年齡|年龄|(?:^|\s)(?:date|time|clock|countdown)(?:$|\s)/iu;
function rows(s){const lines=String(s||'').split(/\r?\n/u),map=new Map();lines.forEach((line,i)=>{const m=line.match(row);if(!m)return;const k=key(m[2]);map.set(k,map.has(k)?null:{i,prefix:m[1],label:m[2],value:m[3].trim()});});return {lines,map};}
function syncVisibleEdit(saved,before,after,{recover=false}={}){
 const dst=rows(saved),old=rows(before),next=rows(after);let changed=0;
 for(const [k,r] of dst.map){const a=old.map.get(k),b=next.map.get(k);
  if(!r||!b||!b.value||b.value.length>500||clock.test(r.label)||/^(?:[\p{Extended_Pictographic}\uFE0F\s]*)$/u.test(r.label))continue;
  if(/(?:系統提示詞|内部提示词|內部提示詞|隱藏篇章|請系統|\breasoning_content\b)/iu.test(b.value))continue;
  if(!recover&&(!a||a.value!==r.value||a.value===b.value))continue;
  if(b.value===r.value)continue;
  dst.lines[r.i]=r.prefix+b.value;changed++;
 }
 return {status:dst.lines.join('\n'),changed};
}
function visiblePlayerRows(visible,creator,labels){
 const parsed=rows(visible).map, creatorRows=rows(creator).map;
 return labels.map(label=>{
  const k=key(label), r=parsed.get(k);
  if(creatorRows.has(k)||!r||!r.value||r.value.length>100||/[{}]|系統提示詞|隱藏篇章|請系統/u.test(r.value)||label==='好感度'&&/\d/u.test(r.value))return '';
  return `${label}：${r.value}`;
 }).filter(Boolean).join('\n');
}
module.exports={syncVisibleEdit,visiblePlayerRows};
