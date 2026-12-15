'use strict';
// Layout only: never generate, reorder, translate or invent a thought/name.
const DIRECTIVE = '【多人心聲排版】只對創作者已要求顯示的多人心聲適用。創作者明訂的分行、同一行、表格、分隔符號、縮排及特殊排版優先；已分行的原樣保留。未指定排版時，同一心聲欄內每位人物各自一行，以該人物原有稱呼開頭，不額外新增空行、欄名或人物。單人心聲照原格式。不得因此新增缺席人物、玩家心聲或隱藏欄位；各人只寫本人當下可知的心聲。';
const HEADING = /^(\s*(?:(?:💭|🗯️?)\s*)?(?:人物心聲|角色心聲|多人心聲|多角色心聲|心聲|人物想法|角色想法|人物心声|角色心声|多人心声)\s*[:：])([ \t]*)(.*)$/u;
const FORMAT = /(?:分[行段欄]|換[行段]|换行|逐行|各自一[行段]|一人一[行段]|每[人位個个].{0,12}(?:[行段]|格式)|同一[行段]|同[行段]|單行|单行|不.{0,4}[換换分]行|空行|縮排|缩进|排版|版型|表格|分隔|格式|樣式|样式|範例|示例|例[如：:]|markdown|html|<br|\\n|```)/iu;
const GATE = /(?:隱藏|隐藏|秘密|查詢|查询|觸發|触发|僅在|仅在|只有|才顯示|才显示|不顯示|不显示|省略|條件|条件|hidden status|query display|status command)/iu;
const FIELD = /^\s*[^：:｜|\n]{1,45}[：:｜|]/u;
const quotePairs = new Map([['「','」'],['『','』'],['“','”'],['‘','’'],['（','）'],['(',')'],['【','】'],['[',']'],['《','》'],['〈','〉'],['"','"']]);
function namesFor(otherNames,playerName){
  const excluded=new Set(['玩家','玩家本人','user','player',String(playerName||'').trim()]);
  return [...new Set((Array.isArray(otherNames)?otherNames:[]).map(x=>String(x||'').trim()))].filter(x=>x&&x.length<=60&&!excluded.has(x)&&!excluded.has(x.toLowerCase())&&!/[\r\n：:｜|]/u.test(x)).sort((a,b)=>b.length-a.length);
}
const esc=x=>x.replace(/[.*+?^${}()|[\]\\]/g,'\\$&');
function labelRegex(names){return names.length?new RegExp('^('+names.map(esc).join('|')+')[ \\t]*[:：][ \\t]*','u'):null;}
// Only a bare, uniquely declared heading is eligible for automatic layout.
// Explicit examples/format instructions, custom decoration, or ambiguous
// conditional sections are left entirely to the author and the writer.
function defaultAllowed(template,heading,names){
  const t=String(template||'');
  if(FORMAT.test(t)||GATE.test(t)||/[│┃║═━─]/u.test(t))return false;
  const rows=t.split(/\r?\n/u), heads=rows.map((x,i)=>({m:x.match(HEADING),i})).filter(x=>x.m);
  if(heads.length!==1)return false;
  const {m,i}=heads[0];
  if(m[3].trim()||m[1].trim()!==heading.trim())return false;
  const next=rows.slice(i+1).find(x=>x.trim());
  if(next&&(!FIELD.test(next)||labelRegex(names)?.test(next.trimStart())||/^\s*(?:姓名|角色名|人物名|NPC名|名字|角色[甲乙AB１２12]|人物[甲乙AB１２12])\s*[:：｜|]/iu.test(next)))return false;
  return true;
}
// Restore a very narrow explicit authored layout: consecutive plain name
// rows under the same bare heading, same names/order and exact separators.
// Any additional ornament, blank row, condition or format instruction is
// left to the writer. Never copy template example values into the story.
function authoredSimpleLines(template,group,names){
  const t=String(template||'');if(FORMAT.test(t)||GATE.test(t)||/[│┃║═━─]/u.test(t))return false;
  const rows=t.split(/\r?\n/u),heads=rows.map((x,i)=>({m:x.match(HEADING),i})).filter(x=>x.m);
  if(heads.length!==1)return false;
  const {m,i}=heads[0],p=group.inline;
  if(m[3].trim()||m[1]!==group.h[1]||!p)return false;
  const re=labelRegex(names);let j=i+1;
  for(const part of p.parts){
    const row=rows[j++]||'',label=re.exec(row);
    if(!label||label[1]!==part.name||label[0]!==p.value.slice(part.start,part.body))return false;
  }
  // Do not infer a layout from a partial example or a different number of actors.
  const remaining=rows.slice(j).find(x=>x.trim());
  if(remaining&&re.test(remaining.trimStart()))return false;
  if(p.j!==group.i&&/^[ \t]/u.test(group.h[1]))return false;
  return true;
}
// Parse a single already-generated line. Require exact known labels, unique
// names, complete nonempty values, and a clear separator after the first value.
// A quoted "Name: ..." inside someone else's thought is not a new speaker.
function inlineParts(text,names){
  const label=labelRegex(names);if(!label)return null;
  const first=label.exec(text);if(!first)return null;
  const parts=[{name:first[1],start:0,body:first[0].length}];const stack=[];
  for(let i=first[0].length;i<text.length;i++){
    const c=text[i];
    if(stack.length&&c===stack[stack.length-1]){stack.pop();continue;}
    if(quotePairs.has(c)){stack.push(quotePairs.get(c));continue;}
    if(stack.length)continue;
    const match=label.exec(text.slice(i));if(!match)continue;
    const before=text.slice(parts.at(-1).body,i);
    // A punctuation boundary or at least two separating spaces is required.
    // A single ambiguous space in prose is deliberately not enough.
    if(!/(?:[。！？!?…；;」』”）)\]]\s*|[ \t]{2,})$/u.test(before))continue;
    if(!before.trim()||parts.some(p=>p.name===match[1]))return null;
    parts.push({name:match[1],start:i,body:i+match[0].length});i+=match[0].length-1;
  }
  if(stack.length||!text.slice(parts.at(-1).body).trim())return null;
  return parts;
}
function findGroups(status,{otherNames=[],playerName=''}={}){
  const lines=String(status||'').split(/\r?\n/u), names=namesFor(otherNames,playerName), label=labelRegex(names), groups=[];
  if(!label||names.length<2)return {lines,names,groups};
  for(let i=0;i<lines.length;i++){
    const h=HEADING.exec(lines[i]);if(!h)continue;
    const members=[];let inline=null;
    const collect=(value,j)=>{const parts=inlineParts(value,names);if(!parts)return false;members.push(...parts.map(p=>p.name));if(parts.length>1)inline={j,parts,value};return true;};
    let end=i+1;
    if(h[3].trim()&&!collect(h[3],i))continue;
    for(let j=i+1;j<lines.length;j++){
      if(!lines[j].trim()){ // permit blanks only between recognizable rows
        let k=j+1;while(k<lines.length&&!lines[k].trim())k++;
        if(k<lines.length&&label.test(lines[k].trimStart()))continue;break;
      }
      if(!collect(lines[j].trimStart(),j))break;
      end=j+1;
    }
    if(members.length>=2&&new Set(members).size===members.length)groups.push({i,end,h,members,inline});
  }
  return {lines,names,groups};
}
function formatThoughtParagraphs(status,options={}){
  const source=String(status||'');const {lines,names,groups}=findGroups(source,options);
  // Already separate rows, mixed layouts, and multiple sections stay intact.
  if(groups.length!==1)return source;
  const g=groups[0], p=g.inline;
  if(!p||g.members.length!==p.parts.length||!(defaultAllowed(options.template,g.h[1],names)||authoredSimpleLines(options.template,g,names)))return source;
  const nl=source.includes('\r\n')?'\r\n':'\n';
  const rows=p.parts.map((x,i)=>i+1<p.parts.length?p.value.slice(x.start,p.parts[i+1].start).trimEnd():p.value.slice(x.start));
  // Only whitespace at recognized label boundaries is replaced by a newline.
  if(p.j===g.i)lines.splice(p.j,1,g.h[1],...rows);
  else {const indent=lines[p.j].match(/^[ \t]*/u)[0];lines.splice(p.j,1,...rows.map(x=>indent+x));}
  return lines.join(nl);
}
// The existing world primary-thought parser understands a single speaker only.
// Skip that single-speaker repair ONLY when its first primary heading is a
// verified multi-person section. A separate 💭 single-person field stays intact.
function hasMultiPrimary(status,options={}){
  const {lines,groups}=findGroups(status,options);
  const isPrimary=l=>/^\s*(?:💭|(?:人物心聲|角色心聲|心聲|(?:當前|目前)?想法)(?=\s|[:：｜|]|$))/u.test(l);
  const primary=lines.findIndex(isPrimary);
  const authored=String(options.template||'').split(/\r?\n/u).find(isPrimary);
  const header=authored?.match(HEADING);
  if(!header||/(?:只|僅|仅|唯一).{0,12}(?:一[人位個个]|單人|单人|主要角色|主角)/u.test(String(options.template||'')))return false;
  return primary>=0&&groups.some(g=>g.i===primary&&g.h[1].trim()===header[1].trim());
}
module.exports={DIRECTIVE,formatThoughtParagraphs,hasMultiPrimary};
