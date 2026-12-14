'use strict';
const {explicitAncientElapsed} = require('./creator_countdown');
const universalTime = require('./universal_scene_time');
// Fictional story clock: never uses wall-clock time to advance in-game scenes.
const PAD = n => String(n).padStart(2, '0');
// Explicit elapsed SCENE time, not a future plan or remembered event.
// Keep the expression anchored to a scene clause so incidental dialogue
// mentioning an hour does not advance the story clock.
function explicitSceneElapsedMinutes(message) {
 const original=String(message||'').trim();
 if (!original || /^(?:如果|假如|假設|假使|回憶|回想|想起|夢見|夢裡|假裝|打算|計畫|預計|希望|聽說)/u.test(original)) return null;
 // Ignore quoted dialogue so "三小時後再找我" is not mistaken for elapsed scene time.
 const input=original.replace(/「[^」]*」|『[^』]*』|“[^”]*”|"[^"\n]*"/gu,' ');
 const value=String.raw`(\d{1,4}|[零〇一二兩三四五六七八九十百千]{1,6}|半|幾|數)`;
 const unit=String.raw`(個?(?:小時|鐘頭)|分鐘|分|天|日)`;
 const approx=String.raw`(?:約莫|大約|大概|差不多|約|將近|近)?`;
 const parse=(raw,u)=>{
   let n;
   if (/^\d+$/u.test(raw)) n=Number(raw);
   else if (raw==='半') n=0.5;
   else if (raw==='幾'||raw==='數') {
     // Creator convention used widely in status rules: vague "幾/數小時" = 3 hours.
     if (!/(?:小時|鐘頭)/u.test(u)) return null;
     n=3;
   } else {
     const digits={零:0,〇:0,一:1,二:2,兩:2,三:3,四:4,五:5,六:6,七:7,八:8,九:9};
     let segment=0,digit=0;
     for (const char of raw) {
       if (Object.prototype.hasOwnProperty.call(digits,char)) digit=digits[char];
       else if (char==='十'||char==='百'||char==='千') {segment+=(digit||1)*({十:10,百:100,千:1000}[char]);digit=0;}
       else return null;
     }
     n=segment+digit;
   }
   const factor=u==='分'||u==='分鐘'?1:(u==='天'||u==='日'?1440:60);
   const minutes=Math.round(n*factor);
   return minutes>=1 && minutes<=43200 ? minutes : null;
 };
 // Completed elapsed-time wording may appear inside a roleplay sentence, not just
 // at the start of a clause.  Reject obvious future/modal contexts immediately
 // before the phrase, but accept narrative forms such as "我收拾好東西，經過三小時，...".
 const elapsedRe=new RegExp(String.raw`(?:過(?:了|去)?|經過(?:了)?|時間(?:已經)?(?:過(?:了|去)?|推進(?:了)?|流逝(?:了)?))\s*`+approx+String.raw`\s*`+value+String.raw`\s*`+unit+String.raw`(?![\p{Script=Han}\d])`,'gu');
 for (const match of input.matchAll(elapsedRe)) {
   const before=input.slice(Math.max(0,(match.index||0)-48),match.index||0);
   const after=input.slice((match.index||0)+match[0].length).split(/[。！？!?；;\n]/u)[0];
   if(/(?:才會|才会|就會|就会|將會|将会|之後要|之后要|後要|后要|後再|后再|後才能|后才能)/u.test(after))continue;
   if (/(?:等到|等著|打算|計畫|預計|希望|如果|假如|假設|回憶|回想|想起|曾經|當年|約定|約好|還沒|尚未)/u.test(before.split(/[。！？!?；;\n]/u).at(-1)) || /(?:等|要)\s*$/u.test(before)) continue;
   const parsed=parse(match[1],match[2]);
   if(parsed!==null)return parsed;
 }
 // Vague scene-cut wording required by creator rules: "數小時後／幾個小時後" = 3h.
 // Keep this conservative: accept only at a scene boundary or parenthesized stage direction.
 const vagueAfter=input.match(/(?:^|[\n。！？!?；;，,])\s*[（(]?\s*(?:約莫|大約|大概|差不多|約)?\s*(?:幾個?|數個?)\s*(?:小時|鐘頭)\s*(?:後|過後|之後)(?!\s*(?:要|將|會|可能|應該|預計|打算|計畫|如果|假如|假設|希望))/u);
 if(vagueAfter)return 180;
 return null;
}


// Read only completed scene transitions described by the AI narrator.
// Dialogue, remembered events, future plans and hypothetical timelines
// must never advance the committed story clock.
function explicitAiNarratedElapsedMinutes(reply) {
 const source=String(reply||'').slice(0,18000)
   .split(/\n\s*---\s*\n/u)[0]
   .replace(/「[^」]*」|『[^』]*』|“[^”]*”|"[^"\n]*"/gu,'');
 // A scene/time-transition clause must begin after a sentence/paragraph
 // boundary, or be a parenthesized stage direction.
 const chunks=source.split(/[\n。！？!?；;]+/u);
 for (const chunk of chunks) {
  const scene=chunk.trim().replace(/^[（(\s]+/u,'');
  if (!scene || /^(?:如果|假如|假設|假使|回憶|回想|想起|夢見|夢裡|假裝|打算|計畫|預計|希望|聽說|曾經|當年|那年|彼時|假若|倘若)/u.test(scene))continue;
  const elapsed=explicitSceneElapsedMinutes(scene);
  if (elapsed!==null)return elapsed;
  // '約莫一個小時後，兩人終於抵達' describes a completed scene cut;
  // exclude future/modal instructions such as '一小時後要出門'.
  const elapsedAfter=scene.match(/^(?:(?:時間|鏡頭|場景|畫面)(?:一轉|推移|跳轉)?[,，]?\s*)?(?:約莫|大約|大概|差不多|約|將近|近)?\s*(\d{1,3}|[一二兩三四五六七八九十]{1,4}|半)\s*(個?(?:小時|鐘頭)|分鐘|分)\s*(?:後|過後|之後)[,，]?\s*(.{0,32})/u);
  if (elapsedAfter && !/^(?:要|將|會|可能|應該|預計|打算|計畫|如果|假如|假設|希望|才會)/u.test(elapsedAfter[3])) {
   const parsed=explicitSceneElapsedMinutes('過了'+elapsedAfter[1]+elapsedAfter[2]);
   if(parsed!==null)return parsed;
  }
 }
 return null;
}

function utcDate(y,m,d,h=0,min=0){const dt=new Date(0);dt.setUTCFullYear(y,m-1,d);dt.setUTCHours(h,min,0,0);return dt;}
function dateOk(y,m,d){ const dt=utcDate(y,m,d); return dt.getUTCFullYear()===y&&dt.getUTCMonth()===m-1&&dt.getUTCDate()===d; }
function normalize(clock){
 if(!clock || typeof clock!=='object')return null;
 const year=Number(clock.year),month=Number(clock.month),day=Number(clock.day),hour=Number(clock.hour),minute=Number(clock.minute);
 if(![year,month,day,hour,minute].every(Number.isInteger)||!dateOk(year,month,day)||hour<0||hour>23||minute<0||minute>59)return null;
 return {year,month,day,hour,minute,yearKnown:clock.yearKnown===true, dateKnown:clock.dateKnown!==false};
}
function label(clock){const c=normalize(clock);if(!c)return '尚未確認';const date=c.dateKnown?`${c.yearKnown?c.year+'/':''}${PAD(c.month)}/${PAD(c.day)} `:'';return `${date}${PAD(c.hour)}:${PAD(c.minute)}`;}
function addMinutes(clock,mins){const c=normalize(clock);if(!c)return null;const t=utcDate(c.year,c.month,c.day,c.hour,c.minute).getTime()+Math.max(0,Math.trunc(mins))*60000;const d=new Date(t);return {...c,year:d.getUTCFullYear(),month:d.getUTCMonth()+1,day:d.getUTCDate(),hour:d.getUTCHours(),minute:d.getUTCMinutes()};}
// Only treat a next-day phrase as a scene transition when the player actually
// directs the scene forward. Future warnings, plans and hypothetical mentions
// (e.g. "隔天被我發現誰受傷") are not time commands.
function explicitNextDayTransition(player) {
 const exact=universalTime.exactSceneTime(player);
 if(exact?.nextDay)return {period:'',hour:exact.hour,minute:exact.minute};
 const text=String(player||'').trim().replace(/「[^」]*」|『[^』]*』|“[^”]*”|"[^"\n]*"/gu,' ');
 if(/^(?:如果|假如|假設|回憶|回想|夢見|打算|計畫|預計|希望)/u.test(text))return null;
 const re=/(?:^|[\n。！？!?；;，,])\s*[（(]?\s*(?:(?:故事時間|時間|劇情|場景|畫面)\s*(?:來到|跳到|跳至|推進到|切到|進入)\s*|(?:一夜過去|過了一晚|睡了一晚|睡了一夜|睡到|一覺睡到|睡去|入睡)[，,\s]*)?(隔天|第二天|翌日|次日|隔日)(?:的)?\s*(凌晨|清晨|早晨|早上|上午|一早|中午|下午|傍晚|黃昏|晚上|夜晚|深夜|半夜)?\s*(?:(\d{1,2})\s*(?:[:：]\s*(\d{2})|[點时時]\s*(?:([0-5]?\d)\s*分?)?)|([子丑寅卯辰巳午未申酉戌亥])時\s*([一二三四五六七八]刻)?)?(?=\s*(?:$|[，,。！？!？、）)]|我(?:醒來|起床|睜開)|醒來|起床|天亮))/u;
 const m=text.match(re);
 if(m){
  if(/^\s*[）)]?\s*[？?]/u.test(text.slice(m.index+m[0].length)))return null;
  let hour=null,minute=0;const period=m[2]||'';
  if(m[3]!==undefined){hour=Number(m[3]);minute=Number(m[4]??m[5]??0);if(/下午|晚上|夜晚|傍晚|黃昏/u.test(period)&&hour<12)hour+=12;if(/凌晨|早上|上午/u.test(period)&&hour===12)hour=0;if(hour>23||minute>59)return null;}
  else if(m[6]){const desired=ancientTargetMinutes({branch:m[6],quarter:m[7]||''});if(desired===null)return null;hour=Math.floor(desired/60);minute=desired%60;}
  return {period,hour,minute};}
 if(/(?:睡了一晚|睡了一夜|睡過一晚|一覺睡醒)\s*[，,]?\s*(?:隔天|第二天|翌日|次日)(?:的)?\s*(?:醒來|起床|睜開)/u.test(text))return {period:'早上',hour:null,minute:0};
 return null;
}
function branchStart(branch){const i='子丑寅卯辰巳午未申酉戌亥'.indexOf(branch);return i===0?0:2*i-1;}
function nextDayHM(next,base,defaultNextDayMorning=false){
 if(next.hour!==null)return {hour:next.hour,minute:next.minute};
 const p=next.period;
 // A bare next-day scene cut in ancient world rooms starts in the morning,
 // not at the previous midnight. An explicit period/hour always wins.
 if(!p && defaultNextDayMorning)return {hour:8,minute:0};
 const hour=/清晨/u.test(p)?6:/早上|上午|早晨|一早/u.test(p)?8:/凌晨/u.test(p)?3:/中午/u.test(p)?12:/下午/u.test(p)?15:/傍晚|黃昏/u.test(p)?18:/晚上|夜晚/u.test(p)?20:/深夜/u.test(p)?23:/半夜/u.test(p)?0:base.hour;
 return {hour,minute:p?0:base.minute};
}
// V5: completed daypart scene changes are forward transitions, not absolute
// reset commands. Recognize standalone/stage-directed time, not greetings,
// appointments, questions, recollections or a character's quoted dialogue.
function explicitDaypartTransition(message){
 const input=String(message||'').trim().slice(0,2500);
 if(!input||/^(?:[（(]\s*)?(?:如果|假如|假設|回憶|回想|曾經|聽說|夢見|夢裡|打算|計畫|預計|希望|約好|等到|等著)/u.test(input))return null;
 const text=input.replace(/「[^」]*」|『[^』]*』|“[^”]*”|"[^"\n]*"/gu,'\n');
 const period='凌晨|清晨|早晨|早上|上午|一早|中午|午後|下午|傍晚|黃昏|晚上|夜晚|深夜|半夜';
 const bare=new RegExp(`^(${period})(?:了|到了)?$`,'u');
 const directed=new RegExp(`^(?:(?:時間|故事時間|劇情時間|劇情|場景|畫面)\\s*(?:是|為|已到|到了|來到|跳到|跳至|推進到|切到|進入)|(?:現在|目前|此刻|此時|當下)\\s*(?:已經|已)?\\s*(?:是|為|到了|到)?|(?:不知不覺\\s*)?(?:已經|已|終於)?\\s*(?:到了|來到|進入|已是|是)|(?:已經|已)\\s*|(?:(?:我|自己|我們)\\s*)?(?:一覺)?睡到|一直睡到)\\s*(${period})(?:了|開始(?:計算|計時)|起算)?$`,'u');
 const waking=new RegExp(`^(${period})\\s*(?:(?:我|自己|我們)\\s*)?(?:醒來|醒了|起床|睜開眼(?:睛)?)(?:了)?$`,'u');
 for(const clause of text.split(/[\n。！!；;]+/u)){
   let value=clause.trim();if(!value)continue;
   const wrapped=value.match(/^[（(]\s*([^（）()\n]+)[）)]/u);
   const tail=wrapped?value.slice(wrapped[0].length).trim():'';
   if(wrapped && !/^[？?]|^(?:嗎|呢|是否|對嗎|是不是)/u.test(tail)) value=wrapped[1].trim();
   if(/[？?]|(?:嗎|是否|是不是|明天|明日|昨天|昨日|昨晚|約好|約定|打算|計畫|預計|希望|回憶|回想|如果|假如|假設|等到|等著)/u.test(value))continue;
   const first=value.split(/[，,]/u)[0].trim();
   const m=value.match(bare)||value.match(directed)||value.match(waking)||first.match(directed)||first.match(waking)||(wrapped?first.match(bare):null);
   const p=m?.[1]||(/^(?:天亮了|天已亮|天亮|天色已亮|天色亮了|天已經亮了)$/u.test(value)?'清晨':'');
   if(p)return p==='午後'?'下午':p;
 }
 return null;
}
function forwardDaypartDelta(base,period){
 const now=base.hour*60+base.minute;
 const periods={凌晨:[0,5,3],清晨:[5,7,6],早晨:[7,12,8],早上:[7,12,8],上午:[7,12,8],一早:[5,9,7],中午:[12,13,12],下午:[13,17,15],傍晚:[17,19,18],黃昏:[17,19,18],晚上:[19,23,20],夜晚:[19,23,20],深夜:[23,24,23],半夜:[0,3,0]};
 const range=periods[period];if(!range)return null;
 if(now>=range[0]*60&&now<range[1]*60)return 0;
 return (range[2]*60-now+1440)%1440;
}
// Scene cuts only, not future dialogue or plans. Month/year jumps require a known calendar.
function relativeSceneCut(message){
 const text=String(message||'').trim().replace(/「[^」]*」|『[^』]*』|“[^”]*”|"[^"\n]*"/gu,' ');
 if(/^(?:如果|假如|假設|回憶|回想|夢見|打算|計畫|預計|希望)/u.test(text))return null;
 const m=text.match(/(?:^|[\n。！？!?；;])\s*[（(]?\s*(?:(?:時間|劇情|場景|畫面)\s*(?:推進|跳到|來到)\s*|(?:過了|經過)\s*)?(半|\d{1,4}|[零〇一二兩三四五六七八九十百千]{1,6})\s*(個?時辰|個?小時|鐘頭|分鐘|天|日|個?月|年)\s*(?:後|過後|之後|(?=[）)。！，,；;\n]|$))(?:的)?\s*(凌晨|清晨|早晨|早上|上午|一早|中午|下午|傍晚|黃昏|晚上|夜晚|深夜|半夜)?(?=\s*(?:$|[，,。！？!？、）)]))/u);
 if(!m)return null;
 const n=m[1]==='半'?0.5:parseDayNumber(m[1]);if(!Number.isFinite(n)||n<=0)return null;
 // Bare durations without a completed prefix or 後 are not commands.
 if(!/後|過了|經過|推進|跳到|來到/u.test(m[0]))return null;
 const unit=m[2],period=m[3]||'';
 if(/月|年/u.test(unit)){const months=n*(unit==='年'?12:1);return Number.isInteger(months)&&months<=1200?{months,period}:null;}
 const minutes=n*(/時辰/u.test(unit)?120:/小時|鐘頭/u.test(unit)?60:/天|日/u.test(unit)?1440:1);
 return Number.isSafeInteger(minutes)&&minutes<=5256000?{minutes,period}:null;
}
function applyRelativeClock(base,cut){
 if(cut.months){const d=new Date(0);d.setUTCFullYear(base.year,base.month-1+cut.months,1);d.setUTCHours(base.hour,base.minute,0,0);const end=new Date(d);end.setUTCMonth(end.getUTCMonth()+1,0);d.setUTCDate(Math.min(base.day,end.getUTCDate()));return {...base,year:d.getUTCFullYear(),month:d.getUTCMonth()+1,day:d.getUTCDate()};}
 const next=addMinutes(base,cut.minutes);return cut.period?{...next,...nextDayHM({period:cut.period,hour:null},next)}:next;
}
// Explicit present-time setter, not a quote, plan, or ordinary dialogue.
function explicitPlayerClockSetting(message) {
 const exact=universalTime.exactSceneTime(message);
 if(exact&&!exact.nextDay)return {hour:exact.hour,minute:exact.minute};
 // Explicit, current-scene directives only. Both clock implementations share
 // this parser; never derive the current time from quoted dialogue or plans.
 const text=String(message||'').trim().replace(/[０-９]/gu,c=>String(c.charCodeAt(0)-0xFF10));
 const m=text.match(/^(?:[（(]\s*)?(?:(?:故事時間|劇情時間|時間)\s*(?:設定(?:為|成)?|改成|改為|跳到|跳至)|(?:當前|目前|現在(?:的)?)(?:故事|劇情)?時間\s*(?:是|為|設定(?:為|成)?|改成|改為|跳到|跳至)?|(?:故事時間|劇情時間|時間)(?=\s*[:：]))\s*[:：]?\s*(早上|上午|早晨|清晨|下午|晚上|凌晨|中午|傍晚)?\s*[:：]?\s*(\d{1,2})\s*(?:[:：]\s*(\d{2})|[點时時]\s*(?:(\d{1,2})\s*分?)?)(?=\s*(?:$|[，,。；;）)]))/u);
 if(!m)return null;
 let hour=Number(m[2]);const minute=Number(m[3]??m[4]??0),period=m[1]||'';
 if(hour>23||minute>59)return null;
 if(/下午|晚上|傍晚/u.test(period)&&hour<12)hour+=12;
 if(/凌晨|早上|上午|早晨|清晨/u.test(period)&&hour===12)hour=0;
 if(/早上|上午|早晨|清晨|凌晨/u.test(period)&&hour>=12)return null;
 if(period==='中午'&&hour<12)hour+=12;
 return {hour,minute};
}

// Ancient branches start at odd hours (子 starts at 23:00).  Quarter numbering
// matches alignCreatorClockDisplay and advanceCreatorAncientDisplay (1..8).
function ancientTargetMinutes(target){
 const index='子丑寅卯辰巳午未申酉戌亥'.indexOf(target.branch);
 if(index<0)return null;
 const quarter=target.quarter?'一二三四五六七八'.indexOf(target.quarter[0]):0;
 if(quarter<0)return null;
 return ((index===0?23:2*index-1)*60+quarter*15)%1440;
}
function ancientTimeDelta(base,target){
 const desired=ancientTargetMinutes(target);
 if(desired===null)return null;
 const now=base.hour*60+base.minute;
 // A bare branch within the current branch does not rewind to its first quarter.
 if(target.forward && !target.quarter && branchOfHour(base.hour)===target.branch)return 0;
 return (desired-now+1440)%1440;
}

function resolveClockNative(previous, player, advanceMinutes=3, maxNaturalMinutes=5, options={}){
 const base=normalize(previous);const text=String(player||'').trim();
 const setting=explicitPlayerClockSetting(text);
 if(setting)return {clock:{...(base||{year:2000,month:1,day:1,yearKnown:false,dateKnown:false}),...setting},reason:'player_time_override'};
 // A report or hypothetical about past events does not reset the present.
 const hypothetical=/(?:如果|假設|假如|回憶|回想|想起|夢裡|夢見|聽說)/u.test(text.slice(0,36));
 if(!hypothetical){
   const unquoted=text.replace(/「[^」]*」|『[^』]*』|“[^”]*”|"[^"\n]*"/gu,' ');
  // A player explicitly setting the PRESENT fictional date/time in Chinese
  // takes precedence over any saved clock. Mere historical mentions do not.
  const chineseDateTime=unquoted.match(/(?:^|[\s，。；;（(])(?:現在(?:是|在|的時間(?:是|為)?)?|目前(?:是|在|時間(?:是|為)?)?|此刻(?:是|在)?|故事時間(?:設定為|改成|是|為)?|時間(?:設定為|改成|跳到|是|為)|今天(?:是)?|日期時間(?:設定為|是|為)?)\s*[：:]?\s*(\d{4})\s*年\s*(\d{1,2})\s*月\s*(\d{1,2})\s*[日號]\s*(?:(上午|早上|下午|晚上|凌晨|中午|傍晚)\s*)?(\d{1,2})\s*(?:[:：點時])\s*(\d{1,2})(?:\s*分)?/u);
  if(chineseDateTime){
   let hour=Number(chineseDateTime[5]);
   const period=chineseDateTime[4]||'';
   if(['下午','晚上','傍晚'].includes(period)&&hour<12)hour+=12;
   if(['凌晨','上午','早上'].includes(period)&&hour===12)hour=0;
   const explicit=normalize({year:Number(chineseDateTime[1]),month:Number(chineseDateTime[2]),
    day:Number(chineseDateTime[3]),hour,minute:Number(chineseDateTime[6]),
    yearKnown:true,dateKnown:true});
   if(explicit)return {clock:explicit,reason:'player_absolute_chinese'};
  }
  const date=unquoted.match(/(?:^|[\n。；;（(])\s*(?:(?:(?:故事時間|劇情時間|時間|日期時間|日期)\s*(?:設定為|設定成|改成|改為|跳到|跳至|是|為)?|現在(?:是|時間)|目前(?:是|時間)|今天(?:是)?)\s*[:：]?\s*)?(?:(\d{4})[\/.-])?(\d{1,2})[\/.-](\d{1,2})(?:\s*(?:日|號))?\s+(?:(上午|早上|下午|晚上|凌晨|中午|傍晚)\s*)?(\d{1,2})(?:[:：](\d{2})|[點時](\d{1,2})?)(?=\s*(?:$|[，,。；;）)]))/u);
  if(date){let h=Number(date[5]);const mer=date[4]||'';if(['下午','晚上','傍晚'].includes(mer)&&h<12)h+=12;if(['凌晨','上午','早上'].includes(mer)&&h===12)h=0;let y=date[1]?Number(date[1]):base?.year||2000;const m=Number(date[2]),day=Number(date[3]),minute=Number(date[6]||date[7]||0);const explicit=normalize({year:y,month:m,day,hour:h,minute,yearKnown:Boolean(date[1])||Boolean(base?.yearKnown),dateKnown:true});if(explicit)return {clock:explicit,reason:'player_absolute'};}
  const time=unquoted.match(/(?:^|[\n。；;（(])\s*(?:(?:現在|目前|當前)(?:的)?時間\s*(?:是|為)?\s*|(?:故事|劇情)?時間\s*[:：]\s*|(?:故事|劇情)?時間\s*(?:改成|跳到|來到)\s*)(?:(早上|上午|下午|晚上|凌晨|中午|傍晚)\s*)?(\d{1,2})(?:[:：](\d{2})|[點時](\d{1,2})?)(?=\s*(?:$|[，,。；;）)]))/u);
  if(time){let h=Number(time[2]);const mer=time[1]||'';if(['下午','晚上','傍晚'].includes(mer)&&h<12)h+=12;if(['凌晨','早上','上午'].includes(mer)&&h===12)h=0;if(h<24&&Number(time[3]||time[4]||0)<60){const seed=base||{year:2000,month:1,day:1,yearKnown:false,dateKnown:false};return {clock:{...seed,hour:h,minute:Number(time[3]||time[4]||0)},reason:'player_time_override'};}}
  if(base){
   const ancientTarget=explicitPlayerAncientTime(text);
   if(ancientTarget && !ancientTarget.day && !ancientTarget.month && !ancientTarget.year){
     const desired=ancientTargetMinutes(ancientTarget);
     if(desired!==null){const clock=ancientTarget.forward
       ? addMinutes(base,ancientTimeDelta(base,ancientTarget))
       : {...base,hour:Math.floor(desired/60),minute:desired%60};
       return {clock,reason:'player_ancient_time'};}
   }
   const nextDay=explicitNextDayTransition(text);
   if(nextDay){const next=addMinutes(base,1440);return {clock:{...next,...nextDayHM(nextDay,base,options.defaultNextDayMorning===true)},reason:'player_next_day'};}
   const cut=relativeSceneCut(text);
   if(cut)return {clock:applyRelativeClock(base,cut),reason:cut.months?'player_elapsed_months':'player_scene_cut'};
   const daypart=explicitDaypartTransition(text);
   if(daypart)return {clock:addMinutes(base,forwardDaypartDelta(base,daypart)),reason:'player_daypart'};
   const sceneElapsed=explicitSceneElapsedMinutes(text);
   if(sceneElapsed!==null)return {clock:addMinutes(base,sceneElapsed),reason:'player_elapsed_natural_language'};
   const ancientElapsed=explicitAncientElapsed(text);
   if(ancientElapsed!==null)return {clock:addMinutes(base,ancientElapsed),reason:'player_elapsed_ancient'};
  }
 }
 if(!base)return {clock:null,reason:'unknown'};
 const requested=Number(advanceMinutes);
 const safe=Number.isFinite(requested)?Math.min(Math.max(5,Math.min(120,Math.trunc(maxNaturalMinutes))),Math.max(1,Math.trunc(requested))):3;
 return {clock:addMinutes(base,safe),reason:'normal_turn'};
}
// Choose a stable, fictional start date independently for each room.
// The room ID is randomly generated by Firebase; hashing it makes the initial
// selection repeatable across retries/concurrent requests before Firestore saves.
// Never use wall-clock dates, and never treat a bare year in world lore as an
// instruction to set the story calendar.
function creatorInitialCalendar(world={}) {
 const template=String(world.customOutputFormat||'').slice(0,16000);
 const explicitSources=[String(world.timeSystem||''),String(world.calendarSystem||''),
  String(world.timeFormat||'')];
 // An era consisting of just a year is an explicit calendar setting.
 const eraText=String(world.era||'').trim();
 const eraYear=eraText.match(/^(?:(?:西元|公元)\s*)?((?:1[6-9]|20|21)\d{2})\s*年?$/u);
 const relevant=template.split(/\r?\n/u).filter(line=>
  /(?:^|[：:\s])(?:起始(?:日期|時間|年份|年分)|故事(?:起始|開始)(?:日期|時間|年份|年分)?|日期|年月日|故事日期|📅|📆|🗓️)/u.test(line)
  || /(?:從|自|始於|設定為|起始於|開始於)\s*\d{4}\s*年/u.test(line));
 const creatorSettingLines=String(world.worldSetting||'').slice(0,5000).split(/\r?\n/u)
  .filter(line => /(?:故事|劇情|世界|時代|背景|開局|起始|開始|設定)/u.test(line) &&
    /(?:起始|開始|始於|設定於|設定在|發生於|發生在|從\s*\d{4}\s*年|西元\s*\d{4}\s*年)/u.test(line));
 const lines=[...explicitSources,...relevant,...creatorSettingLines];
 const exactDate=/(?:^|[^\d])((?:1[6-9]|20|21)\d{2})\s*(?:年\s*(\d{1,2})\s*月\s*(\d{1,2})\s*[日號]?|[\/.-](\d{1,2})[\/.-](\d{1,2}))(?!\d)/u;
 const explicitYear=/(?:起始(?:年份|年分|日期|時間)|故事(?:起始|開始)(?:於|在|年份|年分|日期|時間)?|開始於|始於|從|自|設定為|日期\s*[:：]|📅\s*[:：])[^\n\d]{0,24}((?:1[6-9]|20|21)\d{2})\s*年/u;
 for (const line of lines) {
  const match=line.match(exactDate);
  if(match){
   const year=Number(match[1]),month=Number(match[2]||match[4]),day=Number(match[3]||match[5]);
   if(dateOk(year,month,day))return {year,month,day};
  }
  const y=line.match(explicitYear);
  if(y)return {year:Number(y[1])};
  const startYear=line.match(/((?:1[6-9]|20|21)\d{2})\s*年\s*(?:開始|開局|起始|作為故事起點)/u);
  if(startYear)return {year:Number(startYear[1])};
  // Accept an explicitly labelled current story setting, not incidental history.
  const settingYear=line.match(/(?:故事|劇情|世界)(?:\s*(?:背景|時間|年代|年份|起點))?\s*(?:設定|發生)\s*(?:在|於)\s*((?:1[6-9]|20|21)\d{2})\s*年/u);
  if(settingYear)return {year:Number(settingYear[1])};
 }
 return eraYear ? {year:Number(eraYear[1])} : {};
}
function initialStoryClock(world={},roomId='',previous=null) {
 const prior=normalize(previous);
 // Existing confirmed story date wins even if creator settings have changed.
 if(prior?.dateKnown)return prior;
 const chosen=creatorInitialCalendar(world);
 const crypto=require('node:crypto');
 const digest=crypto.createHash('sha256').update('fictional-world-date-v10:'+String(roomId)).digest();
 const seededYear=2000+digest.readUInt32BE(0)%50; // 2000-2049, not the device date.
 const year=chosen.year||(prior?.yearKnown ? prior.year : seededYear);
 const month=chosen.month||1+digest.readUInt16BE(4)%12;
 const daysInMonth=new Date(Date.UTC(year,month,0)).getUTCDate();
 const day=chosen.day||1+digest.readUInt16BE(6)%daysInMonth;
 const hour=prior?.hour??8,minute=prior?.minute??0;
 return normalize({year,month,day,hour,minute,yearKnown:true,dateKnown:true});
}

// Restore only an explicitly displayed clock from a creator status field.
// The internal 2000-01-01 below is arithmetic-only when the creator supplied
// a clock time without a date: dateKnown=false prevents displaying that date.
function parseStatusClock(status) {
 const lines=String(status||'').replace(/\r\n?/g,'\n').split('\n');
 for(const line of lines) {
  const m=line.match(/^\s*(?:(?:[\p{Extended_Pictographic}\u2600-\u27BF]\uFE0F?\s*)?(?:時間|時刻|故事時間|目前時間|現在時間|日期時間|📅|📆|🗓️?|⏰|🕒)\s*[:：])\s*(.+)$/u);
  if(!m)continue;
  const value=m[1].trim();
  if(/第[零〇一二兩三四五六七八九十百千\d]+[日天]/u.test(value))continue;
  const match=value.match(/^(?:(?:(\d{4})[\/.-])?(\d{1,2})[\/.-](\d{1,2})\s+)?([01]?\d|2[0-3])[:：]([0-5]\d)(?!\d)/u);
  if(!match)continue;
  const dated=Boolean(match[2]);
  const year=match[1]?Number(match[1]):2000;
  const clock=normalize({year,month:dated?Number(match[2]):1,day:dated?Number(match[3]):1,
    hour:Number(match[4]),minute:Number(match[5]),yearKnown:Boolean(match[1]),dateKnown:dated});
  if(clock)return clock;
 }
 return null;
}

// Internal clock remains Gregorian-like arithmetic; display labels follow fictional world conventions.
// Ancient lunar calendars / reign years are NOT inferred from these internal month/day values.
const BRANCHES = ['子','丑','寅','卯','辰','巳','午','未','申','酉','戌','亥'];
// Creator time instructions are data. Recognise only a small, verifiable grammar;
// never execute arbitrary prose from a status template as a program or command.
function creatorTimePolicy(world={}) {
 const template=String(world.customOutputFormat||'').slice(0,6000);
 const source=[String(world.timeSystem||''),String(world.timeFormat||''),String(world.calendarSystem||''),template].join('\n');
 const rows=source.split(/\r?\n/).filter(row=>/(?:時間|時辰|紀時|計時|曆法|每回合|每輪|劇情推進)/u.test(row)).slice(0,25).map(row=>row.slice(0,200));
 const spec=rows.join('\n');
 let style=null;
 if(/(?:十二時辰|古代時辰|子丑寅卯|時辰制|以時辰(?:表示|顯示|記錄|推進)|使用時辰)/u.test(spec))style='ancient';
 else if(/(?:24\s*小時制|二十四小時制|24h|現代時間|數位時間)/iu.test(spec))style='modern';
 // Unambiguous per-reply durations only. Describing a '時辰制' does NOT imply a two-hour jump.
 let fixedMinutes=null;
 const duration=spec.match(/(?:每(?:一)?(?:回合|輪|次(?:對話|回覆)?)|每次(?:對話|回覆))\s*(?:自然)?(?:推進|經過|增加|流逝|過去|為|約)?\s*(\d{1,3})\s*(分鐘|分|小時|個小時|刻鐘|刻)(?![\p{Script=Han}\d])/u);
 if(duration){const n=Number(duration[1]);const multiplier=/(小時)/u.test(duration[2])?60:/(刻)/u.test(duration[2])?15:1;const mins=n*multiplier;if(mins>=1&&mins<=120)fixedMinutes=mins;}
 else if(/每(?:一)?(?:回合|輪|次對話|次回覆)\s*(?:推進|經過|增加|流逝|過去)\s*(?:一個)?時辰/u.test(spec))fixedMinutes=120;
 else if(/每(?:一)?(?:回合|輪|次對話|次回覆)\s*(?:推進|經過|增加|流逝|過去)\s*一刻鐘/u.test(spec))fixedMinutes=15;
 return {style,fixedMinutes,hasTimeInstructions:rows.length>0};
}
function advanceForWorld(world={},requested=3){
 const fixed=creatorTimePolicy(world).fixedMinutes;
 if(fixed!==null)return fixed;
 const value=Number(requested);
 return Number.isFinite(value)?Math.max(1,Math.min(5,Math.trunc(value))):3;
}
function detectTimeStyle(world={}) {
 const creator=creatorTimePolicy(world).style;
 if(creator)return creator;
 if(authoredClockRows(world.customOutputFormat,world.customOutputFormat).some(r=>/[子丑寅卯辰巳午未申酉戌亥]時/u.test(r.body)))return 'ancient';
 const explicit=String(world.timeSystem || world.timeFormat || world.calendarSystem || '').trim().toLowerCase();
 if (/^(modern|24h|digital|western)$/.test(explicit) || /(?:西元|24小時制|二十四小時制)/u.test(explicit)) return 'modern';
 if (/^(ancient|shichen|traditional|chinese_ancient)$/.test(explicit) || /(?:十二時辰|古代時辰|傳統時辰)/u.test(explicit)) return 'ancient';
 // Only use explicit era and calendar descriptors, never NPC dialogue or player history.
 const era=String(world.era||'').slice(0,180);
 const setting=String(world.worldSetting||'').slice(0,1200);
 const raw=(era+'\n'+setting).toLowerCase();
 if (/(?:明朝|明代|清朝|清代|唐朝|唐代|宋朝|宋代|漢朝|漢代|元朝|元代|隋朝|隋代|秦朝|秦代|晉朝|晉代|三國|戰國|春秋|古代中國|古風|古裝|武俠|仙俠|修仙|古代王朝|架空古代)/u.test(raw)) return 'ancient';
 return 'modern';
}
function branchOfHour(hour) {return BRANCHES[Math.floor(((hour+1)%24)/2)];}
function displayTime(clock, world={}) {
 const c=normalize(clock);if(!c)return '尚未確認';
 if(detectTimeStyle(world)!=='ancient')return label(c);
 // Do not pretend that a numeric Gregorian month/day is a historical lunar date.
 // Show the known day in neutral numeric form if known; otherwise only the branch hour.
 const prefix=c.dateKnown ? `${c.yearKnown?c.year+'/':''}${PAD(c.month)}/${PAD(c.day)} ` : '';
 return `${prefix}${branchOfHour(c.hour)}時`;
}
function timePresentationDirective(world={}) {
 const policy=creatorTimePolicy(world);
 const pacing=policy.fixedMinutes===null ? '每輪一般對話自然經過一至五分鐘；實際經過時間以情節為準。' : `創作者明訂每回合推進 ${policy.fixedMinutes} 分鐘；玩家明確指定跳時時以玩家為準。`;
 if(detectTimeStyle(world)==='ancient') return pacing+' '+ '【世界紀時】此世界採古代時辰表達。NPC 自然使用子丑寅卯辰巳午未申酉戌亥時，避免現代數位鐘說法。後端以 24 小時精度保存事件先後；同一時辰內的短暫經過無須變更顯示。未指定陰曆/年號時，禁止把內部公曆月日當成農曆或虛構明朝年號。若創作者明訂不同曆法，以其世界觀為先，但勿自造日期換算。';
 return pacing+' '+'【世界紀時】此世界使用現代時間表達（24 小時制）；以故事內時間為準，不使用現實手機時間。若世界設定明示其他紀時方式，人物台詞依世界設定自然表達。';
}
function enforceStatusTime(status,clock,world={}){const c=normalize(clock);if(!c)return String(status||'');const time=displayTime(c,world);return String(status||'').replace(/(^|\n)(\s*(?:時間|日期時間|故事時間|當前時間|目前時間)\s*[:：]\s*)[^\n]*/gu,(_,lead,prefix)=>lead+prefix+time);}

// Fictional day number (e.g. "第三日，07:20") is deliberately separate
// from the Gregorian-based storyClock, so fictional calendars are not converted.
const HAN_DIGITS = {'零':0,'〇':0,'一':1,'二':2,'兩':2,'三':3,'四':4,'五':5,'六':6,'七':7,'八':8,'九':9};
function parseDayNumber(value) {
 const raw=String(value||'').trim();
 if (/^\d{1,4}$/u.test(raw)) return Number(raw);
 if (!/^[零〇一二兩三四五六七八九十百千]+$/u.test(raw)) return null;
 let total=0, digit=0;
 for (const c of raw) {
  if (Object.prototype.hasOwnProperty.call(HAN_DIGITS,c)) digit=HAN_DIGITS[c];
  else { const unit=c==='十'?10:c==='百'?100:1000; total+=(digit||1)*unit; digit=0; }
 }
 return total+digit;
}
function chineseDay(n) {
 if(n<=10)return ['','一','二','三','四','五','六','七','八','九','十'][n];
 if(n<20)return '十'+(n===10?'':['','一','二','三','四','五','六','七','八','九'][n%10]);
 if(n<100)return ['','一','二','三','四','五','六','七','八','九'][Math.floor(n/10)]+'十'+(n%10?['','一','二','三','四','五','六','七','八','九'][n%10]:'');
 return String(n);
}
function normalizeFictionalClock(value) {
 if(!value || typeof value!=='object')return null;
 const day=Number(value.day),hour=Number(value.hour),minute=Number(value.minute);
 if(!Number.isInteger(day)||day<1||day>9999||!Number.isInteger(hour)||hour<0||hour>23||!Number.isInteger(minute)||minute<0||minute>59)return null;
 return {day,hour,minute};
}
function parseFictionalTime(value) {
 const text=String(value||'');
 // Parse a status value, not free-form prose. The label is validated by status_template.
 const m=text.match(/第\s*([零〇一二兩三四五六七八九十百千\d]{1,8})\s*[日天]\s*[,，、・·\s]*([01]?\d|2[0-3])\s*[:：]\s*([0-5]\d)/u);
 if(!m)return null;
 return normalizeFictionalClock({day:parseDayNumber(m[1]),hour:Number(m[2]),minute:Number(m[3])});
}
// Bootstrap a fictional daypart only when an explicit creator-status calendar
// row supplies both the fictional day and a named time-of-day. These defaults
// are game conventions, not inferred historical/real-world timestamps.
const FICTIONAL_DAYPART_START = Object.freeze({
  '凌晨':[3,0], '清晨':[6,0], '早上':[9,0], '上午':[9,0],
  '中午':[12,0], '下午':[15,0], '傍晚':[18,0], '晚上':[20,0], '半夜':[0,0],
});
function parseFictionalDaypart(value) {
  const source=String(value||'').trim();
  const match=source.match(/^第\s*([零〇一二兩三四五六七八九十百千\d]{1,8})\s*[日天]\s*[,，、・·\s]*(凌晨|清晨|早上|上午|中午|下午|傍晚|晚上|半夜)(?=$|[。．!！\s｜|])/u);
  if(!match)return null;
  const hm=FICTIONAL_DAYPART_START[match[2]];
  return normalizeFictionalClock({day:parseDayNumber(match[1]),hour:hm[0],minute:hm[1]});
}
// Limit fictional bootstrap to explicit 📅 calendar rows, never narration or
// random occurrences of 'morning' in dialogue or an author's instructions.
function parseFictionalStatusAnchor(status) {
  for(const line of String(status||'').replace(/\r\n?/gu,'\n').split('\n')) {
    const match=line.match(/^\s*(?:[\p{Extended_Pictographic}\uFE0F]+\s*)?(?:日期|故事日期|時間|故事時間|日期時間|時辰|Day|Date|Time|📅|📆|🗓️?)\s*[:：]\s*([^\n]*)$/iu);
    if(!match)continue;
    const value=match[1].split(/[｜|]/u)[0].trim();
    const exact=parseFictionalTime(value);
    if(exact)return {clock:exact,source:'explicit_time'};
    const branch=value.match(/^第\s*([零〇一二兩三四五六七八九十百千\d]{1,8})\s*[日天][,，、・·\s]*([子丑寅卯辰巳午未申酉戌亥])時/u);
    if(branch){const c=normalizeFictionalClock({day:parseDayNumber(branch[1]),hour:Math.floor(ancientTargetMinutes({branch:branch[2],quarter:value.match(/[子丑寅卯辰巳午未申酉戌亥]時\s*([一二三四五六七八]刻)/u)?.[1]||''})/60),minute:ancientTargetMinutes({branch:branch[2],quarter:value.match(/[子丑寅卯辰巳午未申酉戌亥]時\s*([一二三四五六七八]刻)/u)?.[1]||''})%60});if(c)return {clock:c,source:'branch_day'};}
    const en=value.match(/^Day\s+(\d{1,4})[\s,・·-]+([01]?\d|2[0-3])[:：]([0-5]\d)/iu);
    if(en){const c=normalizeFictionalClock({day:Number(en[1]),hour:Number(en[2]),minute:Number(en[3])});if(c)return {clock:c,source:'english_day'};}
    const part=parseFictionalDaypart(value);
    if(part)return {clock:part,source:'daypart_default'};
  }
  return null;
}
function addFictionalMinutes(clock,minutes) {
 const base=normalizeFictionalClock(clock);if(!base)return null;
 const next=(base.day-1)*1440+base.hour*60+base.minute+Math.max(0,Math.trunc(minutes));
 return {day:Math.floor(next/1440)+1,hour:Math.floor((next%1440)/60),minute:next%60};
}
function displayFictionalClock(clock,world={}) {
 const c=normalizeFictionalClock(clock);if(!c)return '';
 return `第${chineseDay(c.day)}日，${detectTimeStyle(world)==='ancient'?branchOfHour(c.hour)+'時':PAD(c.hour)+':'+PAD(c.minute)}`;
}
function resolveFictionalClockNative(previous,player,minutes=3,options={}) {
 const base=normalizeFictionalClock(previous);if(!base)return null;
 const input=String(player||'');
 const setting=explicitPlayerClockSetting(input);
 if(setting)return {...base,...setting};
 const ancientTarget=explicitPlayerAncientTime(input);
 if(ancientTarget && !ancientTarget.day && !ancientTarget.month && !ancientTarget.year){
   const desired=ancientTargetMinutes(ancientTarget);
   if(desired!==null)return ancientTarget.forward
     ? addFictionalMinutes(base,ancientTimeDelta(base,ancientTarget))
     : {...base,hour:Math.floor(desired/60),minute:desired%60};
 }
 const nextDay=explicitNextDayTransition(input);
 if(nextDay) return {...addFictionalMinutes(base,1440),...nextDayHM(nextDay,base,options.defaultNextDayMorning===true)};
 const cut=relativeSceneCut(input);
 if(cut && !cut.months){const next=addFictionalMinutes(base,cut.minutes);return cut.period?{...next,...nextDayHM({period:cut.period,hour:null},next)}:next;}
 const daypart=explicitDaypartTransition(input);
 if(daypart)return addFictionalMinutes(base,forwardDaypartDelta(base,daypart));
 const sceneElapsed=explicitSceneElapsedMinutes(input);
 if(sceneElapsed!==null)return addFictionalMinutes(base,sceneElapsed);
 const ancientElapsed=explicitAncientElapsed(input);
 if(ancientElapsed!==null)return addFictionalMinutes(base,ancientElapsed);
 // Only an explicit instruction may override the present time.
 const unquoted=input.replace(/「[^」]*」|『[^』]*』|“[^”]*”|"[^"\n]*"/gu,' ');
 const explicit=parseFictionalTime(unquoted.match(/(?:^|[\n。；;（(])\s*(?:現在|目前|故事時間|時間設定|時間改成|時間跳到)[^。\n]{0,60}/u)?.[0]||'');
 if(explicit)return explicit;
 const local=unquoted.match(/(?:^|[\n。；;（(])\s*(?:現在(?:的)?時間(?:是|為)?|時間(?:改成|跳到|來到|設定為))\s*([01]?\d|2[0-3])\s*[:：]\s*([0-5]\d)(?=\s*(?:$|[，,。；;）)]))/u);
 if(local)return {...base,hour:Number(local[1]),minute:Number(local[2])};
 return addFictionalMinutes(base,Math.max(1,Math.min(120,Number.isFinite(Number(minutes))?Math.trunc(Number(minutes)):3)));
}



// Unlike generic word spotting, accept an explicit present-time/scene command.
// Mentions of past/future/hypothetical dates are not authorizations to rewrite
// the current story calendar.
function isExplicitCreatorCalendarTransition(message) {
  const input=String(message||'').trim().slice(0,1500);
  if(!input || /^(?:如果|假如|假設|回憶|回想|曾經|聽說|夢見|夢裡)/u.test(input))return false;
  if(explicitPlayerClockSetting(input)||explicitPlayerAncientTime(input)||explicitNextDayTransition(input)||explicitDaypartTransition(input)||relativeSceneCut(input)||explicitAncientElapsed(input)!==null)return true;
  if(explicitSceneElapsedMinutes(input)!==null||universalTime.sceneDirective(input))return true;
  return /(?:^|[\n。！？!?；;])\s*[（(]?\s*(?:時間|故事時間|日期|故事日期|劇情|場景|畫面)\s*(?:改成|設定為|設定成|跳到|跳至|推進到|來到|切到|進入)\s*[^\n。！？!?；;]{1,80}/u.test(input) ||
    /(?:^|[\n。！？!?；;])\s*[（(]?\s*(?:過了|經過|時間過了|時間推進)\s*\d{1,3}\s*(?:分鐘|分|小時|個小時|天|日)/u.test(input);
}

// V10: Treat a player's explicit present-time declaration as an authoritative
// creator-calendar override, not merely a prompt hint. A question ("現在幾點？")
// and an old/hypothetical date are NOT instructions to set a clock.
function explicitPlayerAncientTime(message) {
  const text=String(message||'').trim().slice(0,2500);
  if(!text || /^(?:[（(]\s*)?(?:如果|假如|假設|回憶|回想|曾經|聽說|夢見|夢裡|打算|計畫|預計|希望|約好|等到|等著)/u.test(text))return null;
  // Ignore dialogue quotes without joining unrelated text across them. Questions,
  // appointments, future plans and recollections must not become time overrides.
  const unquoted=text.replace(/「[^」]*」|『[^』]*』|“[^”]*”|"[^"\n]*"/gu,'\n');
  const clauses=unquoted.split(/[\n。！!；;]+/u);
  const candidates=[];
  const branchOnly=/^(?:(?:(?:故事時間|劇情時間|時間|時辰)\s*[:：]?\s*(?:設定(?:為|成)?|改成|改為|跳到|跳至|推進到|來到|已到|到了|到|是|為)?|(?:現在|目前|此刻|現下|眼下|如今|當下|此時)(?:的)?(?:故事時間|時間|時辰)?\s*(?:已經|已|剛剛|剛)?\s*(?:是|為|到(?:了)?|至)?|(?:不知不覺\s*)?(?:已經|已|剛剛|剛)?\s*(?:到了|到|已至|來到|進入)|(?:不知不覺\s*)?(?:已經|已)\s*是)\s*[:：]?\s*)?([子丑寅卯辰巳午未申酉戌亥])\s*時\s*([一二三四五六七八]刻)?\s*(?:了)?$/u;
  const startCounting=/^(?:故事時間|劇情時間|時間|時辰)\s*[:：]?\s*(?:是|為|從|由|自)?\s*([子丑寅卯辰巳午未申酉戌亥])\s*時\s*([一二三四五六七八]刻)?\s*(?:開始(?:計算|計時|算起)?|起算|算起)\s*(?:了)?$/u;
  for(const clause of clauses){
    const trimmed=clause.trim();
    if(!trimmed)continue;
    // A complete leading stage direction is independent of the dialogue
    // after its closing parenthesis, even without a newline. Do not interpret
    // a question about the stage direction as a time setter.
    const wrapped=trimmed.match(/^[（(]\s*([^（）()\n]+)[）)]/u);
    const tail=wrapped?trimmed.slice(wrapped[0].length).trim():'';
    const standalone=wrapped && !/^[？?]|^(?:嗎|呢|是否|對嗎|可以嗎|是不是)/u.test(tail)
      ? wrapped[1].trim() : trimmed.replace(/^[（(]\s*/u,'').replace(/\s*[）)]$/u,'').trim();
    if(/[？?]/u.test(standalone))continue;
    let clean=standalone;
    let match=clean.match(branchOnly)||clean.match(startCounting);
    // A comma followed by a scene action is allowed only for an explicit
    // time setter, never a bare branch mentioned in ordinary dialogue.
    if(!match){
      const first=clean.split(/[，,]/u)[0].trim();
      if(/^(?:(?:故事時間|劇情時間|時間|時辰)\s*(?:[:：]|是|為|從|由|自|設定|改成|改為|跳到|跳至|推進到)|(?:現在|目前|此刻|現下|眼下|如今|當下|此時)(?:的)?(?:故事時間|時間|時辰)?\s*(?:已經|已|剛剛|剛)?\s*(?:是|為|到了|已到|到))/u.test(first) &&
        !/(?:嗎|是否|對不對|是不是)/u.test(clean)){
        match=first.match(startCounting)||first.match(branchOnly);
        if(match)clean=first;
      }
    }
    if(match)candidates.push({branch:match[1],quarter:match[2]||'',day:'',month:'',year:'',
      forward:!/(?:設定|改成|改為)/u.test(clean)});
  }
  if(candidates.length===1)return candidates[0];
  if(candidates.length>1)return null;
  // Retain explicit dated creator-calendar instructions. Require a present
  // setter, not an incidental reference inside dialogue or a future question.
  const lines=unquoted.split(/[\n。！!；;]/u).map(x=>x.trim()).filter(x=>!/[？?]/u.test(x));
  const cue=/(?:現在(?:的)?(?:故事)?(?:時間|時辰|日期)?|目前(?:的)?(?:故事)?(?:時間|時辰|日期)?|此刻|今日|今天|故事時間|故事日期|劇情時間|時間|時辰|日期)\s*(?:是|為|已是|設定為|設定成|改成|改為|跳到|跳至|推進到|來到|到|已到)/u;
  const branch=/(?:([子丑寅卯辰巳午未申酉戌亥])時\s*([一二三四五六七八]刻)?)/u;
  const day=/([零〇一二兩三四五六七八九十廿卅初\d]{1,4})\s*(?:日|號)?\s*(?:[・·，,、\s-]+)?(?=[子丑寅卯辰巳午未申酉戌亥]時)/u;
  for(const line of lines){
    if(!cue.test(line)||/(?:如果|假如|假設|回憶|回想|曾經|夢裡|夢見|昨夜的|昨天的|約好|打算|計畫|預計|等到|希望|明天|今晚|明晚|嗎|是否)/u.test(line))continue;
    const time=line.match(branch);
    if(!time)continue;
    const suffix=line.slice(line.indexOf(time[0])-22,time.index).replace(/^.*?(?:是|為|到|改成|設定為)/u,'');
    const dayMatch=line.match(/月\s*([零〇一二兩三四五六七八九十廿卅初\d]{1,4})\s*(?:日|號)?\s*[・·，,、\s-]*[子丑寅卯辰巳午未申酉戌亥]時/u) || suffix.match(day);
    const monthMatch=line.match(/([零〇一二兩三四五六七八九十\d]{1,4})月/u);
    const yearMatch=line.match(/([\p{Script=Han}]{1,12}[零〇一二兩三四五六七八九十百千\d]{1,8}年)/u);
    if(!dayMatch && !monthMatch && !yearMatch)continue;
    return {branch:time[1],quarter:time[2]||'',day:dayMatch?.[1]||'',month:monthMatch?.[1]||'',year:yearMatch?.[1]||''};
  }
  return null;
}

function reconcileExplicitPlayerAncientTime(template,status,previous,message,options={}){
  const current=String(status||''), prior=String(previous||'');
  if(options.regenerate || !current.trim() || !prior.trim() ||
      !/(?:時辰|時刻|故事時間|時間)/u.test(String(template||'')))return current;
  const target=explicitPlayerAncientTime(message);
  if(!target)return current;
  const label=/^\s*([^\n：:]{1,55})[：:]\s*(.*)$/u;
  const dateTime=/([\p{Script=Han}]{1,12}[零〇一二兩三四五六七八九十百千\d]{1,8}年\s*[・·，,、\s-]*)([零〇一二兩三四五六七八九十廿卅初\d]{1,4})(月\s*[・·，,、\s-]*)([零〇一二兩三四五六七八九十廿卅初\d]{1,4})(日?\s*[・·，,、\s-]*)([子丑寅卯辰巳午未申酉戌亥])時\s*([一二三四五六七八]刻)?/u;
  const previousRows=new Map(prior.split(/\r?\n/u).map(line=>line.match(label))
    .filter(x=>x&&/(?:時辰|時刻|故事時間|時間)/u.test(x[1])).map(x=>[x[1].trim(),x[2]]));
  return current.split(/\r?\n/u).map(line=>{
    const m=line.match(label);
    if(!m || !/(?:時辰|時刻|故事時間|時間)/u.test(m[1]))return line;
    const prev=previousRows.get(m[1].trim());
    const old=prev?.match(dateTime), now=m[2].match(dateTime);
    if(!old || !now)return line; // preserve unknown calendars and creator formats
    // A time-only instruction changes only the branch; never invent a new day.
    // A full explicit month/day command can set that day, without Gregorian math.
    const year=target.year || old[1].trim().replace(/[・·，,、\s-]+$/u,'');
    const month=target.month || old[2];
    const day=target.day || old[4];
    const revised=year+old[1].slice(old[1].lastIndexOf('年')+1)+month+old[3]+day+old[5]+target.branch+'時'+target.quarter;
    return line.replace(now[0],revised);
  }).join('\n');
}

// Keep unknown creator calendars stable from the last committed status.
// A Gregorian arithmetic clock cannot calculate alien cycles, Roman eras or
// arbitrary author-defined dates. This guard never inserts a field, alters
// a known 24-hour clock, nor interprets creator prose as executable rules.
function preserveOpaqueCreatorCalendar(template, generated, previous, options={}) {
  const current=String(generated||'');
  if(!current.trim() || !String(previous||'').trim()) return current;
  // A deliberate player time jump may change a custom calendar. We cannot
  // validate its math, so don't override it with a stale prior date.
  if(options.explicitTransition===true && options.regenerate!==true) return current;
  const row=/^\s*([^\n：:]{1,55})[：:]\s*(.*)$/u;
  const calendarLabel=/(?:日期|年月|年分|年份|時間|時辰|曆|紀年|週期|周期|時段|星際日|星日|stardate|calendar|date|time|cycle)/iu;
  const labelOf=line=>line.match(row)?.[1]?.trim()||'';
  const authored=new Set(String(template||'').replace(/\r\n?/g,'\n').split('\n')
    .map(labelOf).filter(x=>calendarLabel.test(x)));
  if(!authored.size) return current;
  const bodyHead=value=>String(value||'').split(/[｜|]/u)[0].trim();
  const standard=value=>{
    const v=bodyHead(value);
    return /^(?:(?:\d{4}[\/.\-])?\d{1,2}[\/.\-]\d{1,2}\s+)?(?:[01]?\d|2[0-3])[:：][0-5]\d$/u.test(v) ||
      /^第\s*[零〇一二兩三四五六七八九十百千\d]+[日天][，,、\s]+(?:[01]?\d|2[0-3])[:：][0-5]\d$/u.test(v);
  };
  // Require strong date/cycle syntax; e.g. 「晚上」「亥時」 alone is an ordinary
  // time-of-day, not an opaque calendar requiring a whole-row freeze.
  const opaque=value=>{
    const v=bodyHead(value);
    return !standard(v) && v.length<=200 && (
      /(?:星曆|星歷|星際曆|星紀|紀元|紀年|週期|周期|星日|恆星日|羅馬曆|羅馬紀|帝國曆|曆年|stardate|galactic\s+(?:date|cycle)|sol\s*\d)/iu.test(v) ||
      /(?:[零〇一二兩三四五六七八九十百千\dIVXLCDM]{1,12})\s*(?:年|月|日|週|周|季|紀)[^\n]{0,75}(?:第\s*[零〇一二兩三四五六七八九十百千\dIVXLCDM]+|[零〇一二兩三四五六七八九十百千\dIVXLCDM]{1,12}\s*(?:日|時段|週期|周期))/iu.test(v)
    );
  };
  const oldRows=new Map();
  for(const line of String(previous).replace(/\r\n?/g,'\n').split('\n')) {
    const m=line.match(row);if(!m)continue;
    const label=m[1].trim(),head=bodyHead(m[2]);
    if(authored.has(label) && !oldRows.has(label) && opaque(head)) oldRows.set(label,head);
  }
  if(!oldRows.size)return current;
  return current.replace(/\r\n?/g,'\n').split('\n').map(line=>{
    const m=line.match(row);if(!m)return line;
    const label=m[1].trim();
    if(!oldRows.has(label))return line;
    const split=m[2].match(/^([^｜|]*)([｜|].*)?$/u);
    if(!split || !opaque(split[1]))return line;
    // Keep exact current field prefix and any separately-authored compound tail.
    const valueStart=line.indexOf(m[2]);
    return line.slice(0,valueStart)+oldRows.get(label)+(split[2]||'');
  }).join('\n');
}


// An author may use a standalone, colon-free calendar field such as
// ⏳2041/11/01 13:10.  The existing creator-calendar guard handles labelled
// rows but cannot see this format. Protect only an author-owned ⏳ row and
// never change locations, thoughts, other characters' plans, or hidden fields.
function protectHourglassStoryDate(template, generated, previous, options={}) {
  const current=String(generated||'');
  const prior=String(previous||'');
  if(!current.trim() || !prior.trim() || !/^\s*⏳/mu.test(String(template||'')))return current;
  // Date and time must be fully specified, at the start of an explicit ⏳ row.
  const pattern=/^(\s*⏳\s*[:：]?\s*)(\d{4})([\/.-])(\d{1,2})\3(\d{1,2})(\s+)([01]?\d|2[0-3])([:：])([0-5]\d)(?=\s|$|[｜|])/u;
  const parse=line=>{
    const m=String(line).match(pattern);
    if(!m)return null;
    const clock=normalize({year:Number(m[2]),month:Number(m[4]),day:Number(m[5]),
      hour:Number(m[7]),minute:Number(m[9]),yearKnown:true,dateKnown:true});
    return clock?{match:m,clock}:null;
  };
  const original=prior.replace(/\r\n?/gu,'\n').split('\n').map(parse).find(Boolean);
  if(!original)return current;
  // An intentional present-time jump and a verified SERVER-side day advance
  // take precedence.  A model's proposed date is not evidence of day advance.
  if(options.explicitTransition===true && options.regenerate!==true)return current;
  const backendAdvanced=options.backendDayAdvanced===true && options.regenerate!==true;
  const toMinutes=c=>Date.UTC(c.year,c.month-1,c.day,c.hour,c.minute);
  const oldTime=toMinutes(original.clock);
  let changed=false;
  const output=current.replace(/\r\n?/gu,'\n').split('\n').map(line=>{
    const next=parse(line);
    if(!next)return line;
    const proposed=toMinutes(next.clock);
    const previousDay=Date.UTC(original.clock.year,original.clock.month-1,original.clock.day);
    const proposedDay=Date.UTC(next.clock.year,next.clock.month-1,next.clock.day);
    const dateChanged=previousDay!==proposedDay;
    // A differing date without an authoritative day transition is never
    // allowed, even when it moves forwards.  On the same date, prevent the
    // clock from moving backwards on an ordinary new reply.
    if(options.regenerate===true || (dateChanged && !backendAdvanced) || (!dateChanged && proposed<oldTime)) {
      changed=true;
      const start=next.match.index||0;
      // Preserve the creator's CURRENT ⏳ prefix and rest of the status line.
      const prevDate=`${original.clock.year}${next.match[3]}${PAD(original.clock.month)}${next.match[3]}${PAD(original.clock.day)}`;
      const prevHour=`${PAD(original.clock.hour)}${next.match[8]}${PAD(original.clock.minute)}`;
      return line.slice(0,start)+next.match[1]+prevDate+next.match[6]+prevHour+
        line.slice(start+next.match[0].length);
    }
    return line;
  }).join('\n');
  if(options.audit && typeof options.audit==='object') options.audit.corrected=changed;
  return changed?output:current;
}

// V6: Interpret a SMALL, explicit arithmetic grammar already written by the
// creator. Free-form instructions are never evaluated as code. Incomplete or
// conflicting rules produce null and leave the last committed calendar intact.
// Only supports ordinal day/period fields that actually appear in the status;
// never invents a hidden day index to guess when a cycle ends.
function creatorOrdinalTimeRules(world={}) {
  const source=[world.timeSystem,world.timeFormat,world.calendarSystem,world.customOutputFormat]
    .map(x=>String(x||'').slice(0,6000)).join('\n');
  const rows=source.split(/\r?\n/u).filter(x=>/(?:每輪|每回合|每次對話|每次回覆|時段|週期|周期)/u.test(x))
    .slice(0,40).map(x=>x.slice(0,240));
  const text=rows.join('\n');
  const digit='(\\d{1,3})';
  const readUnique=patterns=>{
    const values=[];
    for(const pattern of patterns){
      const re=new RegExp(pattern,'gu');
      for(const m of text.matchAll(re)) values.push(Number(m[1]));
    }
    const unique=[...new Set(values)];
    return unique.length===1 ? unique[0] : null;
  };
  const perTurn=readUnique([
    '(?:每(?:一)?(?:輪|回合|次對話|次回覆)|每次(?:對話|回覆))\\s*(?:自然)?(?:推進|經過|增加|流逝|過去)\\s*'+digit+'\\s*(?:個)?時段',
    '(?:每(?:一)?(?:輪|回合|次對話|次回覆)|每次(?:對話|回覆))\\s*(?:自然)?(?:推進|經過|增加|流逝|過去)\\s*一個?時段',
  ]);
  const hasOneStep=/(?:每(?:一)?(?:輪|回合|次對話|次回覆)|每次(?:對話|回覆))\s*(?:自然)?(?:推進|經過|增加|流逝|過去)\s*一(?:個)?時段/u.test(text);
  const step=perTurn ?? (hasOneStep?1:null);
  const slotsPerDay=readUnique([
    '每\\s*'+digit+'\\s*(?:個)?時段\\s*(?:為|等於|算作|算|是)\\s*一(?:個)?[日天]',
    '一(?:個)?[日天]\\s*(?:有|含|包含|分成|分為)\\s*'+digit+'\\s*(?:個)?時段',
  ]);
  const daysPerCycle=readUnique([
    '每\\s*'+digit+'\\s*[日天]\\s*(?:為|等於|算作|算|是)\\s*一(?:個)?(?:週期|周期)',
    '一(?:個)?(?:週期|周期)\\s*(?:有|含|包含|分成|分為)\\s*'+digit+'\\s*[日天]',
  ]);
  // Two conflicting declarations, even if one is recognised, must not be
  // silently converted into an arbitrary choice.
  const countDeclared=regex=>(text.match(regex)||[]).length;
  const periodDeclarations=countDeclared(/每\s*\d{1,3}\s*(?:個)?時段\s*(?:為|等於|算作|算|是)\s*一(?:個)?[日天]|一(?:個)?[日天]\s*(?:有|含|包含|分成|分為)\s*\d{1,3}\s*(?:個)?時段/gu);
  if(step===null || !Number.isInteger(step) || step<1 || step>24 ||
    slotsPerDay===null || slotsPerDay<2 || slotsPerDay>100 ||
    (daysPerCycle!==null && (daysPerCycle<2 || daysPerCycle>365)) ||
    (periodDeclarations>0 && slotsPerDay===null)) return null;
  return {step,slotsPerDay,daysPerCycle};
}

// A calendar field such as 「星曆728年・第36週期・第8日・第12時段」.
// Increment only pieces present in the last committed display. When a day or
// cycle must roll over but its required counterpart is absent, freeze safely.
function advanceCreatorOrdinalTimeHead(oldHead, rules) {
  if(!rules)return null;
  const original=String(oldHead||'');
  const segment=/第\s*(\d{1,4})\s*(?:個)?時段/u;
  const day=/第\s*(\d{1,4})\s*[日天]/u;
  const cycle=/第\s*(\d{1,4})\s*(?:個)?(?:週期|周期)/u;
  const seg=original.match(segment);
  if(!seg || !/(?:星曆|星歷|星際曆|紀元|紀年|週期|周期|第\s*\d+\s*[日天])/u.test(original))return null;
  const currentSlot=Number(seg[1]);
  if(currentSlot<1 || currentSlot>rules.slotsPerDay)return null;
  let nextSlot=currentSlot+rules.step;
  const dayIncrease=Math.floor((nextSlot-1)/rules.slotsPerDay);
  nextSlot=(nextSlot-1)%rules.slotsPerDay+1;
  const d=original.match(day), c=original.match(cycle);
  if(dayIncrease && !d)return null; // Unknown day within a longer cycle.
  let nextDay=d?Number(d[1])+dayIncrease:null;
  let nextCycle=c?Number(c[1]):null;
  if(nextDay!==null && (nextDay<1||nextDay>9999))return null;
  if(nextDay!==null && rules.daysPerCycle!==null && nextDay>rules.daysPerCycle){
    if(!c)return null;
    nextCycle+=Math.floor((nextDay-1)/rules.daysPerCycle);
    nextDay=(nextDay-1)%rules.daysPerCycle+1;
  }
  // The creator did not define a year rollover. Don't invent one.
  if(nextCycle!==null && nextCycle>9999)return null;
  let result=original.replace(segment,m=>m.replace(seg[1],(seg[1].startsWith('0') ? String(nextSlot).padStart(seg[1].length,'0') : String(nextSlot))));
  if(d && nextDay!==null)result=result.replace(day,m=>m.replace(d[1],(d[1].startsWith('0') ? String(nextDay).padStart(d[1].length,'0') : String(nextDay))));
  if(c && nextCycle!==null)result=result.replace(cycle,m=>m.replace(c[1],(c[1].startsWith('0') ? String(nextCycle).padStart(c[1].length,'0') : String(nextCycle))));
  return result;
}


// Protect an ordinal STORY DAY inside an author-declared status row.
// This is not a generic numeric replacement: countdowns, quest deadlines,
// resource quantities, month dates and unsourced AI-generated rows are excluded.
// The previous committed status is the display anchor; only the SERVER clock
// may advance the ordinal on an ordinary turn. Never alter other row fragments.
function protectCreatorStoryDayOrdinal(template, generated, previous, options={}) {
  const now=String(generated||''), before=String(previous||'');
  if(!now.trim() || !before.trim())return now;
  // Even explicit player transitions (e.g. 隔天 / 過了三小時) must use the
  // server-computed day delta. Trusting the model here caused ordinal days to freeze.
  const row=/^\s*([^：:\n]{1,60})[：:]\s*(.*)$/u;
  const templateLabels=new Set(String(template||'').split(/\r?\n/u)
    .map(line=>line.match(row)?.[1]?.trim()).filter(Boolean));
  if(!templateLabels.size)return now;
  const dateLabel=/(?:時間|日期|日數|天數|日曆|日程|日序|紀日|曆法|環境|旅程|進度|進程|calendar|date|day|time)/iu;
  const storyPrefix=/(?:生存|冒險|末日|探索|旅程|旅行|流浪|故事|劇情|遊戲|開局|世界|在此|來到|進入|抵達|第?階段)/u;
  const excludePrefix=/(?:倒數|剩餘|剩下|期限|截止|冷卻|解鎖|任務|活動|連續|簽到|挑戰|獎勵|目標|營運|能源|物資)/u;
  const ordinal=/第\s*([零〇一二兩三四五六七八九十百千\d]{1,8})\s*([日天])/gu;
  const eligible=(label,body)=>{
    if(!templateLabels.has(label))return null;
    const head=String(body).split(/[｜|]/u)[0];
    const hits=[...head.matchAll(ordinal)].filter(match=>{
      const leading=head.slice(Math.max(0,match.index-14),match.index);
      const nearest=leading.replace(/.*[，,、。:：;；｜|]/u,'').trim();
      if(excludePrefix.test(nearest))return false;
      return dateLabel.test(label) || storyPrefix.test(label) || storyPrefix.test(nearest);
    });
    return hits.length===1 ? hits[0] : null; // Ambiguous multi-day rows fail closed.
  };
  const old=new Map();
  for(const line of before.split(/\r?\n/u)){
    const m=line.match(row);if(!m)continue;
    const label=m[1].trim(),hit=eligible(label,m[2]);
    if(!hit || old.has(label))continue;
    const day=parseDayNumber(hit[1]);
    if(Number.isInteger(day) && day>=1 && day<=9999)old.set(label,{day,raw:hit[1]});
  }
  if(!old.size)return now;
  // The day count comes from the backend, not the model's proposed status.
  // For an uninitialized clock, keep the last committed day rather than guess.
  const delta=options.regenerate===true ? 0 : Number(options.backendDaysElapsed);
  const days=Number.isSafeInteger(delta)&&delta>=0&&delta<=3650 ? delta : 0;
  return now.split(/\r?\n/u).map(line=>{
    const m=line.match(row);if(!m)return line;
    const label=m[1].trim(),oldDay=old.get(label);
    if(!oldDay)return line;
    const hit=eligible(label,m[2]);if(!hit)return line;
    const expected=oldDay.day+days;
    if(expected>9999)return line;
    const replacement=/^\d+$/u.test(oldDay.raw)
      ? String(expected).padStart(oldDay.raw.length,'0') : chineseDay(expected);
    const body=m[2];
    const next=body.slice(0,hit.index)+hit[0].replace(hit[1],replacement)+body.slice(hit.index+hit[0].length);
    return line.slice(0,line.length-body.length)+next;
  }).join('\n');
}

// Creator-defined ordinal 24-hour calendar, e.g.
// 「灰霧紀元104年·深秋第24日 23:59（距大黑潮：30天）」.
// The LAST COMMITTED row is authoritative. We apply only the server-approved
// elapsed minutes, so crossing midnight advances the ordinal day and decreases
// an inline "距…：N天" countdown by the exact same number of crossed days.
// This deliberately does not use wall-clock time or trust model-proposed math.
function advanceCreatorOrdinal24hCalendar(template, generated, previous, options={}) {
  const current=String(generated||''), before=String(previous||'');
  if(!current.trim() || !before.trim() || options.regenerate===true)return current;
  const elapsed=Number(options.elapsedMinutes);
  if(!Number.isSafeInteger(elapsed) || elapsed<0 || elapsed>5256000)return current;

  const source=String(template||'');
  // Require an author-owned time row and strong 24-hour/ordinal-day syntax.
  // This keeps ordinary numeric text, quest counters and unrelated status rows out.
  if(!/(?:24\s*小時制|二十四小時制|HH\s*[:：]\s*MM|\[HH:MM\])/iu.test(source) ||
     !/(?:第\s*\[?\s*(?:XX|\d+)[^\]\n]*\]?\s*[日天]|第\s*[零〇一二兩三四五六七八九十百千\d]+\s*[日天])/iu.test(source))return current;

  const row=/^(\s*([^：:\n]{1,60})[：:]\s*)(.*)$/u;
  const authoredLabels=new Set(source.split(/\r?\n/u).map(line=>line.match(row)?.[2]?.trim()).filter(Boolean));
  if(!authoredLabels.size)return current;

  const ordinal=/第\s*([零〇一二兩三四五六七八九十百千\d]{1,8})\s*([日天])/u;
  const clock=/([01]?\d|2[0-3])\s*[:：]\s*([0-5]\d)(?!\d)/u;
  const countdown=/(距(?:離)?[^（）()\n｜|]{1,40}?[：:]\s*)(\d{1,5})(\s*天)/u;

  const priorRows=new Map();
  for(const line of before.replace(/\r\n?/gu,'\n').split('\n')) {
    const m=line.match(row); if(!m)continue;
    const label=m[2].trim();
    if(!authoredLabels.has(label) || priorRows.has(label))continue;
    const day=m[3].match(ordinal), hm=m[3].match(clock);
    if(!day || !hm)continue;
    const parsedDay=parseDayNumber(day[1]);
    if(!Number.isInteger(parsedDay) || parsedDay<1 || parsedDay>9999)continue;
    priorRows.set(label,{line,prefix:m[1],body:m[3],day,hm,parsedDay});
  }
  if(!priorRows.size)return current;

  return current.replace(/\r\n?/gu,'\n').split('\n').map(line=>{
    const m=line.match(row); if(!m)return line;
    const label=m[2].trim(), prior=priorRows.get(label);
    if(!prior)return line;

    const startMinutes=Number(prior.hm[1])*60+Number(prior.hm[2]);
    const total=startMinutes+elapsed;
    const crossedDays=Math.floor(total/1440);
    const minuteOfDay=((total%1440)+1440)%1440;
    const nextHour=Math.floor(minuteOfDay/60), nextMinute=minuteOfDay%60;
    const nextDay=prior.parsedDay+crossedDays;
    if(nextDay<1 || nextDay>9999)return line;

    // Start from the last committed creator row, not the model proposal.
    let body=prior.body;
    const dayRaw=prior.day[1];
    const dayText=/^\d+$/u.test(dayRaw)
      ? String(nextDay).padStart(dayRaw.length,'0')
      : chineseDay(nextDay);
    body=body.replace(ordinal, match=>match.replace(dayRaw,dayText));
    body=body.replace(clock, (_all,h,_m)=>`${String(nextHour).padStart(h.length,'0')}:${PAD(nextMinute)}`);

    if(crossedDays>0 && countdown.test(body)) {
      body=body.replace(countdown,(_all,prefix,n,suffix)=>{
        const remaining=Math.max(0,Number(n)-crossedDays);
        return prefix+String(remaining).padStart(String(n).length,'0')+suffix;
      });
    }
    return m[1]+body;
  }).join('\n');
}

// V5: A creator-declared time field is a VIEW, never an authoritative clock.
// Preserve the prior committed field's calendar and apply ONLY the server-approved
// elapsed minutes when its display is an unambiguous Gregorian numeric date.
// For calendars we cannot calculate, keep the last committed display unchanged.
// No model text can establish a date change on an ordinary turn.
function enforceCreatorTimeAuthority(template, generated, previous, options={}) {
  const before=String(previous||'');
  const ordinal24h=advanceCreatorOrdinal24hCalendar(template, generated, previous, options);
  const now=String(ordinal24h||'');
  if(!now.trim() || !before.trim()) return now;
  const noOp=options.regenerate===true;
  const explicit=options.explicitTransition===true && !noOp;
  const cue=/^(?:\s*(?:⏳|⌛|📅|📆|🗓️?|🕰️?|⏰|🕒)|\s*(?:日期|故事日期|當前日期|目前日期|時間|故事時間|目前時間|當前時間|時刻|時辰|紀年|曆法|星曆|星際曆法|週期|周期|calendar|date|time|stardate)(?:\s|[：:｜|]|$))/iu;
  // A time row must be creator-authored; AI-invented rows aren't adopted.
  const key=line=>{
    const str=String(line||'').trim();
    if(!cue.test(str)) return '';
    // Emoji-first: never mistake the colon in HH:MM for a field separator.
    const emoji=str.match(/^((?:⏳|⌛|📅|📆|🗓️?|🕰️?|⏰|🕒))\s*/u);
    if(emoji)return emoji[1];
    const named=str.match(/^([^：:\n]{1,60})[：:]/u);
    return named?named[1].trim():'';
  };
  const lines=s=>String(s).replace(/\r\n?/gu,'\n').split('\n');
  const authoredKeys=lines(template).map(key).filter(Boolean);
  const counts=new Map();
  for(const id of authoredKeys)counts.set(id,(counts.get(id)||0)+1);
  // Multiple identical symbolic clock labels are ambiguous. Skip them rather
  // than projecting one row's time into another intentional creator section.
  const declared=new Set(authoredKeys.filter(id=>counts.get(id)===1));
  if(!declared.size)return now;
  const rows=s=>{
    const map=new Map();
    for(const line of lines(s)) {
      const id=key(line);
      if(id && declared.has(id) && !map.has(id))map.set(id,line);
    }
    return map;
  };
  const old=rows(before);
  if(!old.size)return now;
  const ordinalRules=creatorOrdinalTimeRules(options.world||{});
  const dateRe=/(\d{4})([\/.\-])(\d{1,2})\2(\d{1,2})/u;
  const timeRe=/(?:^|[^\d])([01]?\d|2[0-3])[:：]([0-5]\d)(?!\d)/u;
  // Find the last committed calendar AND clock, including split date/time rows.
  let oldDate=null, oldTime=null;
  for(const line of old.values()){
    const head=line.split(/[｜|]/u)[0];
    const date=head.match(dateRe), time=head.match(timeRe);
    if(date && !oldDate) {
      const c=normalize({year:Number(date[1]),month:Number(date[3]),day:Number(date[4]),hour:0,minute:0,yearKnown:true,dateKnown:true});
      if(c)oldDate=c;
    }
    if(time && !oldTime)oldTime={hour:Number(time[1]),minute:Number(time[2])};
  }
  // Opaque calendars cannot be converted safely; intentional player jumps may
  // provide a new authored anchor, while numeric clocks still use server delta.
  if(explicit && !oldDate)return now;
  const deltaInput=Number(options.elapsedMinutes);
  // A negative/unknown backend delta is never permission to rewind the view.
  const delta=Number.isSafeInteger(deltaInput)&&deltaInput>=0&&deltaInput<=5256000 ? deltaInput : 0;
  let expected=null;
  if(oldDate){
    const h=oldTime?.hour??0,m=oldTime?.minute??0;
    expected=addMinutes({...oldDate,hour:h,minute:m},delta);
  }
  const expectedTime=oldTime ? (()=>{
    const minutes=(oldTime.hour*60+oldTime.minute+delta)%1440;
    return {hour:Math.floor(minutes/60),minute:minutes%60};
  })():null;
  return lines(now).map(line=>{
    const id=key(line);
    if(!id || !declared.has(id) || !old.has(id))return line;
    const priorLine=old.get(id);
    // Exact label prefix is safe for named rows; unlabelled emoji rows use
    // the emoji key. Preserve punctuation following the key from this turn.
    const prefix=line.slice(0,line.indexOf(id)+id.length);
    const prevBody=priorLine.slice(priorLine.indexOf(id)+id.length);
    const newBody=line.slice(line.indexOf(id)+id.length);
    const split=v=>v.match(/^([^｜|]*)([｜|].*)?$/u);
    const p=split(prevBody),n=split(newBody);
    if(!p||!n)return line;
    let head=p[1];
    // Ordinal units are advanced from the last COMMITTED status, never the
    // model proposal. A natural short turn is one declared step; explicit
    // jumps and regenerations retain the existing conservative protections.
    if(!noOp && !explicit && !oldDate && ordinalRules && delta<=5) {
      const calculated=advanceCreatorOrdinalTimeHead(head,ordinalRules);
      if(calculated!==null)head=calculated;
    }
    if(expected && dateRe.test(head)){
      head=head.replace(dateRe,(_all,y,separator,m,d)=>`${String(expected.year).padStart(4,'0')}${separator}${String(expected.month).padStart(m.length,'0')}${separator}${String(expected.day).padStart(d.length,'0')}`);
      if(/[（(][一二三四五六日][）)]/u.test(head)) {
        const wd='日一二三四五六'[new Date(Date.UTC(expected.year,expected.month-1,expected.day)).getUTCDay()];
        head=head.replace(/([（(])[一二三四五六日]([）)])/u,(_all,a,b)=>a+wd+b);
      }
    }
    if(expectedTime && timeRe.test(head)){
      head=head.replace(timeRe,(full,h,m)=>full.replace(new RegExp(`${h}[:：]${m}$`,'u'), `${String(expectedTime.hour).padStart(h.length,'0')}:${String(expectedTime.minute).padStart(m.length,'0')}`));
    }
    return prefix+head+(n[2]||'');
  }).join('\n');
}


// Accept only an explicit PRESENT-tense story-time statement in the current
// rendered scene. This never reads remembered events, hidden chapters or model
// calendar guesses. Ancient lunar month boundaries remain creator-owned.
function reconcileExplicitAncientSceneTime(template, status, previous, segments, options={}) {
  const current=String(status||''), prior=String(previous||'');
  if(options.regenerate || !current.trim() || !prior.trim() || !Array.isArray(segments))return current;
  if(!/(?:時辰|時刻|🕰|⏰)/u.test(String(template||'')))return current;
  const present=/(?:現下|眼下|如今|此刻|現在|眼前|當下|此時)\s*(?:已|已經|正|約|剛|已過|才|是|為|到|到了|過了|已到|已是|已過了|已至|將近|已近|已經過了|已經到了|已經是)?\s*(?:過|到|至|是|為|近|了)?\s*([子丑寅卯辰巳午未申酉戌亥])時\s*([一二三四]?刻)?/gu;
  const story=segments.filter(s=>s && (s.kind==='npc'||s.kind==='narrator') && !s.isStatusBar)
    .map(s=>String(s.text||'').slice(0,1200)).join('\n').slice(-5000);
  const cues=[...story.matchAll(present)];
  if(cues.length!==1)return current; // ambiguous scene clocks are not authoritative
  const [,branch,quarter='']=cues[0];
  // A separate historical timestamp using this same branch is ambiguous.
  if(new RegExp(`(?:昨夜|昨晚|昨日|回憶|曾經)[^。！？\\n]{0,12}${branch}時`,'u').test(story))return current;
  const branches='子丑寅卯辰巳午未申酉戌亥';
  // Require corroboration for an overnight leap: a new morning AND a
  // reference to the previous night in the same newly-generated scene.
  const nightToMorning=/昨夜|昨晚|一夜過去|翌晨|隔日清晨|次日清晨|天亮了|天已亮/u.test(story) &&
    /[子丑亥]/u.test(prior) && /[寅卯辰]/u.test(branch);
  const row=/^\s*([^\n：:]{1,55})[：:]\s*(.*)$/u;
  const timeLabel=label=>/(?:時辰|時間|時刻|故事時間|現在時間|當前時間|🕰|⏰)/u.test(label);
  const priorRows=prior.split(/\r?\n/u).map(line=>line.match(row)).filter(m=>m && timeLabel(m[1]));
  const currentRows=current.split(/\r?\n/u);
  if(!priorRows.length)return current;
  const numeral='零〇一二兩三四五六七八九十廿卅初';
  const numOf=v=>{
    const x=String(v||'').replace(/^初/u,'');
    if(/^\d{1,2}$/u.test(x))return Number(x);
    const digit={'零':0,'〇':0,'一':1,'二':2,'兩':2,'三':3,'四':4,'五':5,'六':6,'七':7,'八':8,'九':9};
    if(x==='十')return 10;
    if(x.startsWith('廿'))return 20+(digit[x.slice(1)]||0);
    if(x.startsWith('卅'))return 30+(digit[x.slice(1)]||0);
    if(x.includes('十')) {const [a,b]=x.split('十');return (a?(digit[a]||0):1)*10+(digit[b]||0);}
    return Object.hasOwn(digit,x)?digit[x]:null;
  };
  const nextNumeral=n=>{
    if(n<=10)return n===10?'十':'一二三四五六七八九'[n-1];
    if(n<20)return '十'+'一二三四五六七八九'[n-11];
    if(n===20)return '二十';
    if(n<30)return '二十'+'一二三四五六七八九'[n-21];
    return n===30?'三十':null;
  };
  const dateTime=new RegExp(`([\\p{Script=Han}]{1,12}[零〇一二兩三四五六七八九十百千\\d]{1,8}年\\s*[・·，,、\\s-]*[${numeral}\\d]{1,4}月\\s*[・·，,、\\s-]*)([${numeral}\\d]{1,4})(日?\\s*[・·，,、\\s-]*)([子丑寅卯辰巳午未申酉戌亥])時\\s*([一二三四]?刻)?`,'u');
  let changed=false;
  const out=currentRows.map(line=>{
    const m=line.match(row);
    if(!m||!timeLabel(m[1]))return line;
    const earlier=priorRows.find(pr=>pr[1].trim()===m[1].trim());
    if(!earlier)return line;
    const old=earlier[2].match(dateTime), now=m[2].match(dateTime);
    if(!old||!now)return line;
    const oldDay=numOf(old[2]);
    if(!oldDay || oldDay>30 || old[4]===branch)return line;
    // No guessing 29/30-day lunar months or historical leap months.
    const nextDay=nightToMorning && oldDay<30 ? nextNumeral(oldDay+1):null;
    if(nightToMorning && !nextDay)return line;
    const newDate=old[1]+(nextDay||old[2])+old[3]+branch+'時'+quarter;
    changed=true;
    return line.replace(now[0],newDate);
  }).join('\n');
  return changed?out:current;
}


// V13: apply the room's accumulated server minutes to a creator-authored
// Chinese-era time row. Never infer a lunar month length, overwrite a creator
// label, trust model-proposed time on ordinary turns, or use real device time.
// Carry is persisted per room so 3-minute turns eventually make a 15-minute
// quarter visible. A changed, validated explicit time row becomes a new anchor.
function advanceCreatorAncientDisplay(template, status, previous, elapsedMinutes, savedCarry=0, options={}) {
  const current=String(status||''), before=String(previous||'');
  const oldCarry=Number.isInteger(savedCarry) && savedCarry>=0 && savedCarry<120 ? savedCarry : 0;
  const result=(text,carry,handled=false,reason='skip')=>({status:text,carry,handled,reason});
  if(!current.trim() || !before.trim() || !String(template||'').trim())return result(current,oldCarry);
  if(options.regenerate)return result(current,oldCarry);
  const row=/^(\s*([^\n：:]{1,55})[：:]\s*)(.*)$/u;
  const timeLabel=label=>/(?:時辰|時間|時刻|故事時間|現在時間|當前時間|🕰|⏰)/u.test(label);
  const authored=new Set(String(template).split(/\r?\n/u).map(line=>line.match(row))
    .filter(m=>m&&timeLabel(m[2])).map(m=>m[2].trim()));
  if(!authored.size)return result(current,oldCarry);
  const findLine=text=>text.split(/\r?\n/u).map((line,index)=>({line,index,m:line.match(row)}))
    .filter(item=>item.m&&authored.has(item.m[2].trim()));
  const previousRows=findLine(before), currentRows=findLine(current);
  if(previousRows.length!==1 || currentRows.length!==1 ||
      previousRows[0].m[2].trim()!==currentRows[0].m[2].trim())return result(current,oldCarry);
  const prev=previousRows[0], now=currentRows[0];
  // Recognizes a complete dated time, but not incidental historical dates in
  // unrelated status lines. The creator's current naming and punctuation remain.
  const dateTime=/([\p{Script=Han}]{1,12}(?:元|[零〇一二兩三四五六七八九十百千\d]{1,8})年\s*[・·，,、\s-]*)([零〇一二兩三四五六七八九十\d]{1,4})(月\s*[・·，,、\s-]*)([初廿卅零〇一二兩三四五六七八九十\d]{1,4})(日?\s*[・·，,、\s-]*)([子丑寅卯辰巳午未申酉戌亥])時([一二三四五六七八]?刻)?/u;
  const a=prev.m[3].match(dateTime),b=now.m[3].match(dateTime);
  if(!a || !b)return result(current,oldCarry);
  // If an explicit player/scene time update has already been validated by the
  // existing pipeline, do not advance it a second time.
  if(options.explicitTransition)return result(current,0,true,'new_anchor');
  const duration=Number(elapsedMinutes);
  if(!Number.isSafeInteger(duration) || duration<0 || duration>120)return result(current,oldCarry);
  const branches='子丑寅卯辰巳午未申酉戌亥';
  const numerals='一二三四五六七八';
  const withQuarter=Boolean(a[7]);
  const quarter=withQuarter ? numerals.indexOf(a[7][0])+1 : 1;
  if(quarter<1)return result(current,oldCarry);
  const step=withQuarter?15:120;
  const carried=oldCarry+duration;
  const steps=Math.floor(carried/step);
  const remain=carried%step;
  if(!steps){const lines=current.split(/\r?\n/u);lines[now.index]=lines[now.index].replace(b[0],a[0]);return result(lines.join('\n'),remain,true,'accumulated');}
  const initialBranch=branches.indexOf(a[6]);
  if(initialBranch<0)return result(current,oldCarry);
  const initialSlot=initialBranch*8+(withQuarter?quarter-1:0);
  const slot=(initialSlot+steps*(withQuarter?1:8))%96;
  const wraps=Math.floor((initialSlot+steps*(withQuarter?1:8))/96);
  const nextBranch=branches[Math.floor(slot/8)];
  const nextQuarter=withQuarter?numerals[slot%8]+'刻':'';
  const dayText=a[4];
  const hanDigit={'零':0,'〇':0,'一':1,'二':2,'兩':2,'三':3,'四':4,'五':5,'六':6,'七':7,'八':8,'九':9};
  const parseDay=v=>{if(/^\d{1,2}$/u.test(v))return Number(v);
    if(v.startsWith('初'))return parseDay(v.slice(1));
    if(v==='十')return 10;
    if(v.startsWith('廿'))return 20+(hanDigit[v.slice(1)]??0);
    if(v.startsWith('卅'))return 30+(hanDigit[v.slice(1)]??0);
    if(v.includes('十')){const [l,r]=v.split('十');return (l?(hanDigit[l]??0):1)*10+(hanDigit[r]??0);}
    return hanDigit[v]??null;};
  const toDay=(n,was)=>{if(/^\d+$/u.test(was))return String(n).padStart(was.length,'0');
    if(was.startsWith('初')&&n<=10)return '初'+(n===10?'十':numerals[n-1]);
    if(n<=9)return numerals[n-1];if(n===10)return '十';
    if(n<20)return '十'+numerals[n-11];if(n===20)return '二十';
    if(n<30)return '二十'+numerals[n-21];if(n===30)return '三十';return null;};
  let nextDay=dayText;
  if(wraps){const n=parseDay(dayText);
    // Unknown historical month length: don't invent an inter-month date.
    if(!n || n+wraps>30)return result(current,oldCarry);
    nextDay=toDay(n+wraps,dayText);
    if(!nextDay)return result(current,oldCarry);
  }
  const replacement=a[1]+a[2]+a[3]+nextDay+a[5]+nextBranch+'時'+nextQuarter;
  const lines=current.split(/\r?\n/u);
  lines[now.index]=lines[now.index].replace(b[0],replacement);
  return result(lines.join('\n'),remain,true,'advanced');
}


// Creator-owned numeric era display. Use the previous committed row and server
// elapsed minutes, not the model's proposed date or countdown. Numeric months
// use a Gregorian-like calendar only where the template does not declare a
// different month structure; named seasons have no inferred rollover length.
function advanceCreatorNumericEra(template, status, previous, elapsedMinutes, options={}) {
  const current=String(status||''), prior=String(previous||'');
  if(!current || !prior)return current;
  const delta=options.regenerate ? 0 : Number(elapsedMinutes);
  if(!Number.isSafeInteger(delta)||delta<0||delta>5256000)return current;
  // Explicit custom date resets are not ordinary elapsed-time advances.
  if(!options.regenerate && options.explicitTransition && /(?:紀元|紀年|\d+年)\s*[^\n]{0,30}(?:月|季|日)/u.test(String(options.playerMessage||'')))return current;
  const row=/^(\s*([^：:\n]{1,60})[：:]\s*)(.*)$/u;
  const key=s=>String(s).normalize('NFKC').replace(/[\p{Extended_Pictographic}\p{Emoji_Presentation}\uFE0F\u200D\s]/gu,'');
  const labels=new Set(String(template||'').split(/\r?\n/u).map(l=>l.match(row)).filter(Boolean).map(m=>key(m[2])).filter(k=>/^(?:紀元時間|紀元日期|紀元|紀年時間|時間|故事時間|當前時間|目前時間|日期時間|星曆時間)$/u.test(k)));
  const era=/([\p{Script=Han}]{1,20}(?:紀元|紀年|星曆)\s*)(\d{1,6})(年[\s・·，,、-]*)(?:(\d{1,2})(\s*月\s*)|([\p{Script=Han}]{1,12}季\s*))(\d{1,3})(\s*日\s*)([01]?\d|2[0-3])[:：]([0-5]\d)(?!\d)/u;
  const countdown=/(距(?:離)?[^（）()\n｜|]{1,40}?[：:]\s*)(\d{1,5})(\s*天)/u;
  const old=new Map();
  for(const line of prior.split(/\r?\n/u)){
    const m=line.match(row);if(!m||!labels.has(key(m[2]))||!era.test(m[3]))continue;
    const k=key(m[2]);if(old.has(k))old.set(k,null);else old.set(k,m[3]);
  }
  return current.split(/\r?\n/u).map(line=>{
    const m=line.match(row);if(!m)return line;
    const body=old.get(key(m[2]));if(!body)return line;
    const a=body.match(era);if(!a)return line;
    const total=Number(a[9])*60+Number(a[10])+delta, days=Math.floor(total/1440);
    const minute=total%1440;
    let year=Number(a[2]),month=Number(a[4]),day=Number(a[7]);
    if(a[4]){
      // Do not guess nonstandard calendars or cross a month with an unknown length.
      if(/(?:每月\s*\d+\s*[天日]|每年\s*\d+\s*個?月|非公曆|非公历|自訂曆法)/u.test(String(template||'')) && days && day+days>28)return line;
      const d=new Date(0);d.setUTCFullYear(year,month-1,day);d.setUTCHours(0,0,0,0);
      if(d.getUTCFullYear()!==year||d.getUTCMonth()+1!==month||d.getUTCDate()!==day)return line;
      d.setUTCDate(d.getUTCDate()+days);year=d.getUTCFullYear();month=d.getUTCMonth()+1;day=d.getUTCDate();
    }else{
      // Named season day count: no invented season/year boundary.
      day+=days;
    }
    const pad=(v,raw)=>String(v).padStart(raw.length,'0');
    const stamp=a[1]+pad(year,a[2])+a[3]+(a[4]?pad(month,a[4])+a[5]:a[6])+pad(day,a[7])+a[8]+pad(Math.floor(minute/60),a[9])+(a[0].match(/\d{1,2}([:：])\d{2}$/u)?.[1]||':')+PAD(minute%60);
    let next=body.replace(era,()=>stamp);
    // Refresh only an existing ordinary daypart; do not add a new field.
    next=next.replace(/(\d{1,2}[:：]\d{2}\s*)(凌晨|清晨|早上|上午|中午|下午|傍晚|黃昏|晚上|深夜|半夜)/u,(_,prefix)=>{const h=Math.floor(minute/60);return prefix+(h<5?'凌晨':h<7?'清晨':h<12?'早上':h<13?'中午':h<17?'下午':h<19?'黃昏':h<23?'晚上':'深夜');});
    if(days)next=next.replace(countdown,(_,prefix,n,suffix)=>prefix+Math.max(0,Number(n)-days)+suffix);
    return m[1]+next;
  }).join('\n');
}


// Recover time-of-day from an authored previous branch row. No fabricated lunar date.
function ancientStatusTime(template,status,carry=0){
 const rows=authoredClockRows(template,status).filter(r=>/[子丑寅卯辰巳午未申酉戌亥]時/u.test(r.body));if(rows.length!==1)return null;
 const m=rows[0].body.match(/([子丑寅卯辰巳午未申酉戌亥])時\s*([一二三四五六七八]刻)?/u);if(!m)return null;
 const start=ancientTargetMinutes({branch:m[1],quarter:m[2]||''});
 const minute=(start+Math.max(0,Math.min(m[2]?14:119,Number(carry)||0)))%1440;
 return {hour:Math.floor(minute/60),minute:minute%60};
}
function authoredClockRows(template,status){
 const row=/^(\s*([^：:\n]{1,60})[：:][ \t]*)(.*)$/u;
 const eligible=k=>/(?:時間|时[间刻辰]|時[刻辰]|日期|紀元|星曆|日曆|天數|日數|📅|📆|🗓|🕰|⏰|🕒|⏳|\b(?:time|date|day)\b)/iu.test(k)&&!/(?:倒數|剩餘|期限|距離|預計|預定|生日|冷卻|查詢|規則)/u.test(k);
 const counts=new Map();for(const line of String(template||'').split(/\r?\n/u)){const m=line.match(row);if(m&&eligible(m[2]))counts.set(m[2].trim(),(counts.get(m[2].trim())||0)+1);}
 return String(status||'').split(/\r?\n/u).map((line,index)=>{const m=line.match(row);return m&&counts.get(m[2].trim())===1?{index,key:m[2].trim(),prefix:m[1],body:m[3]}:null;}).filter(Boolean);
}
// Compound location rows can carry the current story time in parentheses.
// Match only creator-authored, unique location/time labels and an unambiguous
// clock token; never rewrite appointment times, NPC schedules or hidden rows.
function alignExplicitDisplayClock(template,status,previous,clock){
 const h=clock?.hour,min=clock?.minute;
 if(!Number.isInteger(h)||h<0||h>23||!Number.isInteger(min)||min<0||min>59)return status;
 const row=/^(\s*([^：:\n]{1,60})[：:][ \t]*)(.*)$/u;
 const label=k=>k.replace(/^[\s\p{Extended_Pictographic}\uFE0F]+/u,'').trim();
 const location=k=>/^(?:當前位置|目前位置|現在位置|當前地點|目前地點|現在地點|所在地|所在地點|地點|位置)$/u.test(label(k));
 const time=k=>/^(?:當前時間|目前時間|現在時間|故事時間|劇情時間|時間|時刻)$/u.test(label(k));
 const definitions=new Map();
 for(const line of String(template||'').split(/\r?\n/u)){
  const m=line.match(row);if(!m||(!location(m[2])&&!time(m[2])))continue;
  const k=m[2].trim();definitions.set(k,definitions.has(k)?null:m[3]);
 }
 const prior=new Map();for(const line of String(previous||'').split(/\r?\n/u)){const m=line.match(row);if(m)prior.set(m[2].trim(),prior.has(m[2].trim())?null:m[3]);}
 const clockToken=/^(\s*)(?:(當前時間|目前時間|現在時間|故事時間|時間)(\s*[:：]?\s*))?(?:(凌晨|清晨|早上|上午|中午|下午|傍晚|黃昏|晚上|夜晚|深夜|半夜)(\s*[:：]?\s*))?([01]?\d|2[0-3])(\s*[:：]\s*)([0-5]\d)(\s*)$/u;
 const periodFor=(p)=>/^(?:上午|下午)$/u.test(p)?(h<12?'上午':'下午'):
  h<5?'凌晨':h<7?'清晨':h<12?'早上':h<13?'中午':h<17?'下午':h<19?'傍晚':h<23?'晚上':'深夜';
 const fix=(value,old,def,requireCue)=>{
  const m=value.match(clockToken);if(!m||(requireCue&&!m[2]&&!m[4]))return value;
  const oldMatch=String(old||'').match(clockToken);
  const period=m[4];
  // Retain a 24h convention when explicitly authored or evidenced by the
  // previous display. Otherwise a daypart-prefixed clock uses 12h notation.
  const uses24=/24\s*小時制|二十四小時制|24h/iu.test(def||'')||Number(oldMatch?.[6]||0)>12||(!oldMatch&&Number(m[6])>12);
  const hour=period&&!uses24?(h%12||12):h;
  return m[1]+(m[2]?m[2]+m[3]:'')+(period?periodFor(period)+m[5]:'')+
   String(hour).padStart(period&&!uses24?(/^0\d$/u.test(oldMatch?.[6]||m[6])?2:1):m[6].length,'0')+m[7]+PAD(min)+m[9];
 };
 const parens=/([（(])([^（）()\n]{1,80})([）)])/gu;
 return String(status||'').split(/\r?\n/u).map(line=>{
  const m=line.match(row);if(!m)return line;const k=m[2].trim(),def=definitions.get(k);
  if(def==null)return line;const old=prior.get(k)||'';
  if(location(k)){
   const matches=[...m[3].matchAll(parens)].filter(x=>{const q=x[2].match(clockToken);return q&&(q[2]||q[4]);});
   if(matches.length!==1)return line;
   const oldMatches=[...old.matchAll(parens)].filter(x=>{const q=x[2].match(clockToken);return q&&(q[2]||q[4]);});
   const x=matches[0],value=fix(x[2],oldMatches.length===1?oldMatches[0][2]:'',def,true);
   return m[1]+m[3].slice(0,x.index)+x[1]+value+x[3]+m[3].slice(x.index+x[0].length);
  }
  // Earlier guards may already have overwritten digits with 24h notation;
  // correct a stale daypart on a simple time-only row without altering prose.
  if(time(k)&&m[3].match(clockToken)?.[4])return m[1]+fix(m[3],old,def,false);
  return line;
 }).join('\n');
}
function alignCreatorClockDisplay(template,status,previous,clock,options={}){
 if(!clock)return status;
 const prior=authoredClockRows(template,previous),current=authoredClockRows(template,status);
 const lines=String(status||'').split(/\r?\n/u);
 const period=/凌晨|清晨|早上|上午|中午|下午|傍晚|黃昏|晚上|夜晚|深夜|半夜/u;
 const branch=/([子丑寅卯辰巳午未申酉戌亥])時(\s*[一二三四五六七八]刻)?/u;
 const numeric=/([01]?\d|2[0-3])([:：])([0-5]\d)(?!\d)/u;
 const lunar=/((?:[\p{Script=Han}]{1,12}(?:元|[零〇一二兩三四五六七八九十百千\d]{1,8})年\s*[・·，,、\s-]*)?[零〇一二兩三四五六七八九十\d]{1,4}月\s*[・·，,、\s-]*)([初廿卅零〇一二兩三四五六七八九十\d]{1,4})(日?)(?=\s*[・·，,、\s-]*[子丑寅卯辰巳午未申酉戌亥]時)/u;
 const days=options.regenerate?0:Math.max(0,Number(options.backendDaysElapsed)||0);
 const h=clock.hour,min=clock.minute;
 const part=h<5?'凌晨':h<7?'清晨':h<12?'早上':h<13?'中午':h<17?'下午':h<19?'傍晚':h<23?'晚上':'深夜';
 for(const r of current){const matches=prior.filter(x=>x.key===r.key);if(matches.length!==1)continue;const old=matches[0].body;let body=r.body;
  // Keep creator's *previous* display style (branch, numeric, or plain daypart).
  if(branch.test(old)){
    const oldBranch=old.match(branch);const b=branchOfHour(h);const offset=(h*60+min+60)%120;
    const replacement=b+'時'+(oldBranch[2]?oldBranch[2].replace(/[一二三四五六七八]/u,'一二三四五六七八'[Math.floor(offset/15)]):'');
    if(branch.test(body))body=body.replace(branch,replacement);else if(numeric.test(body))body=body.replace(numeric,replacement);else if(period.test(body))body=body.replace(period,replacement);else continue;
    const a=old.match(lunar),n=body.match(lunar);if(a&&n&&!options.absoluteCalendarOverride){const raw=a[2],v=raw.replace(/^初/u,'').replace(/^廿/u,'二十').replace(/^卅/u,'三十');const day=parseDayNumber(v);if(day&&day+days<=29){const num=day+days;const fmt=/^\d+$/u.test(raw)?String(num).padStart(raw.length,'0'):((raw.startsWith('初')&&num<=10?'初':'')+chineseDay(num));body=body.replace(lunar,()=>a[1]+fmt+a[3]);}else if(days===0)body=body.replace(lunar,()=>a[0]);}
  }else if(numeric.test(old)&&numeric.test(body)&&!/(?:紀元|紀年|星曆)/u.test(old)){body=body.replace(numeric,(_,a,sep)=>String(h).padStart(a.length,'0')+sep+PAD(min));}
  else if(!numeric.test(old)&&period.test(old)&&!/(?:紀元|紀年|星曆)/u.test(old)){
    const oldPart=old.match(period)[0];const compatible=(/早上|上午/u.test(oldPart)&&h>=7&&h<12)||(/傍晚|黃昏/u.test(oldPart)&&h>=17&&h<19)||(/晚上|夜晚/u.test(oldPart)&&h>=19&&h<23);
    const val=compatible?oldPart:part;if(numeric.test(body))body=body.replace(numeric,val);else if(period.test(body))body=body.replace(period,val);
  }
  lines[r.index]=r.prefix+body;
 }
 return alignExplicitDisplayClock(template,lines.join('\n'),previous,clock);
}

// V4: a confirmed player branch-time setter has a single authoritative
// current time. Correct only the opening narrator's explicit scene timestamp,
// never NPC dialogue, later scenes, recollections, promises or appointments.
function ancientQuarterText(clock){
 if(!clock||!Number.isInteger(clock.hour)||clock.hour<0||clock.hour>23||
    !Number.isInteger(clock.minute)||clock.minute<0||clock.minute>59)return '';
 return branchOfHour(clock.hour)+'時'+'一二三四五六七八'[Math.floor(((clock.hour*60+clock.minute+60)%120)/15)]+'刻';
}
function alignOpeningAncientNarration(segments,clock,confirmed=false){
 const unchanged={changed:false,oldTime:'',newTime:''};
 if(!confirmed||!Array.isArray(segments)||!segments.length)return unchanged;
 const opening=segments[0],exact=ancientQuarterText(clock);
 if(!opening||opening.kind!=='narrator'||opening.isStatusBar||!exact)return unchanged;
 const text=String(opening.text||'');
 // A bare leading time followed by punctuation is a scene timestamp, as is
 // a leading explicit present-time statement. Do not match later clauses.
 const match=text.match(/^(\s*(?:(?:此刻|現在|現下|當下|此時|目前)\s*(?:已經|已|正|剛)?\s*(?:是|為|到(?:了)?|至)?\s*)?(?:(?:[\p{Script=Han}]{1,12}[元零〇一二兩三四五六七八九十百千\d]{1,8}年\s*[・·、，,\s]*)?[零〇一二兩三四五六七八九十\d]{1,4}月\s*[・·、，,\s]*[初廿卅零〇一二兩三四五六七八九十\d]{1,4}(?:日|號)?\s*[・·、，,\s]+)?)([子丑寅卯辰巳午未申酉戌亥]時(?:\s*[一二三四五六七八]刻)?)(?=[ \t]*[，,。；;：:\n])/u);
 if(!match)return unchanged;
 // An introductory time followed by an explicit past/future/conditional
 // qualifier is ambiguous, so do not rewrite it.
 const tail=text.slice(match[0].length).replace(/^[\s，,。；;：:]+/u,'');
 if(/^(?:原本|原定|預定|預計|約定|曾經|回憶|回想|想起|當年|昨日|昨天|昨夜|明日|明天|假如|如果|若|尚未|未到|之前|之後)/u.test(tail))return unchanged;
 const oldTime=match[2];
 if(oldTime===exact||(!/刻/u.test(oldTime)&&oldTime===exact.slice(0,2)))return unchanged;
 opening.text=match[1]+exact+text.slice(match[0].length);
 return {changed:true,oldTime,newTime:exact};
}

// V3 final ancient-clock delivery. Earlier guards use exact authored labels;
// emoji variation selectors/Markdown alone must not disable the clock. Only
// a uniquely authored, already visible current-time row is eligible. This
// never inserts a field, changes visibility, or adopts a narrator's time.
function alignCommittedAncientStatus(template,status,previous,clock,options={}){
 const original=String(status||'');
 const result=(value,keys=[],changed=0)=>({status:value,keys,changed});
 if(!clock||!Number.isInteger(clock.hour)||clock.hour<0||clock.hour>23||
   !Number.isInteger(clock.minute)||clock.minute<0||clock.minute>59)return result(original);
 const row=/^(\s*([^：:\n]{1,60})[：:][ \t]*)(.*)$/u;
 const normalizeKey=value=>String(value||'').normalize('NFKC')
   .replace(/[\p{Extended_Pictographic}\uFE0E\uFE0F\u200D*_`#>\s]/gu,'');
 const eligible=key=>/^(?:(?:當前|目前|現在|故事|劇情|本輪|當下)?(?:時辰|時間|時刻)|日期(?:及|與|[/／])?時間)$/u.test(key);
 const collect=value=>String(value||'').split(/\r?\n/u).map((line,index)=>{
   const m=line.match(row);if(!m)return null;
   const key=normalizeKey(m[2]);return eligible(key)?{index,key,prefix:m[1],body:m[3]}:null;
 }).filter(Boolean);
 const authored=collect(template), oldRows=collect(previous), current=collect(original);
 const branch=/[子丑寅卯辰巳午未申酉戌亥]時(?:\s*[一二三四五六七八]刻)?/gu;
 const count=value=>[...String(value||'').matchAll(branch)].length;
 const lines=original.split(/\r?\n/u);const keys=[];let changed=0;
 for(const r of current){
   if(options.allowedKeys&&!options.allowedKeys.includes(r.key))continue;
   if(authored.filter(x=>x.key===r.key).length!==1 ||current.filter(x=>x.key===r.key).length!==1)continue;
   const old=oldRows.filter(x=>x.key===r.key);
   if(old.length>1||count(r.body)!==1)continue;
   // A previous unambiguous branch row supplies the existing calendar and
   // quarter style. Without one, only an explicit player branch directive
   // permits correcting an already visible branch, not inventing a date.
   const hasPrior=old.length===1&&count(old[0].body)===1;
   if(!hasPrior&&!options.explicitAncient)continue;
   const prior=hasPrior?old[0].body:r.body;
   const prefix=r.key+'：';
   const aligned=alignCreatorClockDisplay(prefix,prefix+r.body,prefix+prior,clock,
      {...options,absoluteCalendarOverride:!hasPrior||options.absoluteCalendarOverride});
   const body=aligned.slice(prefix.length);
   keys.push(r.key);
   if(body!==r.body){lines[r.index]=r.prefix+body;changed++;}
 }
 return result(changed?lines.join('\n'):original,keys,changed);
}

function protectAdditionalDayCounters(template,status,previous,days=0){
 const row=/^(\s*([^：:\n]{1,60})[：:][ \t]*)(.*)$/u;
 const names=new Set(String(template||'').split(/\r?\n/u).map(l=>l.match(row)?.[2]?.trim()).filter(Boolean));
 const prev=new Map();for(const line of String(previous||'').split(/\r?\n/u)){const m=line.match(row);if(!m||!names.has(m[2].trim()))continue;const k=m[2].trim();prev.set(k,prev.has(k)?null:m[3]);}
 return String(status||'').split(/\r?\n/u).map(line=>{const m=line.match(row);if(!m)return line;const k=m[2].trim(),old=prev.get(k);if(!old||/(?:倒數|剩餘|剩下|期限|距離|冷卻|任務|活動|簽到|挑戰|年齡)/u.test(k))return line;
  const named=/(?:天數|日數|日序|紀日|\bday\s*count\b)/iu.test(k),time=/(?:時間|日期|紀元|天數|日數|日序|📅|\b(?:time|date|day)\b)/iu.test(k);
  if(time&&/^\s*Day\s+\d{1,5}\b/iu.test(old)&&/^\s*Day\s+\d{1,5}\b/iu.test(m[3])){const n=old.match(/Day\s+(\d+)/iu)[1];return m[1]+m[3].replace(/(Day\s+)\d+/iu,(_,prefix)=>prefix+String(Number(n)+days).padStart(n.length,'0'));}
  if(named){const a=old.match(/^\s*(\d{1,5})(\s*[天日])?\s*$/u),b=m[3].match(/^\s*(\d{1,5})(\s*[天日])?\s*$/u);if(a&&b)return m[1]+String(Number(a[1])+days).padStart(a[1].length,'0')+(a[2]||'');}
  return line;}).join('\n');
}
// Only unambiguous creator numeric era rows are eligible for arithmetic anchor recovery.
function numericEraStatusClock(template,status){
 const rows=authoredClockRows(template,status).filter(r=>/(?:紀元|紀年|星曆)\s*\d+年/u.test(r.body));if(rows.length!==1)return null;
 if(/(?:每月\s*\d+\s*[天日]|每年\s*\d+\s*個?月|非公曆|非公历|自訂曆法)/u.test(String(template||'')))return null;
 const m=rows[0].body.match(/(?:紀元|紀年|星曆)\s*(\d{1,6})年\s*[・·，,、-]*\s*(\d{1,2})\s*月\s*(\d{1,2})\s*日\s*([01]?\d|2[0-3])[:：]([0-5]\d)/u);if(!m)return null;
 const clock=normalize({year:Number(m[1]),month:Number(m[2]),day:Number(m[3]),hour:Number(m[4]),minute:Number(m[5]),yearKnown:false,dateKnown:false});return clock;
}

function storyClockTimestamp(c,dateOnly=false){return utcDate(c.year,c.month,c.day,dateOnly?0:c.hour,dateOnly?0:c.minute).getTime();}

function alignInlineDayCountdowns(template,status,previous,days=0){
 const rows=authoredClockRows(template,status),prior=authoredClockRows(template,previous),definitions=authoredClockRows(template,template);
 const lines=String(status||'').split(/\r?\n/u);
 const inline=/((?:距(?:離)?[^（）()\n｜|：:]{1,40}[：:]\s*|[^（）()\n｜|：:]{1,30}倒數\s*[:：]?\s*))(\d{1,5}|[零〇一二兩三四五六七八九十百千]{1,8})(\s*[天日])/gu;
 const tokens=body=>[...String(body||'').matchAll(inline)];
 for(const r of rows){const a=prior.filter(x=>x.key===r.key),def=definitions.filter(x=>x.key===r.key);if(a.length!==1||def.length!==1)continue;
  const known=tokens(def[0].body),old=tokens(a[0].body);if(!old.length||!known.length)continue;
  const body=r.body.replace(inline,(full,prefix,n,suffix)=>{const match=old.filter(x=>x[1]===prefix);if(match.length!==1||!known.some(x=>x[1]===prefix))return full;const value=parseDayNumber(match[0][2]);if(!Number.isInteger(value))return full;const next=Math.max(0,value-days);const shown=/^\d+$/u.test(match[0][2])?String(next).padStart(match[0][2].length,'0'):next===0?'零':chineseDay(next);return prefix+shown+suffix;});
  lines[r.index]=r.prefix+body;
 }
 return lines.join('\n');
}

// Shared input adapters keep native date/relative parsers authoritative.
// Remove dialogue and non-current scene clauses before interpreting time.
// Do not use object names, dates inside quotations, or status text as commands.
function clockInputScope(value){
 const raw=String(value||'').normalize('NFKC').replace(/「[^」]*」|『[^』]*』|“[^”]*”|"[^"\n]*"/gu,' ');
 const blocked=/(?:如果|假如|假設|假设|假使|倘若|回憶|回忆|回想|想起|夢見|梦见|夢裡|梦里|曾經|曾经|當年|当年|以前|打算|計畫|计划|預計|预计|預定|预定|約定|约定|約好|约好|希望|等到|還沒|还没|尚未|假裝|假装|比喻|(?:會不會|会不会)|[?？])/u;
 return raw.split(/(?<=[。！？!?；;\n])/u).filter(c=>!blocked.test(c)).join('\n').trim();
}

function resolveClock(previous,player,advanceMinutes=3,maxNaturalMinutes=5,options={}) {
 player=clockInputScope(player);
 const exact=universalTime.exactSceneTime(player);
 if(exact){const base=normalize(previous)||{year:2000,month:1,day:1,dateKnown:false,yearKnown:false,hour:8,minute:0};const target=exact.nextDay?addMinutes(base,1440):base;return {clock:{...target,hour:exact.hour,minute:exact.minute},reason:exact.nextDay?'player_next_day':'player_time_override'};}
 const result=resolveClockNative(previous,player,advanceMinutes,maxNaturalMinutes,options);
 if(result.reason!=='normal_turn' && result.reason!=='unknown')return result;
 const cue=universalTime.sceneDirective(player);
 if(!cue)return result;
 const resolved=resolveClockNative(previous,cue,advanceMinutes,maxNaturalMinutes,options);
 return resolved.reason==='normal_turn'||resolved.reason==='unknown'?result:resolved;
}
function resolveFictionalClock(previous,player,minutes=3,options={}) {
 player=clockInputScope(player);
 const exact=universalTime.exactSceneTime(player);
 if(exact){const base=normalizeFictionalClock(previous);if(!base)return null;return {...(exact.nextDay?addFictionalMinutes(base,1440):base),hour:exact.hour,minute:exact.minute};}
 // Native resolution is preferred if the same input has an explicit command.
 const probe=resolveClockNative({year:2000,month:1,day:1,hour:8,minute:0,dateKnown:false},player,minutes,5,options);
 const cue=(probe.reason==='normal_turn'||probe.reason==='unknown')?universalTime.sceneDirective(player):'';
 return resolveFictionalClockNative(previous,cue||player,minutes,options);
}
function alignCommittedTimeRows(template,status,previous,clock,options={}) {
 const ancient=alignCommittedAncientStatus(template,status,previous,clock,options);
 const numeric=universalTime.alignRows(template,ancient.status,previous,clock,options);
 return {status:numeric.status,keys:[...new Set([...ancient.keys,...numeric.keys])],changed:ancient.changed+numeric.changed};
}
function alignOpeningTimeNarration(segments,clock,confirmed=false) {
 const ancient=alignOpeningAncientNarration(segments,clock,confirmed);
 return ancient.changed?ancient:universalTime.alignOpeningNumeric(segments,clock,confirmed);
}

// Apply only before a committed/generated turn exists. Preserve fictional day,
// explicit ancient calendar, and all existing persisted clocks.
function openingWorldClock(world,roomId,previous,fictional,anchor){
 if(!anchor)return {calendar:previous,fictional};
 const hm={hour:anchor.hour,minute:anchor.minute};
 if(fictional)return {calendar:null,fictional:normalizeFictionalClock({...fictional,...hm})};
 if(detectTimeStyle(world)==='ancient')return {calendar:normalize({...(previous||{year:2000,month:1,day:1,yearKnown:false,dateKnown:false}),...hm}),fictional:null};
 if(anchor.dateKnown)return {calendar:normalize(anchor),fictional:null};
 const seed=previous||initialStoryClock(world,roomId);
 return {calendar:normalize({...seed,...hm}),fictional:null};
}

module.exports={chooseOpeningClock:universalTime.chooseOpeningClock,alignOpeningAnchorNarration:universalTime.alignOpeningAnchorNarration,openingWorldClock,alignEmojiClockRows:universalTime.alignEmojiClockRows,alignCommittedTimeRows,alignOpeningTimeNarration,sceneDirective:universalTime.sceneDirective,narratedSceneCut:universalTime.narratedSceneCut,nextDayMorningPolicy:universalTime.nextDayMorningPolicy,explicitDaypartTransition,ancientQuarterText,alignOpeningAncientNarration,alignCommittedAncientStatus,explicitPlayerClockSetting,alignInlineDayCountdowns,storyClockTimestamp,numericEraStatusClock,protectAdditionalDayCounters,relativeSceneCut,explicitNextDayTransition,ancientStatusTime,alignCreatorClockDisplay,explicitSceneElapsedMinutes,advanceCreatorNumericEra,explicitAiNarratedElapsedMinutes,normalize,label,addMinutes,resolveClock,creatorInitialCalendar,initialStoryClock,parseStatusClock,enforceStatusTime,detectTimeStyle,branchOfHour,displayTime,timePresentationDirective,creatorTimePolicy,advanceForWorld,normalizeFictionalClock,parseFictionalTime,parseFictionalDaypart,parseFictionalStatusAnchor,displayFictionalClock,resolveFictionalClock,preserveOpaqueCreatorCalendar,isExplicitCreatorCalendarTransition,explicitPlayerAncientTime,reconcileExplicitPlayerAncientTime,protectHourglassStoryDate,advanceCreatorOrdinal24hCalendar,enforceCreatorTimeAuthority,protectCreatorStoryDayOrdinal,creatorOrdinalTimeRules,advanceCreatorOrdinalTimeHead,reconcileExplicitAncientSceneTime,advanceCreatorAncientDisplay};
