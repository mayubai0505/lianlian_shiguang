'use strict';
// Display-only, bounded section visibility. Never execute creator code or infer
// a secret, scene event, or a missing value. Unknown predicates stay hidden.
const norm=s=>String(s??'').normalize('NFKC').trim();
const key=s=>norm(s).replace(/^[\s*#•▸►▶‣・-]+/u,'').replace(/[\p{Extended_Pictographic}\p{Emoji_Presentation}\uFE0E\uFE0F\u200D\s]/gu,'').toLowerCase();
const row=s=>{const m=String(s).trim().match(/^([^：:｜|\n]{1,48})[：:｜|]\s*(.*)$/u);return m?{key:key(m[1]),label:m[1],value:m[2]}:null;};
const heading=s=>{const t=norm(s);const m=t.match(/^[-─━—=]{2,}\s*(.{1,90}?)\s*[-─━—=]{2,}$/u)||t.match(/^【([^】]{1,90})】$/u)||t.match(/^#{1,6}\s+(.{1,90})$/u);return m?key(m[1]):'';};
const meta=s=>/^(?:[\s※＊*#【（(]*)(?:規則|強制|備註|注意|說明|範例|示例|顯示位置|輸出位置|格式|若|如果|僅當|僅在|只有)/u.test(String(s));
const gated=s=>/(?:僅當|仅当|僅在|仅在|只有|唯有|當|当|若|如果|only\s+(?:when|if))[^\n]{1,500}/iu.test(s)&&/(?:區塊|区块|整段|整組|整组|section|block)/iu.test(s)&&/(?:顯示|显示|呈現|呈现|追加|輸出|输出|隱藏|隐藏|show|display|hide|omit)/iu.test(s);
function compile(template){
 const src=String(template||'');if(src.length>16000)return {sections:[],optional:new Set(),directives:new Set(),all:new Set()};
 const lines=src.split(/\r?\n/u), sections=[],directives=new Set(),all=new Set();
 const declarations=lines.map((l,i)=>({i,r:row(l)})).filter(x=>x.r&&x.r.key&&!meta(lines[x.i])&&!gated(lines[x.i]));
 for(const {r} of declarations)all.add(r.key);
 for(let i=0;i<lines.length;i++){
  const line=lines[i];if(!gated(line))continue;
  // Explicitly scoped to a following named section, not a global hide rule.
  const start=lines.findIndex((l,j)=>j>i&&j<=i+5&&Boolean(heading(l)));
  if(start<0||lines.slice(i+1,start).some(l=>row(l)&&!meta(l)))continue;
  const stop=lines.findIndex((l,j)=>j>start&&Boolean(heading(l)));
  const end=stop<0?lines.length:stop;
  const fields=declarations.filter(x=>x.i>start&&x.i<end).map(x=>x.r.key);
  if(!fields.length||new Set(fields).size!==fields.length||fields.some(k=>declarations.filter(x=>x.r.key===k).length!==1))continue;
  const h=heading(lines[start]);if(!h||sections.some(s=>s.heading===h))continue;
  // Prefer an explicitly quoted predicate. Otherwise accept only the bounded
  // clause before the display verb. No guessing when grammar is ambiguous.
  const quoted=line.match(/(?:僅當|仅当|僅在|仅在|只有|唯有)\s*[「『“]([^」』”]+)[」』”]/u);
  const plain=line.match(/(?:僅當|仅当|僅在|仅在|只有|唯有|當|当|若|如果)\s*(.{1,220}?)(?:時|时)[，,\s]*(?:才|方)?(?:會|会|可|能)?(?:在下方)?(?:自動|自动)?(?:顯示|显示|追加|輸出|输出)/u);
  const threshold=line.match(/(?:僅當|仅当|僅在|仅在|只有|唯有|當|当|若|如果)\s*([^，,；;。]{1,100}?(?:>=|<=|≥|≤|超過|超过|高於|高于|低於|低于|達到|达到|至少|至多|大於|小於)\s*-?\d+(?:\.\d+)?\s*%?)(?:時|时)?[，,\s]*(?:才|方)?(?:會|会|可|能)?(?:顯示|显示|追加|輸出|输出)/u);
  const english=line.match(/(?:only when|only if)\s+(.{1,220}?)[,;]\s*(?:show|display)/iu);
  const expression=norm(quoted?.[1]||plain?.[1]||threshold?.[1]||english?.[1]||'').replace(/≥/gu,'>=').replace(/≤/gu,'<=');
  const firstField=declarations.find(x=>x.i>start&&x.i<end).i;
  const subheads=new Set(lines.slice(start+1,firstField).filter(l=>l.trim()&&!meta(l)&&!row(l)&&l.trim().length<=60).map(key));
  sections.push({heading:h,subheads,fields:new Set(fields),expression,directiveIndex:i,startIndex:start,endIndex:end});
  const d=row(line);if(d)directives.add(d.key);
  i=start;
 }
 const conditionKeys=new Set([...all].filter(k=>sections.some(s=>key(s.expression).includes(k))));
 return {sections,optional:new Set(sections.flatMap(s=>[...s.fields])),directives,all,conditionKeys};
}
// Exact authored numeric or equality condition. Unknown/duplicate values never
// grant display. No prior-turn copy, no keywords in prose as evidence.
function valuesOf(lines,policy){
 const values=new Map();
 for(let i=0;i<lines.length;i++){
  const r=row(lines[i]);if(!r||!policy.all.has(r.key))continue;
  let v=r.value;if(!v){let j=i+1;while(j<lines.length&&!lines[j].trim())j++;if(j<lines.length&&!row(lines[j])&&!heading(lines[j]))v=lines[j].trim();}
  values.set(r.key,values.has(r.key)?null:norm(v));
 }return values;
}
function numeric(v){const m=norm(v).match(/^(?:\[[■□█░▓▒\s]+\]\s*)?(-?\d{1,15}(?:\.\d{1,8})?)\s*(%?)\s*(?:\[[■□█░▓▒\s]+\])?$/u);return m?{n:Number(m[1]),unit:m[2]}:null;}
function predicate(expression,values){
 // Support unambiguous OR of ANDs only. Unsupported language remains unknown.
 if(!expression||/[()（）]/u.test(expression))return false;
 const ors=expression.split(/\s*(?:，?\s*或(?:者)?\s*|\bor\b)\s*/iu);
 const ands=ors.map(s=>s.split(/\s*(?:且|並且|并且|\band\b)\s*/iu));
 if(ors.length>8||ands.some(a=>a.length>8))return false;
 const evalOne=raw=>{
  const s=norm(raw).replace(/^[，,\s]+|[，,\s]+$/gu,'');
  const m=s.match(/^(.{1,48}?)\s*(不低於|不低于|不超過|不超过|低於|低于|小於|小于|高於|高于|大於|大于|超過|超过|達到|达到|達|达|至少|至多|等於|等于|>=|<=|>|<|=|below|above|at least|at most|equals)\s*(-?\d{1,15}(?:\.\d{1,8})?)\s*(%?)\s*(以上|以下)?$/iu);
  if(m){const actual=numeric(values.get(key(m[1])));if(!actual||actual.unit!==m[4])return null;const b=Number(m[3]);let op=m[2].toLowerCase();if(m[5]){if(!/^(?:達到|达到|達|达|=|等於|等于)$/u.test(op))return null;op=m[5]==='以上'?'>=':'<=';}if(/^(?:不低於|不低于|達到|达到|達|达|至少|at least|>=)$/u.test(op))return actual.n>=b;if(/^(?:不超過|不超过|至多|at most|<=)$/u.test(op))return actual.n<=b;if(/^(?:低於|低于|小於|小于|below|<)$/u.test(op))return actual.n<b;if(/^(?:高於|高于|大於|大于|超過|超过|above|>)$/u.test(op))return actual.n>b;return actual.n===b;}
  const eq=s.match(/^(.{1,48}?)\s*(?:為|为|等於|等于|is|equals)\s*[「『“"]?([^「」『』“”"\n]{1,60})[」』”"]?$/iu);
  if(eq){const v=values.get(key(eq[1]));return typeof v==='string'&&v.length>0?norm(v)===norm(eq[2]):null;}return null;
 };
 const evaluated=ands.map(a=>a.map(evalOne));
 // Do not silently drop an unparsed condition, even when another clause is true.
 if(evaluated.some(a=>a.some(v=>v===null)))return false;
 return evaluated.some(a=>a.every(Boolean));
}
function filter(policy,text,{recovered=false}={}){
 const original=String(text??'');if(!policy?.sections?.length||!original.trim())return {status:original,removed:0};
 const lines=original.split(/\r?\n/u),values=valuesOf(lines,policy);
 const denied=policy.sections.filter(s=>recovered||!predicate(s.expression,values));if(!denied.length)return {status:original,removed:0};
 const out=[];let active=null,removed=0;
 for(const line of lines){const h=heading(line),r=row(line);
  const start=denied.find(s=>(h&&h===s.heading)||s.subheads.has(key(line))||(r&&s.fields.has(r.key)));
  if(start){active=start;removed++;continue;}
  if(active){if(h||(r&&policy.all.has(r.key)&&!active.fields.has(r.key)))active=null;else {removed++;continue;}}
  out.push(line);
 }
 return {status:removed?out.join('\n').trim():original,removed};
}
function earlierBoundary(policy,lines,start){
 if(!policy?.sections?.length)return start;
 for(let i=0;i<lines.length;i++){
  const h=heading(lines[i]),section=policy.sections.find(s=>s.heading===h);if(!section)continue;
  if(start>=0&&i>=start)return start;
  const hasField=lines.slice(i+1,i+30).some(l=>section.fields.has(row(l)?.key));
  if(hasField)return i;
 }
 return start;
}
module.exports={compile,filter,earlierBoundary,key};
