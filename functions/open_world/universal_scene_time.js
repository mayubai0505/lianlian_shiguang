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
const row=/^(\s*([^：:|｜\n]{1,60})[：:|｜][ \t]*)(.*)$/u;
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
const nonCurrentClock=/(?:倒數|計時器|剩餘|距離|經過|時差|冷卻|期限|截止|預計|預定|預約|約定|行程|鬧鐘設定|起床時間|睡覺時間|開始時間|結束時間|玩家|使用者|其他角色|其他人物|\b(?:NPC|user|player|timer|countdown|remaining|elapsed|deadline|appointment|schedule|alarm|duration)\b)/iu;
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
  const style=old[0]?.body||defs[0].body||r.body;
  const missing=options.recoverKnownTime&&/^本輪狀態未能確認$/u.test(r.body.trim());
  const partOnly=(options.openingAnchor||options.recoverKnownTime)&&new RegExp(`^(${zhPart}|午夜)$`,'u').test(r.body.trim());
  if(!missing&&!partOnly&&!exactNumeric.test(r.body))continue;
  if(missing&&/(?:\d{4}[/.-]\d{1,2}[/.-]\d{1,2}|日期|年月日|年號|曆法|紀元|星曆|第.{0,8}[日天])/u.test(style))continue;
  const body=missing?knownTimeValue(style,clock,options):partOnly?partZh(clock.hour):numericDisplay(r.body,clock,style,defs[0].body);
  keys.push(r.key);
  if(body!==r.body){lines[r.i]=r.prefix+body;changed++;}
 }
 return {status:changed?lines.join('\n'):original,keys,changed};
}
function knownTimeValue(style,clock,options={}){
 const h=clock.hour,m=clock.minute;
 if(options.ancientStyle||/[子丑寅卯辰巳午未申酉戌亥]時/u.test(style))return '子丑寅卯辰巳午未申酉戌亥'[Math.floor((h+1)%24/2)]+'時'+(/[一二三四五六七八]刻/u.test(style)?'一二三四五六七八'[Math.floor(((h*60+m+60)%120)/15)]+'刻':'');
 if(new RegExp(`^(${zhPart}|午夜)$`,'u').test(String(style).trim()))return partZh(h);
 return pad(h)+':'+pad(m);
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
  const partOnly=new RegExp(`^(${zhPart}|午夜|morning|dawn|noon|afternoon|evening|night|midnight)$`,'iu');
  const oldPart=String(style).trim().match(partOnly),curPart=r.body.trim().match(partOnly);
  const definition=auth.find(x=>x.key===r.key)?.body||'';
  const currentOnly=!nonCurrentClock.test(definition)&&!nonCurrentClock.test(r.body);
  const plainTime=/^(?:(?:當前|目前|現在|故事|劇情|本輪|當下)?(?:時間|时间|時刻|时刻|時辰|时辰)|(?:current|story|scene|local)?time)$/iu.test(r.key);
  if(options.recoverKnownTime&&plainTime&&currentOnly&&/^本輪狀態未能確認$/u.test(r.body.trim())&&!/(?:\d{4}[/.-]\d{1,2}[/.-]\d{1,2}|日期|年月日|年號|曆法|紀元|星曆|第.{0,8}[日天])/u.test(style)){
    const rendered=knownTimeValue(style,clock,{...options,ancientStyle:options.ancientStyle||/^(?:時辰|时辰)$/u.test(r.key)});
    keys.push(r.key);lines[r.i]=r.prefix+rendered;changed++;continue;
  }
  if((oldPart||(options.openingAnchor||options.recoverKnownTime)&&currentOnly&&plainTime)&&curPart){
    const rendered=/^[a-z]/iu.test(curPart[1])?partEn(clock.hour):partZh(clock.hour);
    keys.push(r.key);if(rendered!==r.body){lines[r.i]=r.prefix+rendered;changed++;}continue;
  }
  if(options.explicitTime && exactSceneTime(r.body) && !exactSceneTime(r.body).nextDay && [...r.body.matchAll(numeric)].length===0){
    const rendered=partZh(clock.hour)+pad(clock.hour)+':'+pad(clock.minute);
    keys.push(r.key);if(rendered!==r.body){lines[r.i]=r.prefix+rendered;changed++;}continue;
  }
  // A uniquely authored current-time label is sufficient for one exact numeric token.
  // Examples may be placeholders; do not require the creator to provide a sample time.
  const nonCurrentNamed=/(?:倒數|計時器|剩餘|距離|時差|冷卻|期限|截止|預計|預定|預約|約定|行程|鬧鐘|\b(?:timer|countdown|remaining|deadline|appointment|schedule|alarm|duration)\b)/iu;
  if(nonCurrentNamed.test(definition)||nonCurrentNamed.test(r.body))continue;
  let body=numericDisplay(r.body,clock,style,auth.find(x=>x.key===r.key)?.body||'');
  if([...r.body.matchAll(numeric)].length!==1)continue;
  // Date projection only for a known Gregorian date and a date style already
  // evidenced by the prior row. Opaque epoch/planet/calendar prefixes survive.
  const greg=/^(\d{4})([/.\-])(\d{1,2})\2(\d{1,2})(?=\s|$|[,，])/u;
  if(clock.dateKnown===true&&clock.yearKnown===true&& !/^(?:星曆|星历|紀元|纪元|紀年|纪年|stardate|calendar)$/iu.test(r.key)&&greg.test(style)&&greg.test(body))body=body.replace(greg,(_,y,s,m,d)=>`${clock.year}${s}${String(clock.month).padStart(m.length,'0')}${s}${String(clock.day).padStart(d.length,'0')}`);
  // A creator's existing seven-day weekday label is advanced only by verified
  // elapsed days, not the model's suggested weekday. Unknown/other calendars stay untouched.
  const weekday=/(星期|禮拜|週|周)([日天一二三四五六])/gu;
  const oldWeek=[...String(old[0]?.body||'').matchAll(weekday)],newWeek=[...body.matchAll(weekday)];
  if(oldWeek.length===1&&newWeek.length===1&&Number.isInteger(options.backendDaysElapsed)&&
      options.backendDaysElapsed>=0&&!options.absoluteCalendarOverride){
    const order='日一二三四五六',before=oldWeek[0][2]==='天'?'日':oldWeek[0][2];
    const day=order[(order.indexOf(before)+options.backendDaysElapsed)%7];
    const m=newWeek[0],shown=day==='日'&&oldWeek[0][2]==='天'?'天':day;
    body=body.slice(0,m.index)+oldWeek[0][1]+shown+body.slice(m.index+m[0].length);
  }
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

// First-scene anchors only: do not reuse the permissive player intent parser
// on arbitrary narration, old memories or dialogue. V3.1.
const openingPeriods={凌晨:3,清晨:6,早晨:7,早上:8,上午:10,一早:8,中午:12,午後:14,下午:15,傍晚:18,黃昏:18,晚上:20,夜晚:21,深夜:23,半夜:0,午夜:0};
const openingUnsafe=/(?:昨天|昨日|明天|明日|昨晚|前天|去年|當年|曾經|以前|之前|回憶|回想|想起|夢見|夢裡|如果|假如|假設|預計|打算|計畫|約定|約好|將會|等到|尚未|還沒|後才|後再|之後|的(?:事|回憶|約定|行程)|見面|嗎|是否|[?？])/u;
const openingToken=new RegExp(`^(?:(${Object.keys(openingPeriods).join('|')})(?:\\s*((?:[零〇一二兩两三四五六七八九十]{1,3}|\\d{1,2})(?:[:：][0-5]\\d|[點点時时](?:半|(?:[零〇一二兩两三四五六七八九十]{1,3}|\\d{1,2})分)?)))?(?:時分)?|([子丑寅卯辰巳午未申酉戌亥])時(?:\\s*([一二三四五六七八])刻)?|([01]?\\d|2[0-3])[:：]([0-5]\\d))`,'u');
function openingSceneToken(value){
 const text=String(value||'').slice(0,1800);
 // Quoted speech is never an opening anchor. Keep exact offsets for the
 // optional leading-narrator projection; do not normalize the whole text.
 const lead=text.match(/^\s*(?:[（(【\[]\s*)?(?:(?:這天|這一日|這一夜|當天|當日|此日|今日|今天)(?:的)?\s*)?(?:(?:窗外|天色|外頭|外面|街上|街道上|時間|故事時間|場景時間|目前時間|現在|此刻|此時|當下)(?:已經|已然|已|正)?\s*(?:是|到了|為|來到|[:：])?\s*)?/u)?.[0]||'';
 let rest=text.slice(lead.length),date=null,offset=lead.length;
 if(/^[「『“"']/u.test(rest))return null;
 const d=rest.match(/^(\d{4})(?:([/.-])(\d{1,2})\2(\d{1,2})|年\s*(\d{1,2})月\s*(\d{1,2})日)\s*/u);
 if(d){const y=+d[1],m=+(d[3]||d[5]),day=+(d[4]||d[6]);const v=new Date(Date.UTC(y,m-1,day));if(y<100||v.getUTCFullYear()!==y||v.getUTCMonth()+1!==m||v.getUTCDate()!==day)return null;date={year:y,month:m,day};rest=rest.slice(d[0].length);offset+=d[0].length;}
 const m=rest.match(openingToken);if(!m)return null;
 const tail=rest.slice(m[0].length);
 // A bare period may modify a current scene noun, but not a past event,
 // future schedule, duration, malformed clock, or unrelated word.
 if(!/^(?:$|[\s，,。；;、：:）)】\]！!]|了(?:$|[，,。\s])|的(?:街道|街頭|夜色|天空|城市|空氣|風|雨|寒風|房間|窗外|月光|陽光|晨光|燈光|海面|小巷|校園|宮殿|庭院|山林|森林|醫院|車站|咖啡廳|便利商店))/u.test(tail))return null;
 if(openingUnsafe.test((rest.match(/^[^。！？!?；;\n]*[。！？!?；;]?/u)||[])[0]||''))return null;
 let hour,minute=0;
 if(m[1]){
   if(m[2]){const period=m[1]==='午夜'?'半夜':m[1];const exact=exactSceneTime(period+m[2]);if(!exact)return null;hour=exact.hour;minute=exact.minute;}
   else hour=openingPeriods[m[1]];
 }else if(m[3]){const i='子丑寅卯辰巳午未申酉戌亥'.indexOf(m[3]);const n=(i*120+1380+(m[4]?'一二三四五六七八'.indexOf(m[4])*15:0))%1440;hour=Math.floor(n/60);minute=n%60;}
 else {hour=+m[5];minute=+m[6];}
 return {clock:{...(date||{}),hour,minute,yearKnown:!!date,dateKnown:!!date},start:offset,end:offset+m[0].length,token:m[0],period:m[1]||'',exact:Boolean(m[2]||m[5]),branch:m[3]||'',quarter:m[4]||''};
}
function openingSceneAnchor(value){
 const source=String(value||'').trim().slice(0,1800);
 // Read up to the first three narrative clauses, but stop at dialogue or
 // memory/plan framing. Later incidental times do not seed the clock.
 for(const clause of (source.match(/[^。！？!?；;\n]+[。！？!?；;]?/gu)||[]).slice(0,3)){
  const s=clause.trim();if(!s)continue;
  if(/^[（(【\[]?\s*[「『“"']/u.test(s)||openingUnsafe.test(s))break;
  const anchor=openingSceneToken(s);if(anchor)return anchor.clock;
  if(/[「『“"]/u.test(s))break;
 }
 return null;
}
function configuredOpeningClock(world={}){
 const explicit=[world.timeSystem,world.timeFormat,world.calendarSystem,world.customOutputFormat,world.worldSetting].map(v=>String(v||'')).join('\n').slice(0,24000);
 for(const line of explicit.split(/\r?\n/u)){
  const m=line.match(/^\s*(?:[-*•]\s*)?(?:故事|劇情|開場|開局)?(?:初始|起始|開始)(?:日期及時間|日期時間|時間|時刻|時辰)\s*[:：]\s*(.+)$/u);
  if(m){const a=openingSceneAnchor(m[1]);if(a)return a;}
 }
 return null;
}
function chooseOpeningClock(sceneTexts=[],creatorOpening=[],world={}){
 const anchors=[...sceneTexts,...creatorOpening].map(openingSceneAnchor).filter(Boolean);
 const configured=configuredOpeningClock(world);
 const a=anchors[0]||configured;if(!a)return null;
 // Keep an explicit actual-scene date if the latest first line only names a time.
 const dated=anchors.find(v=>v.dateKnown)|| (configured?.dateKnown?configured:null);
 return dated?{...a,year:dated.year,month:dated.month,day:dated.day,yearKnown:true,dateKnown:true}:a;
}
function alignOpeningAnchorNarration(segments,clock,confirmed){
 const no={changed:false,oldTime:'',newTime:''};if(!confirmed||!clockValid(clock)||!Array.isArray(segments))return no;
 const s=segments[0];if(!s||s.kind!=='narrator'||s.isStatusBar)return no;
 const text=String(s.text||'');const a=openingSceneToken(text);if(!a)return no;
 // A coarse daypart can remain unchanged if the actual hour is within that
 // same named period. Never replace arbitrary prose, dialogue or a date.
 const h=clock.hour,minute=clock.minute;
 const compatible={凌晨:h<5,清晨:h>=5&&h<7,早晨:h>=6&&h<10,早上:h>=7&&h<12,上午:h>=6&&h<12,一早:h>=5&&h<10,中午:h===12,午後:h>=12&&h<17,下午:h>=13&&h<17,傍晚:h>=17&&h<19,黃昏:h>=17&&h<19,晚上:h>=18&&h<24,夜晚:h>=18||h<5,深夜:h>=23||h<2,半夜:h>=23||h<3,午夜:h===0};
 let token=a.token;
 if(a.branch){const b='子丑寅卯辰巳午未申酉戌亥'[Math.floor((h+1)%24/2)];token=b+'時'+(a.quarter?'一二三四五六七八'[Math.floor(((h*60+minute+60)%120)/15)]+'刻':'');}
 else if(a.exact){if(a.clock.hour===h&&a.clock.minute===minute)return no;token=(a.period?partZh(h):'')+pad(h)+':'+pad(minute);}
 else if(a.period&&!compatible[a.period])token=partZh(h)+(a.token.endsWith('時分')?'時分':'');
 if(token===a.token)return no;
 s.text=text.slice(0,a.start)+token+text.slice(a.end);return {changed:true,oldTime:a.token,newTime:token};
}

module.exports={openingSceneAnchor,chooseOpeningClock,alignOpeningAnchorNarration,exactSceneTime,sceneDirective,narratedSceneCut,nextDayMorningPolicy,alignRows,alignEmojiClockRows,alignOpeningNumeric};
