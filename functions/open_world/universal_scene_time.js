'use strict';
// Conservative scene directives and clock display adapters. No invented calendars.
const pad=n=>String(n).padStart(2,'0');
const periodMap={morning:'早上',dawn:'清晨',noon:'中午',afternoon:'下午',evening:'傍晚',night:'晚上',midnight:'半夜',sunrise:'清晨',sunset:'傍晚'};
const zhPart='凌晨|清晨|早晨|早上|上午|一早|中午|午後|下午|傍晚|黃昏|晚上|夜晚|深夜|半夜';
const zhBranch='[子丑寅卯辰巳午未申酉戌亥]時(?:[一二三四五六七八]刻)?';
const unsafe=/[?？]|(?:嗎|是否|是不是|約好|約定|預計|打算|計畫|希望|回憶|回想|想起|假如|如果|假設|夢見|曾經|當年|等到|尚未|還沒|以前|之前|才會)|\b(?:if|would|could|plan(?:ned|ning)?|hope|remember|recall|promise|appointment|yesterday|not yet|will|might|should)\b/iu;
// Exact, bounded current-scene time: Chinese hour/minute numbers as well as digits.
// A bare period + hour is a scene anchor, not an appointment or a time range.
function exactSceneTime(input){
 const raw=String(input||'').normalize('NFKC').trim();
 if(!raw||raw.length>2500||/^[「『“"]/u.test(raw))return null;
 const wrapped=raw.match(/^\(\s*([^()\n]+)\s*\)(.*)$/su);
 let body=wrapped?wrapped[1].trim():raw;
 const sceneHead=body.match(/^([^，,]+)[，,]\s*(?:我(?:醒來|醒了|起床|睜開眼)|醒來|起床|天亮)(?:[^?？]*)$/u);
 if(sceneHead)body=sceneHead[1].trim();
 if(/[?？]|(?:嗎|吗|是否|是不是)/u.test(raw)||unsafe.test(body))return null;
 const n='[零〇一二兩两三四五六七八九十]{1,3}|\\d{1,2}';
 const re=new RegExp(`^(?:(?:故事時間|劇情時間|時間|场景时间|場景時間)\\s*(?:設定為|设定为|改成|改為|跳到|來到|是|為|:)?\\s*|(?:現在|现在|目前|此刻|此時|當下)\\s*(?:(?:的)?時間)?\\s*(?:是|為|已經|到了|到)?\\s*|(?:已經|已|到了|來到|睡到)\\s*)?(?:(隔天|隔日|第二天|翌日|次日)的?\\s*)?(${zhPart})?\\s*(${n})\\s*(?:[:：]\\s*([0-5]\\d)|[點点時时]\\s*(?:(半)|(${n})\\s*分?)?)\\s*(?:整|了)?$`,'u');
 const m=body.match(re);
 if(!m)return null;
 // Unqualified bare 7:00 is not a scene directive, unless parenthesized.
 if(!wrapped&&!m[1]&&!m[2]&&!/^(?:故事時間|劇情時間|時間|場景時間|現在|现在|目前|此刻|此時|當下|已經|已|到了|來到|睡到)/u.test(body))return null;
 const num=v=>{if(v==null)return 0;if(/^\d+$/u.test(v))return Number(v);const map='零一二三四五六七八九';v=v.replace(/[〇]/gu,'零').replace(/[兩两]/gu,'二');const i=v.indexOf('十');if(i<0)return v.length===1?map.indexOf(v):NaN;return (i===0?1:map.indexOf(v.slice(0,i)))*10+(i===v.length-1?0:map.indexOf(v.slice(i+1)));};
 let hour=num(m[3]),minute=m[5]?30:num(m[4]??m[6]);const period=m[2]||'';
 if(!Number.isInteger(hour)||!Number.isInteger(minute)||hour<0||hour>23||minute<0||minute>59)return null;
 if(/^(?:下午|午後|傍晚|黃昏|晚上|夜晚|深夜)$/u.test(period)&&hour<12)hour+=12;
 if(/^(?:凌晨|清晨|早晨|早上|上午|一早|半夜)$/u.test(period)&&hour===12)hour=0;
 if(/^(?:凌晨|清晨|早晨|早上|上午|一早|半夜)$/u.test(period)&&hour>=12)return null;
 if(period==='中午'&&hour<12)hour+=12;
 return {hour,minute,nextDay:Boolean(m[1])};
}
function sceneDirective(input){
 const raw=String(input||'').trim().normalize('NFKC').slice(0,2500);
 if(!raw||unsafe.test(raw.split(/[\n。！？!?；;]/u)[0])||/^[「『“"]/u.test(raw))return '';
 const clean=raw.replace(/「[^」]*」|『[^』]*』|“[^”]*”|"[^"\n]*"/gu,'\n');
 const candidates=[];
 for(const line of clean.split(/[\n。！!；;]+/u)){
  let text=line.trim();if(!text)continue;
  const wrap=text.match(/^\(\s*([^()\n]+)\)/u);
  if(wrap){if(/^\s*(?:[?？]|嗎|呢|是否)/u.test(text.slice(wrap[0].length)))continue;text=wrap[1].trim();}
  const stage=Boolean(wrap)||text.startsWith('(');
  text=text.replace(/^\(\s*/u,'').replace(/\s*\)$/u,'').trim();
  if(unsafe.test(text))continue;
  const head=text.split(/[,，]/u)[0].trim();
  let m=head.match(new RegExp(`^(?:(?:不知不覺|終於|已經|已|時間|時光)\\s*)*(?:到了|來到|進入|已是|是)\\s*(${zhPart}|${zhBranch})(?:了)?$`,'u'));
  if(m){candidates.push(`到了${m[1]}`);continue;}
  const completedTail=text.match(new RegExp(`(?:^|[,，])\\s*(?:不知不覺|終於|時間|時光)\\s*(?:已經|已)?(?:到了|來到|進入)\\s*(${zhPart}|${zhBranch})(?:了)?$`,'u'));
  if(completedTail){candidates.push(`到了${completedTail[1]}`);continue;}
  m=head.match(new RegExp(`^(${zhPart}|${zhBranch})(?:了)?$`,'u'));
  if(m&&(stage||head===text)){candidates.push(m[1]);continue;}
  m=head.match(new RegExp(`^(${zhPart})(?:(?:我|自己|我們)\\s*)?(?:醒來|醒了|起床|睜開眼(?:睛)?)(?:了)?$`,'u'));
  if(m){candidates.push(m[1]);continue;}
  m=head.match(/^(?:the\s+)?(?:next|following)\s+(day|morning|dawn|noon|afternoon|evening|night)(?:\s+at\s+(\d{1,2}:\d{2})(?:\s*(am|pm))?)?$/iu);
  if(m){let h=m[2];if(h&&m[3]){const [a,b]=h.split(':').map(Number);if(a<1||a>12||b>59)continue;h=`${(a%12)+(m[3].toLowerCase()==='pm'?12:0)}:${pad(b)}`;}candidates.push('隔日'+(periodMap[m[1].toLowerCase()]||'')+(h||''));continue;}
  m=head.match(/^(?:it\s+(?:is|was)\s+|at\s+|now\s+)?(morning|dawn|noon|afternoon|evening|night|midnight|sunrise|sunset)$/iu);
  if(m&&(stage||head===text||/^(?:it\s+|now\s+)/iu.test(head))){candidates.push(periodMap[m[1].toLowerCase()]);continue;}
  m=head.match(/^(?:time\s*(?:is|:|=|set to)|(?:story|current)\s+time\s*(?:is|:|=|set to)|(?:set|change)\s+(?:the\s+)?(?:story\s+)?time\s+to)\s*(\d{1,2}):(\d{2})(?:\s*(am|pm))?$/iu);
  if(m){let h=+m[1];if(m[3]){if(h<1||h>12)continue;h=h%12+(m[3].toLowerCase()==='pm'?12:0);}if(h<24&&+m[2]<60)candidates.push(`時間設定為${pad(h)}:${m[2]}`);continue;}
  m=head.match(/^(?:after\s+)?(\d{1,4}|one|two|three|four|five|six|seven|eight|nine|ten|eleven|twelve)\s+(minute|hour|day|week|month|year)s?\s*(?:later|afterwards)?$/iu);
  if(m&&(/\blater\b|\bafterwards\b|^after\s/iu.test(head))){const u={minute:'分鐘',hour:'小時',day:'天',week:'天',month:'月',year:'年'};const n=Number(m[1])||['','one','two','three','four','five','six','seven','eight','nine','ten','eleven','twelve'].indexOf(m[1].toLowerCase());if(n>0)candidates.push(`${n*(m[2].toLowerCase()==='week'?7:1)}${u[m[2].toLowerCase()]}後`);}
 }
 return candidates.length===1?candidates[0]:'';
}
// Only completed, leading narrative scene cuts; not an arbitrary model clock value.
function narratedSceneCut(value){
 const text=String(value||'').trim().slice(0,3000);
 if(!text||/^[「『“"]/u.test(text))return '';
 const opening=text.split(/[\n。！!；;]/u)[0];
 if(unsafe.test(opening))return '';
 const m=opening.match(/^(?:[（(]\s*)?(隔日|隔天|第二天|翌日|次日)(?:的)?\s*(凌晨|清晨|早晨|早上|上午|一早|中午|下午|傍晚|黃昏|晚上|夜晚|深夜|半夜)?\s*[，,：:]\s*(\S.{2,})/u);
 if(m)return m[1]+(m[2]||'');
 const en=opening.match(/^(?:the\s+)?(?:next|following)\s+(day|morning|dawn|noon|afternoon|evening|night)\s*,\s*(\S.{2,})/iu);
 if(en)return '隔日'+(periodMap[en[1].toLowerCase()]||'');
 // Only an explicit completed change, not a bare timestamp or time mention.
 const now=opening.match(new RegExp(`^(?:不知不覺|終於|時間|時光)\\s*(?:已經|已)?(?:到了|來到|進入)\\s*(${zhPart}|${zhBranch})[，,]\\s*(\\S.{2,})`,'u'));
 return now?'到了'+now[1]:'';
}
function nextDayMorningPolicy(world={}){
 const source=[world.timeSystem,world.timeFormat,world.calendarSystem,world.customOutputFormat].map(x=>String(x||'')).join('\n');
 // Keep a creator's explicit same-hour convention; otherwise default to morning.
 return !/(?:隔日|隔天|翌日|次日|第二天)[^\n]{0,35}(?:同一時刻|相同時間|原本時間|原時刻|維持[^\n]{0,8}時間|24\s*小時後)|\bnext day\b[^\n]{0,40}\b(?:same time|same hour)\b/iu.test(source);
}
const row=/^(\s*([^：:\n]{1,60})[：:][ \t]*)(.*)$/u;
const key=v=>String(v||'').normalize('NFKC').replace(/[\p{Extended_Pictographic}\uFE0E\uFE0F\u200D*_`#>\s]/gu,'').toLowerCase();
const eligible=k=>/^(?:(?:當前|目前|現在|故事|劇情|本輪|當下)?(?:時間|时间|時刻|时刻|日期時間|日期时间|時辰|时辰)|日期(?:及|與|[/／])時間|(?:current|story|scene|local)?(?:time|datetime)|dateandtime|星曆|星历|紀元|纪元|紀年|纪年|stardate|calendar)$/iu.test(k);
function collect(v){return String(v||'').split(/\r?\n/u).map((l,i)=>{const m=l.match(row);return m?{i,key:key(m[2]),prefix:m[1],body:m[3]}:null;}).filter(r=>r&&eligible(r.key));}
const numeric=/(?<![\d:：])([01]?\d|2[0-3])([:：])([0-5]\d)(?:\s*(AM|PM))?(?![\d:：])/giu;
const partZh=h=>h<5?'凌晨':h<7?'清晨':h<12?'早上':h<13?'中午':h<17?'下午':h<19?'傍晚':h<23?'晚上':'深夜';
const partEn=h=>h<5?'night':h<12?'morning':h<13?'noon':h<17?'afternoon':h<19?'evening':'night';
function clockValid(c){return c&&Number.isInteger(c.hour)&&c.hour>=0&&c.hour<24&&Number.isInteger(c.minute)&&c.minute>=0&&c.minute<60;}
function numericDisplay(body,clock,style=body,template=''){
 if(!clockValid(clock))return body;
 // Only a single unambiguous time token. No schedules, ranges, countdowns.
 if(/(?:預計|預定|約定|倒數|剩餘|距離|期限|截止|appointment|scheduled|remaining|deadline)/iu.test(body))return body;
 const matches=[...body.matchAll(numeric)];if(matches.length!==1)return body;
 const m=matches[0],h=clock.hour,minute=clock.minute;
 if(m[4]&&(+m[1]<1||+m[1]>12))return body;
 const priorToken=[...String(style||'').matchAll(numeric)][0];
 const zhPrefix=new RegExp(`(${zhPart})[ \\t]*$`,'u');
 const zh12=zhPrefix.test(body.slice(0,m.index))&&priorToken&&Number(priorToken[1])>=1&&Number(priorToken[1])<=12&&zhPrefix.test(String(style).slice(0,priorToken.index))&&!/24\s*(?:小時制|h)|二十四小時制/iu.test(template);
 const rendered=(m[4]||zh12?String(h%12||12).padStart(m[1].length,'0'):String(h).padStart(m[1].length,'0'))+m[2]+pad(minute)+(m[4]?m[0].match(/\s*(?:AM|PM)$/iu)[0].slice(0,-2)+(m[4]===m[4].toLowerCase()?(h<12?'am':'pm'):(h<12?'AM':'PM')):'');
 let before=body.slice(0,m.index);
 before=before.replace(new RegExp(`(${zhPart})([ \\t]*)$`,'u'),(_,p,s)=>partZh(h)+s).replace(/\b(morning|afternoon|evening|night|noon)(\s*)$/iu,(_,p,s)=>partEn(h)+s);
 return before+rendered+body.slice(m.index+m[0].length);
}
// Pure clock emoji labels must not disappear when generic keys strip emoji.
// Match only unique author-declared standalone clock slots, not arbitrary
// pictographs, timers, appointments, other characters' time or calendar rows.
const emojiClockRow=/^([ \t]*(?:[-*•][ \t]+)?(⏰|🕰|🕒|⌚|🕐|🕑|🕓|🕔|🕕|🕖|🕗|🕘|🕙|🕚|🕛)[\uFE0E\uFE0F]?(?:[ \t]*[：:][ \t]*|[ \t]+|(?=\d)))([^\r\n]*)$/u;
const nonCurrentClock=/(?:倒數|計時器|剩餘|距離|經過|時差|冷卻|期限|截止|預計|預定|約定|行程|鬧鐘設定|起床時間|睡覺時間|開始時間|結束時間|玩家|使用者|其他角色|其他人物|\b(?:NPC|user|player|timer|countdown|remaining|elapsed|deadline|appointment|schedule|alarm|duration)\b)/iu;
function emojiClockSlots(value){
 return String(value||'').split(/\r?\n/u).map((line,i)=>{
  const m=line.match(emojiClockRow);if(m)return {i,key:'@clock:'+m[2],prefix:m[1],body:m[3]};
  const bare=line.trim().match(/^(⏰|🕰|🕒|⌚|🕐|🕑|🕓|🕔|🕕|🕖|🕗|🕘|🕙|🕚|🕛)[\uFE0E\uFE0F]?$/u);
  return bare?{i,key:'@clock:'+bare[1],prefix:line,body:''}:null;
 }).filter(Boolean);
}
function alignEmojiClockRows(template,status,previous,clock,options={}){
 const original=String(status||''),lines=original.split('\n'),keys=[];let changed=0;
 if(!clockValid(clock))return {status:original,keys,changed};
 const auth=emojiClockSlots(template),rows=emojiClockSlots(original),prior=emojiClockSlots(previous);
 const exactNumeric=new RegExp(`^[ \\t]*(?:(?:${zhPart})[ \\t]*)?(?:[01]?\\d|2[0-3])[:：][0-5]\\d(?:[ \\t]*(?:AM|PM))?[ \\t]*$`,'iu');
 for(const r of rows){
  if(options.allowedKeys&&!options.allowedKeys.includes(r.key))continue;
  const defs=auth.filter(x=>x.key===r.key),old=prior.filter(x=>x.key===r.key);
  if(defs.length!==1||rows.filter(x=>x.key===r.key).length!==1||old.length>1||nonCurrentClock.test(defs[0].body))continue;
  // Never reinterpret a range, duration, prose, an ancient branch, or a hidden
  // field. Numeric time is a safe display shape for an authored clock icon.
  if(!exactNumeric.test(r.body))continue;
  const style=old[0]?.body||defs[0].body||r.body;
  const body=numericDisplay(r.body,clock,style,defs[0].body);
  keys.push(r.key);
  if(body!==r.body){lines[r.i]=r.prefix+body;changed++;}
 }
 return {status:changed?lines.join('\n'):original,keys,changed};
}
function alignRows(template,status,previous,clock,options={}){
 const emoji=alignEmojiClockRows(template,status,previous,clock,options);
 const original=emoji.status,lines=original.split(/\r?\n/u),auth=collect(template),prior=collect(previous),rows=collect(original),keys=[...emoji.keys];let changed=emoji.changed;
 if(!clockValid(clock))return {status:original,keys,changed};
 for(const r of rows){
  if(options.allowedKeys&&!options.allowedKeys.includes(r.key))continue;
  if(auth.filter(x=>x.key===r.key).length!==1||rows.filter(x=>x.key===r.key).length!==1)continue;
  const old=prior.filter(x=>x.key===r.key);if(old.length>1)continue;
  // Require numeric style in previous display or explicit creator example.
  const style=old[0]?.body||auth.find(x=>x.key===r.key)?.body||'';
  const partOnly=new RegExp(`^(${zhPart}|morning|dawn|noon|afternoon|evening|night|midnight)$`,'iu');
  const oldPart=String(style).trim().match(partOnly),curPart=r.body.trim().match(partOnly);
  if(oldPart&&curPart){
    const rendered=/^[a-z]/iu.test(curPart[1])?partEn(clock.hour):partZh(clock.hour);
    keys.push(r.key);if(rendered!==r.body){lines[r.i]=r.prefix+rendered;changed++;}continue;
  }
  if(options.explicitTime && exactSceneTime(r.body) && !exactSceneTime(r.body).nextDay && [...r.body.matchAll(numeric)].length===0){
    const rendered=partZh(clock.hour)+pad(clock.hour)+':'+pad(clock.minute);
    keys.push(r.key);if(rendered!==r.body){lines[r.i]=r.prefix+rendered;changed++;}continue;
  }
  if([...style.matchAll(numeric)].length!==1&&!options.explicitTime)continue;
  let body=numericDisplay(r.body,clock,style,auth.find(x=>x.key===r.key)?.body||'');
  if([...r.body.matchAll(numeric)].length!==1)continue;
  // Date projection only for a known Gregorian date and a date style already
  // evidenced by the prior row. Opaque epoch/planet/calendar prefixes survive.
  const greg=/^(\d{4})([/.\-])(\d{1,2})\2(\d{1,2})(?=\s|$|[,，])/u;
  if(clock.dateKnown===true&&clock.yearKnown===true&& !/^(?:星曆|星历|紀元|纪元|紀年|纪年|stardate|calendar)$/iu.test(r.key)&&greg.test(style)&&greg.test(body))body=body.replace(greg,(_,y,s,m,d)=>`${clock.year}${s}${String(clock.month).padStart(m.length,'0')}${s}${String(clock.day).padStart(d.length,'0')}`);
  keys.push(r.key);if(body!==r.body){lines[r.i]=r.prefix+body;changed++;}
 }
 return {status:changed?lines.join('\n'):original,keys,changed};
}
function alignOpeningNumeric(segments,clock,confirmed){
 const no={changed:false,oldTime:'',newTime:''};if(!confirmed||!clockValid(clock)||!Array.isArray(segments))return no;
 const s=segments[0];if(!s||s.kind!=='narrator'||s.isStatusBar)return no;
 const text=String(s.text||'');
 const m=text.match(/^(\s*(?:(?:現在|此刻|此時|當下|目前|Now|At)\s*(?:是|為)?\s*)?(?:(?:\d{4}[/.\-]\d{1,2}[/.\-]\d{1,2}|\d{4}年\d{1,2}月\d{1,2}日|Day\s+\d+|第[零〇一二兩三四五六七八九十百千\d]+[日天])\s*[,，・· ]*)?)(?:(?:凌晨|清晨|早上|上午|中午|下午|傍晚|黃昏|晚上|夜晚|深夜|半夜)\s*)?([01]?\d|2[0-3])[:：]([0-5]\d)(?:\s*(?:AM|PM))?(?=\s*[,，。:：;；\n])/iu);
 if(!m||unsafe.test(text.slice(m[0].length).replace(/^[\s,，。:：;；]+/u,'').split(/[。\n]/u)[0]))return no;
 const replacement=numericDisplay(m[0],clock);if(replacement===m[0])return no;
 s.text=replacement+text.slice(m[0].length);return {changed:true,oldTime:m[0],newTime:replacement};
}
module.exports={exactSceneTime,sceneDirective,narratedSceneCut,nextDayMorningPolicy,alignRows,alignEmojiClockRows,alignOpeningNumeric};
