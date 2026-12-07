'use strict';
// Regular-character reply only. Remove adjacent repeated, creator-declared
// scalar status footers, never individual repeated emoji rows or dialogue.
const ROW = /^\s*((?:\p{Extended_Pictographic}|\p{Emoji_Presentation})[^\r\n|｜:：]{0,47}?)\s*[|｜:：]\s*(.*?)\s*$/u;
const key = s => String(s||'').normalize('NFKC').replace(/[\uFE0E\uFE0F\u200B-\u200D\s]/gu,'');
const clockKey = s => /^(?:日期時間|日期时间|日期|時間|时间|故事時間|故事时间|當前時間|当前时间|目前時間|目前时间|date|datetime|time|storytime)$/iu.test(key(s).replace(/[\p{Extended_Pictographic}\p{Emoji_Presentation}]/gu,''));
const read = line => { const m=String(line).match(ROW); return m?{key:key(m[1]),value:m[2].trim()}:null; };
function timestamp(value){
  const m=String(value).match(/^(?:(\d{4})(?:年|[-/.])(\d{1,2})(?:月|[-/.])(\d{1,2})日?[\s・·，,T（()）-]*)?([01]?\d|2[0-3])[:：]([0-5]\d)$/u);
  if(!m)return null;
  return {year:m[1]?Number(m[1]):null,month:m[2]?Number(m[2]):null,day:m[3]?Number(m[3]):null,hour:Number(m[4]),minute:Number(m[5])};
}
function matchesClock(rows,clock){
  if(!clock)return false;
  const clocks=rows.filter(row=>clockKey(row.key)).map(row=>timestamp(row.value)).filter(Boolean);
  return clocks.length>0&&clocks.every(t=>t.hour===clock.hour&&t.minute===clock.minute&&(t.year===null||(t.year===clock.year&&t.month===clock.month&&t.day===clock.day)));
}
function dedupeRegularStatusFooter(text,{template='',guard,clock}={}){
  const source=String(text||'');
  if(!source||!template)return source;
  const declared=new Set((guard?.fields||[]).map(f=>key(f.label)));
  for(const line of String(template).split(/\r?\n/u)) {const row=read(line);if(row)declared.add(row.key);}
  const eol=source.includes('\r\n')?'\r\n':'\n';
  let lines=source.split(/\r?\n/u), changed=false;
  for(;;){
    const positions=lines.map((line,i)=>line.trim()?i:-1).filter(i=>i>=0);
    let found=false;
    // Whole suffix only. At least three unique declared emoji-labelled rows.
    // Require all non-clock values to be identical, not merely the same labels.
    for(let size=Math.min(100,Math.floor((positions.length-1)/2));size>=3;size--){
      const a=positions.slice(-2*size,-size),b=positions.slice(-size);
      const left=a.map(i=>read(lines[i])),right=b.map(i=>read(lines[i]));
      if(left.some(r=>!r||!r.value)||right.some(r=>!r||!r.value))continue;
      if(new Set(left.map(r=>r.key)).size!==size || left.some(r=>!declared.has(r.key)))continue;
      // Never consume the entire reply or a footer-only response as narrative.
      if(!lines.slice(0,a[0]).some(line=>line.trim()&&!read(line)))continue;
      if(!left.every((r,i)=>r.key===right[i].key && (r.value===right[i].value||(clockKey(r.key)&&timestamp(r.value)&&timestamp(right[i].value)))))continue;
      const keepFirst=matchesClock(left,clock)&&!matchesClock(right,clock);
      const prefix=lines.slice(0,a[0]);
      const keep=keepFirst?lines.slice(a[0],a[a.length-1]+1):lines.slice(b[0],b[b.length-1]+1);
      lines=[...prefix,...keep,...lines.slice(b[b.length-1]+1)];
      changed=found=true;break;
    }
    if(!found)break;
  }
  return changed?lines.join(eol):source;
}
module.exports={dedupeRegularStatusFooter};
