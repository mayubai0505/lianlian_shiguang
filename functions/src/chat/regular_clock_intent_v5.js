'use strict';
// REGULAR_CLOCK_INTENT_V5: semantic proposals are hints, never timestamps of record.
// Only ordinary-character clocks use this adapter. Existing calendar math remains authoritative.
const norm=s=>String(s??'').normalize('NFKC');
const unquote=s=>norm(s).replace(/「[^」]*」|『[^』]*』|“[^”]*”|"[^"\n]*"/gu,m=>' '.repeat(m.length));
const blocked=/(?:如果|假如|假設|假设|假使|倘若|回憶|回忆|回想|想起|夢見|梦见|夢裡|梦里|曾經|曾经|當年|当年|以前|昨天|昨日|昨晚|原定|預定|预定|打算|計畫|计划|預計|预计|希望|約好|约好|約定|约定|預約|预约|等到|等著|等着|還沒|还没|尚未|設定鬧鐘|设定闹钟|設置鬧鐘|设置闹钟|把鬧鐘|把闹钟|行程表|時刻表|时刻表|訂票|订票|明天要|明天會|明天会|才會|才会|(?:會不會|会不会)|[?？])/u;
const calendarCue=/(?:隔天|隔日|翌日|次日|第二天|明天|後天|后天|禮拜|礼拜|星期|[週周][一二三四五六日天]|\d{4}\s*[年/.-]|\d{1,2}\s*月\s*\d{1,2}\s*[日號号]|(?:[\d一二兩两三四五六七八九十百千半]+)\s*(?:個?月|年|天|日)\s*(?:後|后|過後|之后|之後)|(?:過了|过了|經過|经过)\s*(?:[\d一二兩两三四五六七八九十百千半]+)\s*(?:個?月|年|天|日))/u;
const timeToken=/(?<![\d零〇一二兩两三四五六七八九十])(?:(凌晨|清晨|早晨|早上|上午|中午|午後|午后|下午|傍晚|黃昏|黄昏|晚上|夜晚|深夜|半夜)\s*)?(\d{1,2}|[零〇一二兩两三四五六七八九十]{1,3})\s*(?::\s*(\d{2})|[點点時时]\s*(?:(半)|(\d{1,2}|[零〇一二兩两三四五六七八九十]{1,3})\s*分)?)\s*(?:整)?(?![\d:])/gu;
const completed=/(?:已經|已经|已是|已到|到了|來到|来到|現在|现在|此刻|此時|此时|當下|当下|終於|终于|看(?:了|過|过|一眼)?(?:一下)?(?:時間|时间|時鐘|时钟|手錶|手表)|一看|(?:做|忙|洗|收拾|折騰|折腾|處理|处理|結束|结束)完|折騰好|折腾好|(?:時間|时间|時鐘|时钟|鐘聲|钟声)(?:顯示|显示|指向|敲響|敲响))/u;
const afterPlan=/(?:見面|见面|再(?:去|來|来|找|出門|出门|見|见)|要|將|将|會|会|出發|出发|車票|车票|機票|机票|航班|班車|班车|的(?:票|班機|班机|火車|火车|會議|会议)|之前|以前|才(?:能|會|会))/u;
const n=s=>{s=String(s).replace(/[兩两]/g,'二').replace(/〇/g,'零');if(/^\d+$/.test(s))return Number(s);const d='零一二三四五六七八九';if(s.includes('十')){const [a,b,...rest]=s.split('十');if(rest.length||a.length>1||b.length>1)return NaN;return (a?d.indexOf(a):1)*10+(b?d.indexOf(b):0);}return s.length===1?d.indexOf(s):NaN;};
function segments(source,stageOnly=false){
 const s=unquote(source);if(!s||s.length>24000)return [];
 const out=[];const stage=/\(([^()\n]{1,2400})\)/gu;
 for(const m of s.matchAll(stage))out.push({text:m[1],stage:true});
 if(!stageOnly)for(const line of s.replace(stage,'\n').split(/[\n。；;！!]+/u))if(line.trim())out.push({text:line,stage:false});
 return out;
}
function parseToken(m){
 let hour=n(m[2]),minute=m[4]?30:m[3]!==undefined?Number(m[3]):m[5]!==undefined?n(m[5]):0;
 const period=m[1]||'';
 if(!Number.isInteger(hour)||!Number.isInteger(minute)||hour<0||hour>23||minute<0||minute>59)return null;
 if(/下午|午後|午后|傍晚|黃昏|黄昏|晚上|夜晚|深夜|中午/u.test(period)&&hour<12)hour+=12;
 if(/凌晨|清晨|早晨|早上|上午|半夜/u.test(period)){if(hour===12)hour=0;if(hour>=12)return null;}
 if(!period&&m[3]===undefined&&hour<=12)return null; // no invented AM/PM
 return {hour,minute,period};
}
const stamp=c=>Date.UTC(c.year,c.month-1,c.day,c.hour,c.minute);
function advanceTo(base,hm,lowerBound=false){
 if(!base||!base.dateKnown||!base.yearKnown||!Number.isFinite(stamp(base)))return null;
 const old=base.hour*60+base.minute,target=hm.hour*60+hm.minute;
 if(target<old){
  // A completed overnight scene, not an implicit rewind. Ambiguous backward times stay unresolved.
  if(base.hour>=17&&hm.hour<=6){const d=new Date(Date.UTC(base.year,base.month-1,base.day+1));return {...base,year:d.getUTCFullYear(),month:d.getUTCMonth()+1,day:d.getUTCDate(),hour:hm.hour,minute:hm.minute};}
  if(lowerBound)return null;
  return null;
 }
 return {...base,hour:hm.hour,minute:hm.minute};
}
function candidate(base,clause,{stage=false,semantic=false,lowerBoundAllowed=true}={}){
 const s=norm(clause).trim();if(!s||blocked.test(s)||calendarCue.test(s))return null;
 const matches=[...s.matchAll(timeToken)];if(matches.length!==1)return null;
 const m=matches[0],before=s.slice(0,m.index).trim(),after=s.slice(m.index+m[0].length).trim();
 if(afterPlan.test(after)||!/^(?:了|已過|已过|左右|之後|之后|後|后)?[。.!！\s]*$/u.test(after))return null;
 const bare=!before;
 // A proposal cannot turn an arbitrary object/date mention into a current clock.
 const clockContext=/(?:時間|时间|時鐘|时钟|手錶|手表|時刻|时刻|鐘聲|钟声)(?:顯示|显示|指向|敲響|敲响|已經|已经|是|為|为)?\s*[:：]?\s*$|(?:^|[，,\s])(?:現在|现在|此刻|此時|此时|當下|当下|已經|已经|已是|已到|到了|來到|来到|終於|终于)\s*$/u;
 if(!(stage&&bare)&&!(completed.test(before)&&clockContext.test(before)))return null;
 if(!stage&&!completed.test(before))return null;
 const lowerBound=/(?:過了|过了|已過|已过|超過|超过)\s*$/u.test(before)||/^(?:已過|已过|之後|之后|後|后)/u.test(after);
 if(lowerBound&&!lowerBoundAllowed)return null;
 const hm=parseToken(m);if(!hm)return null;
 const clock=advanceTo(base,hm,lowerBound);return clock?{clock,lowerBound}:null;
}
function observedClock(base,source,{narrator=false}={}){
 const clean=unquote(source);
 if(calendarCue.test(clean))return null; // never drop an unresolved calendar transition
 const found=[];
 for(const seg of segments(source,narrator)){
  if(blocked.test(seg.text))continue;
  for(const clause of seg.text.split(/[，,。；;\n]+/u)){
   const x=candidate(base,clause,{stage:seg.stage});if(x)found.push(x);
  }
 }
 // Ambiguous multiple time points are handled by the existing ordered scene parser.
 if(!found.length||found.some(x=>stamp(x.clock)!==stamp(found[0].clock)))return null;
 return found[found.length-1];
}
function resolvePlayerObservation(base,source){const r=observedClock(base,source);return r?{clock:r.clock,reason:'player_completed_clock_v5'}:null;}
function consumeProposal(content){
 if(typeof content!=='string')return {proposal:null,content};
 const bare=content.trim().replace(/^```(?:json)?\s*/iu,'').replace(/\s*```$/u,'');
 try{const obj=JSON.parse(bare);if(!obj||Array.isArray(obj)||typeof obj!=='object'||!Object.hasOwn(obj,'clockIntentV5'))return {proposal:null,content};
  const raw=obj.clockIntentV5;delete obj.clockIntentV5;
  const proposal=raw&&['player','narrator'].includes(raw.source)&&['completed_clock','completed_transition'].includes(raw.kind)&&typeof raw.evidence==='string'&&raw.evidence.length<=600?{source:raw.source,kind:raw.kind,evidence:raw.evidence}:null;
  return {proposal,content:JSON.stringify(obj)};
 }catch(_){return {proposal:null,content};}
}
function resolveProposal(base,source,proposal,{narrator=false,resolveExisting}={}){
 if(!proposal||proposal.source!==(narrator?'narrator':'player'))return null;
 const evidence=norm(proposal.evidence).trim();if(!evidence||evidence.length>600||blocked.test(evidence))return null;
 const matches=segments(source,narrator).filter(seg=>seg.text.includes(evidence)&&!blocked.test(seg.text));
 if(matches.length!==1)return null;
 const seg=matches[0];
 // Validate the entire containing clause, not a model-selected substring that could omit a future/past qualifier.
 const clauses=seg.text.split(/[，,。；;\n]+/u).map(s=>s.trim());
 if(proposal.kind==='completed_clock'){
  if(calendarCue.test(unquote(source)))return null;
  const relevant=clauses.filter(c=>c.includes(evidence)||evidence.includes(c)&&c.length>3);
  const valid=relevant.map(c=>candidate(base,c,{stage:seg.stage,semantic:true})).filter(Boolean);
  if(valid.length!==1)return null;return valid[0];
 }
 if(typeof resolveExisting!=='function')return null;
 // Never execute a normalized or invented time supplied by a model; only original text.
 // Use the complete containing stage/clause so elapsed/next-day rules retain their own guards.
 const raw=seg.stage?'（'+seg.text+'）':seg.text;
 const out=resolveExisting(raw);
 if(!out?.clock||!out.reason||['normal_turn','unknown'].includes(out.reason)||stamp(out.clock)<=stamp(base))return null;
 return {clock:out.clock,lowerBound:false};
}
function addDirective(messages){
 const directive='【時間意圖回傳（內部JSON欄位，禁止寫進正文或狀態欄）】先理解最新玩家敘事是否已完成場景時間推進，玩家自然描述的已發生時間與固定指令同樣有效，優先於後端暫定自然時間。若未指定，只有正文已完成且符合本輪自然步進的時間經過可提出更新；回憶、未來約定、假設、問題、台詞提及時間、NPC行程、狀態欄都不是時間推進依據。保持既有安全、人物與格式規則。原有JSON欄位照常輸出；在最後額外加入 clockIntentV5，值為 null 或 {"source":"player"或"narrator","kind":"completed_clock"或"completed_transition","evidence":"最新玩家原文或本輪正文中能證明已完成時間的完整原句或子句，逐字引用，不得補寫"}。優先選玩家證據；若不確定請用 null。不得自行指定未在原文出現的時間。storyTime、正文與創作者當前時間欄應一致。';
 const list=Array.isArray(messages)?messages:[];const i=list.findIndex(m=>m?.role==='system');
 return i<0?[{role:'system',content:directive},...list]:list.map((m,j)=>j===i?{...m,content:String(m.content??'')+'\n\n'+directive}:m);
}
const row=/^(\s*([^\r\n:：|｜]{1,60})\s*[:：|｜][ \t]*)(.*)$/u;
const key=s=>norm(s).replace(/[\uFE0E\uFE0F\u200B-\u200D*_`#>\s]/gu,'');
const currentLabel=k=>/^(?:📅|📆|🗓|(?:📅|📆|🗓|⏰|🕒)?(?:日期(?:時間|时间)?|日期及時間|日期與時間|故事(?:日期|時間)|劇情時間|當前時間|目前時間|現在時間|時間|时[间刻]|時刻|date|datetime|time))$/iu.test(k);
const excludeDefinition=/(?:生日|倒數|剩餘|距離|期限|預定|預計|約定|時差|NPC|其他角色|條件式|隱藏|幕後)/iu;
const pad=(n,w=2)=>String(n).padStart(w,'0');
function alignCalendarFooter(template,footer,clock){
 const result={status:String(footer??''),keys:[],changed:0};if(!clock||!Number.isFinite(stamp(clock)))return result;
 const defs=new Map(),counts=new Map();
 for(const line of String(template??'').split(/\r?\n/u)){const m=line.match(row);if(!m)continue;const k=key(m[2]);defs.set(k,defs.has(k)?null:m[3]);}
 const lines=result.status.split('\n');
 for(const line of lines){const m=line.match(row);if(m){const k=key(m[2]);counts.set(k,(counts.get(k)||0)+1);}}
 result.status=lines.map(line=>{const m=line.match(row);if(!m)return line;const k=key(m[2]),def=defs.get(k);if(!currentLabel(k)||def==null||excludeDefinition.test(def)||counts.get(k)!==1)return line;
  const v=m[3];if(/(?:預計|預定|約定|生日|倒數)/u.test(v))return line;
  // Keep punctuation, date convention and the location suffix exactly as authored.
  const a=v.match(/^(\d{4})([\/.-])(\d{1,2})\2(\d{1,2})([\s，,・·]+)([01]?\d|2[0-3])([:：])([0-5]\d)(?=$|[。．.\s]*[｜|]|[。．.]\s*$)/u);
  const b=v.match(/^(\d{4})年(\d{1,2})月(\d{1,2})日([\s，,・·]+)([01]?\d|2[0-3])([:：])([0-5]\d)(?=$|[。．.\s]*[｜|]|[。．.]\s*$)/u);
  if(!a&&!b)return line;const q=a||b;const replacement=a?`${pad(clock.year,4)}${a[2]}${pad(clock.month,a[3].length)}${a[2]}${pad(clock.day,a[4].length)}${a[5]}${pad(clock.hour,a[6].length)}${a[7]}${pad(clock.minute)}`:`${pad(clock.year,4)}年${pad(clock.month,b[2].length)}月${pad(clock.day,b[3].length)}日${b[4]}${pad(clock.hour,b[5].length)}${b[6]}${pad(clock.minute)}`;
  result.keys.push(k);const updated=m[1]+replacement+v.slice(q[0].length);if(updated!==line)result.changed++;return updated;
 }).join('\n');return result;
}
// REGULAR_ABSOLUTE_CLOCK_V5_1: only explicit, standalone Gregorian time declarations.
// The player's explicit correction may move forward OR backward; no guessed dates.
function resolveExplicitCalendarClock(source){
 const raw=String(source??'');if(!raw||raw.length>24000)return null;
 const clean=unquote(raw);
 const declaration=/^(?:(?:(?:當前|当前|目前|現在|现在|本輪|本轮)(?:的)?\s*)?(?:故事|劇情|剧情|場景|场景)?(?:日期時間|日期时间|時間|时间)|(?:現在|现在|此刻|此時|此时))\s*(?:設定為|设定为|設定成|设定成|改成|改為|改为|校正為|校正为|跳到|跳至|來到|来到|是|為|为)?\s*:?\s*(?:(\d{4})([\/.-])(\d{1,2})\2(\d{1,2})|(\d{4})\s*年\s*(\d{1,2})\s*月\s*(\d{1,2})\s*[日號号])(?:\s*[,、・·]\s*|\s+|T)([01]?\d|2[0-3])\s*:\s*([0-5]\d)\s*[。.!！]?$/u;
 const found=[];
 for(const line of clean.split(/\r?\n/u)){
  let value=line.trim();if(!value)continue;
  const stage=value.match(/^\(\s*([^()\n]+)\s*\)\s*[。.!！]?$/u);
  if(stage)value=stage[1].trim();
  if(blocked.test(value))continue;
  const m=value.match(declaration);if(!m)continue;
  const clock={year:Number(m[1]??m[5]),month:Number(m[3]??m[6]),day:Number(m[4]??m[7]),hour:Number(m[8]),minute:Number(m[9]),yearKnown:true,dateKnown:true};
  if(clock.year<100||clock.year>9999)continue;
  const d=new Date(Date.UTC(clock.year,clock.month-1,clock.day,clock.hour,clock.minute));
  if(d.getUTCFullYear()!==clock.year||d.getUTCMonth()+1!==clock.month||d.getUTCDate()!==clock.day||d.getUTCHours()!==clock.hour||d.getUTCMinutes()!==clock.minute)continue;
  found.push(clock);
 }
 if(!found.length||found.some(c=>stamp(c)!==stamp(found[0])))return null;
 return {clock:found[0],reason:'player_explicit_calendar_v5_1'};
}
// REGULAR_CLOCK_EXPLICIT_TIME_V5_2: an explicit player present-time assertion
// sets the clock on its existing date, even when the time moves backwards.
// This is NOT a general narrative or AI rewind permission.
function resolveExplicitCurrentClock(base,source){
 const clean=unquote(source);
 if(!base||!base.dateKnown||!base.yearKnown||!Number.isFinite(stamp(base))||!clean||clean.length>24000||calendarCue.test(clean))return null;
 const found=[];
 const current=String.raw`(?:現在|现在|目前|當前|当前|此刻|此時|此时|當下|当下|本輪|本轮)`;
 const label=String.raw`(?:(?:故事|劇情|剧情|場景|场景)?(?:時間|时间|時刻|时刻))`;
 const assignment=String.raw`\s*(?:已經|已经|已)?\s*(?:設定為|设定为|設定成|设定成|改成|改為|改为|校正為|校正为|是|為|为|來到|来到)?\s*:?\s*`;
 const direct=new RegExp('^(?:'+current+'(?:的)?\\s*)?'+label+assignment+'$|^'+current+assignment+'$','u');
 // A present-scene clause may include an action before an explicit "time is
 // already ..." statement. Never reinterpret an appointment/schedule/object.
 const contextual=new RegExp('^'+current+'[^\\d:()\\n]{1,60}'+label+'\\s*(?:已經|已经|已)\\s*(?:是|為|为)?\\s*:?\\s*$','u');
 const nonClock=/(?:約會|约会|見面|见面|會議|会议|上班|下班|放學|放学|上課|上课|下課|下课|發車|发车|出發|出发|起飛|起飞|集合|營業|营业|服藥|服药|休息|睡覺|睡觉|吃飯|吃饭|鬧鐘|闹钟|飛機|飞机|火車|火车|班機|班机|預約|预约|活動|活动|比賽|比赛|截止|期限|抵達|抵达)(?:的)?\s*(?:時間|时间|時刻|时刻)|(?:安排|改約|改约|預計|预计|預定|预定|假裝|假装|假定|應該|应该|或許|或许|可能|大概|是不是|是否|想要|想把|想改|打算|才會|才会|直到|還要|还要)/u;
 for(const seg of segments(source,false)){
  if(blocked.test(seg.text))continue;
  for(const c of seg.text.split(/[，,。；;\n]+/u)){
   const clause=c.trim();if(!clause||blocked.test(clause)||nonClock.test(clause))continue;
   const tokens=[...clause.matchAll(timeToken)];if(tokens.length!==1)continue;
   const token=tokens[0],before=clause.slice(0,token.index).trim(),after=clause.slice(token.index+token[0].length).trim();
   if(!/^(?:了)?[。.!！\s]*$/u.test(after))continue;
   if(!direct.test(before)&&!contextual.test(before))continue;
   const hm=parseToken(token);if(!hm)continue;
   found.push({...base,hour:hm.hour,minute:hm.minute});
  }
 }
 if(!found.length||found.some(c=>stamp(c)!==stamp(found[0])))return null;
 return {clock:found[0],reason:'player_explicit_current_clock_v5_2'};
}
module.exports={resolveExplicitCurrentClock,resolveExplicitCalendarClock,resolvePlayerObservation,observedClock,resolveProposal,consumeProposal,addDirective,alignCalendarFooter};
