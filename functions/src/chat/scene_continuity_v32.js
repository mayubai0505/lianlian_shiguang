'use strict';
// Only author-declared rows, never infer a field from ordinary narrative.
const ROW=/^([ \t]*([^：:｜|\r\n]{1,48}?)[ \t]*[：:｜|][ \t]*)(.*)$/u;
const key=s=>String(s||'').normalize('NFKC').replace(/[\uFE0E\uFE0F\u200B-\u200D\s]/gu,'').replace(/^[-*•]/u,'');
const plain=s=>key(s).replace(/[\p{Extended_Pictographic}\p{Emoji_Presentation}]/gu,'');
const heading=/^【[^】]{0,48}狀態欄】$/u;
const appearance=/^(?:角色)?(?:衣著|衣着|服裝|服装|穿著|穿着|穿搭|衣服|髮型|发型|髮色|发色|飾品|饰品|配戴)$/u;
const uncertain=/(?:未知|未確認|待確認|本輪狀態未能確認|未設定|無資料|系統提示詞|內部提示詞|隱藏篇章|請系統|請填寫|\{)/u;
const changed=/(?:換上|換成|換了|換裝|換衣|更衣|改穿|穿上|脫下|脱下|脫掉|脱掉|套上|披上|解開|解下|褪去|褪下|扯下|拉下|拉開|除去|卸下|染髮|染发|剪髮|剪发|理髮|理发|綁髮|紮髮|摘下|戴上|取下|卸妝|化妝|衣.{0,6}(?:弄濕|濕透|撕破|破裂)|(?:換|穿|脫|脱|解|拉|褪|披|套).{0,8}(?:衣|裙|褲|裤|衫|外套|制服|睡袍|禮服|礼服))/u;
const CONTINUITY_DIRECTIVE='【場景事實延續 V3.2】上一輪有效場景與本輪玩家行動是連續劇情，不是重新開場。寫正文前確認角色衣著、物品持有／移除、位置及已完成事件；未發生換裝、移動、重新取得等事件，不得在正文或狀態欄自行改變。若某欄暫沿用舊值，本輪重新確認；動態心聲須有新內容。人物各自的狀態不得互換。正文敘述或角色報出目前時間時，使用本輪後端故事時間；未來預約、回憶、倒數、故意說謊不是目前時間。不要用狀態欄或對白自行跳時。';
function splitLeadingStatus(text,guard){
 const src=String(text||'');if(!guard?.fields?.length)return null;
 const labels=new Set(guard.fields.map(f=>key(f.label)));
 const lines=src.split(/\r?\n/u);let i=0;while(i<lines.length&&!lines[i].trim())i++;
 const start=i;const hasHeading=heading.test(lines[i]?.trim()||'');if(hasHeading)i++;
 const rows=[];
 for(;i<lines.length;i++){
  const m=lines[i].match(ROW);
  if(!m||!labels.has(key(m[2]))||!m[3].trim())break;
  if(rows.some(r=>r===key(m[2])))return null;rows.push(key(m[2]));
 }
 // Do not move a legacy time/location header or a one-line speaker/dialogue.
 if(rows.length<(hasHeading?1:2)||(!hasHeading&&rows.every(k=>/^(?:日期|時間|时间|地點|地点|位置|時刻|时刻)$/u.test(plain(k)))))return null;
 if(i>=lines.length||lines[i].trim())return null;
 const end=i;while(i<lines.length&&!lines[i].trim())i++;
 if(i===lines.length)return null;
 const rest=lines.slice(i);
 // A real narrative follows; refuse unknown labelled lines, mixed leading/trailing
 // layouts, or a conditional section that is not safely separable.
 if(!/^(?:[（(「『“]|[^：:｜|\r\n]{5,}[。！？.!?])/u.test(rest[0].trim())||guard.visibilityPolicy?.sections?.length)return null;
 if(rest.some(l=>{const m=l.match(ROW);return m&&labels.has(key(m[2]));}))return null;
 return {body:rest.join('\n'),status:lines.slice(start,end).join('\n')};
}
function normalizeLeadingStatus(text,guard){const s=splitLeadingStatus(text,guard);return s?s.body+'\n\n'+s.status:String(text||'');}
function extractDeclaredStatus(text,guard){
 const src=String(text||'');const s=splitLeadingStatus(src,guard);if(s)return guard.clean(s.status);
 if(!guard?.fields?.length)return '';
 const body=guard.bodyOnly(src);if(!body.trim()||!src.startsWith(body)||body.length>=src.length)return '';
 const status=src.slice(body.length).trim(),labels=new Set(guard.fields.map(f=>key(f.label)));
 if(!status.split(/\r?\n/u).some(l=>{const m=l.match(ROW);return m&&labels.has(key(m[2]));}))return '';
 return guard.clean(status);
}
function keepConfirmedAppearance(plan,status,prior,{evidence='',protect,safe}={}){
 const src=String(status||'');if(!plan||!prior?.status||changed.test(String(evidence||'')))return src;
 const fixed=new Set([...plan.fixed.keys()].filter(k=>appearance.test(plain(k))&&!plan.policy?.conditionKeys?.has(require('./creator_status_visibility').key(plan.fixed.get(k)?.label))&&!protect?.(k)&&!prior.pending?.includes(k)));
 const old=new Map();for(const line of prior.status.split(/\r?\n/u)){const m=line.match(ROW);if(!m)continue;const k=key(m[2]);if(!fixed.has(k)||!m[3].trim()||uncertain.test(m[3])||!(!safe||safe(line,k)))continue;old.set(k,old.has(k)?null:m[3]);}
 const lines=src.split(/\r?\n/u),counts=new Map();for(const l of lines){const m=l.match(ROW);if(m){const k=key(m[2]);counts.set(k,(counts.get(k)||0)+1);}}
 return lines.map((line,i)=>{const m=line.match(ROW);if(!m)return line;const k=key(m[2]);const v=old.get(k);if(!v||counts.get(k)!==1||!m[3].trim()||uncertain.test(m[3])||m[3]===v)return line;
  // No automatic rewrite of multiline or explicitly owner-qualified fields.
  const following=lines[i+1];if(following?.trim()&&!ROW.test(following)&&!heading.test(following.trim()))return line;
  return m[1]+v;
 }).join('\n');
}
const num=s=>{if(/^\d+$/u.test(s))return +s;const a='零一二三四五六七八九';s=s.replace(/[兩两]/gu,'二').replace(/〇/gu,'零');if(s.includes('十')){const [l,r,...rest]=s.split('十');if(rest.length||l.length>1||r.length>1)return NaN;return (l?a.indexOf(l):1)*10+(r?a.indexOf(r):0);}return s.length===1?a.indexOf(s):NaN;};
const cn=n=>n<10?'零一二三四五六七八九'[n]:(n>=20?'零一二三四五六七八九'[Math.floor(n/10)]:'')+'十'+(n%10?'零一二三四五六七八九'[n%10]:'');
const pad=n=>String(n).padStart(2,'0');
const part=h=>h<5?'凌晨':h<7?'清晨':h<12?'早上':h<13?'中午':h<17?'下午':h<19?'傍晚':'晚上';
const report=/^([ \t]*(?:現在(?:的時間)?(?:是|為)?|此刻(?:是|為)?|目前(?:時間)?(?:是|為)?)?[ \t]*)(凌晨|清晨|早晨|早上|上午|中午|下午|傍晚|晚上|深夜|半夜)?[ \t]*(\d{1,2}|[零〇一二兩两三四五六七八九十]{1,3})(?:([:：])([0-5]\d)|[點点時时](半|[零〇一二兩两三四五六七八九十\d]{1,3})(分)?)(?=[。！？.!?]|$)/u;
// Only direct clock reports at the beginning of a quoted utterance. Bare time
// must be corroborated by immediate relative scheduling in that same utterance.
// No date changes, no arbitrary narrative replacement, no appointment rewriting.
function alignCurrentClockReports(text,clock,onChange){
 const src=String(text||'');if(/(?:故意|謊稱|谎称|說謊|说谎|欺騙|欺骗|騙他|騙她|騙你|回憶|回忆|引用|轉述)/u.test(src))return src;if(!clock||!Number.isInteger(clock.hour)||clock.hour<0||clock.hour>23||!Number.isInteger(clock.minute)||clock.minute<0||clock.minute>59)return src;
 return src.replace(/「([^」\r\n]{1,500})」|『([^』\r\n]{1,500})』/gu,(all,a,b)=>{
  const q=a??b;const m=q.match(report);if(!m)return all;
  const rest=q.slice(m[0].length);const explicit=/現在|此刻|目前/u.test(m[1]);
  if(!explicit&&!/^[。！？.!?][^。！？.!?]{0,48}(?:[一二兩三四五六七八九十\d]+分鐘後(?:到|來|抵達|出發|送到|就到))/u.test(rest))return all;
  if(/(?:假裝|騙|说谎|說謊|如果|假如|預計|約定|大概|左右|可能)/u.test(q))return all;
  const hour=num(m[3]),minute=m[5]!==undefined?+m[5]:m[6]==='半'?30:num(m[6]);if(!Number.isInteger(hour)||hour<0||hour>23||!Number.isInteger(minute)||minute<0||minute>59)return all;
  let h=hour;if(m[2]&&/下午|傍晚|晚上|深夜|中午/u.test(m[2])&&h<12)h+=12;else if(m[2]&&/凌晨|清晨|早晨|早上|上午|半夜/u.test(m[2])&&h===12)h=0;
  if(minute===clock.minute&&(h===clock.hour||!m[2]&&hour<=12&&hour%12===clock.hour%12))return all;
  const numeric=Boolean(m[4]);let token;
  if(numeric)token=(m[2]?part(clock.hour):'')+pad(clock.hour)+m[4]+pad(clock.minute);
  else token=(m[2]||clock.hour>=12?part(clock.hour):'')+cn(clock.hour%12||12)+'點'+(clock.minute===30&&m[6]==='半'?'半':cn(clock.minute)+'分');
  if(onChange)onChange(m[0].slice(m[1].length),token);
  return all[0]+m[1]+token+rest+all.at(-1);
 });
}
module.exports={hasAppearanceChange:evidence=>changed.test(String(evidence||'')),CONTINUITY_DIRECTIVE,splitLeadingStatus,normalizeLeadingStatus,extractDeclaredStatus,keepConfirmedAppearance,alignCurrentClockReports};
