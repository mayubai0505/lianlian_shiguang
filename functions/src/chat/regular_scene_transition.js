'use strict';
// Regular characters only: explicit completed player stage directions.
const norm=s=>String(s||'').normalize('NFKC');
const unsafe=/(?:如果|假如|假設|回憶|回想|想起|夢見|夢裡|打算|預計|計畫|希望|約好|約定|等到|等著|尚未|還沒|曾經|以前|明天要|會不會|[?？])/u;
const num=s=>{if(/^\d+$/u.test(s))return +s;const map='零一二三四五六七八九';s=s.replace(/[兩两]/gu,'二');if(s.includes('十')){const [a,b]=s.split('十');return (a?map.indexOf(a):1)*10+(b?map.indexOf(b):0);}return map.indexOf(s);};
// REGULAR_EXPLICIT_CLAUSE_V2: completed current-scene clock statements.
// Strict full clause matching, not a time mention inside dialogue or a plan.
function declaredClockV2(clause){
 const m=norm(clause).trim().match(/^(?:(隔天|隔日|翌日|次日|第二天)的?\s*)?(?:(?:現在|现在|目前|此刻|此時|此时|當下|当下)(?:的)?(?:故事|劇情|剧情|場景|场景)?(?:時間|时间)?\s*(?:是|為|为|已經|已经|到了|到|來到了?|来到了?)?|(?:故事|劇情|剧情|場景|场景)?(?:時間|时间|時光|时光)\s*(?:已經|已经|已)?\s*(?:來到了?|来到了?|到了?|進入了?|进入了?|跳到了?|跳至|推進到了?|推进到了?|設定為|设定为|改成|改為|改为|是|為|为|:))\s*(?:(凌晨|清晨|早晨|早上|上午|中午|午後|午后|下午|傍晚|黃昏|黄昏|晚上|夜晚|深夜|半夜)\s*)?(\d{1,2}|[零〇一二兩两三四五六七八九十]{1,3})\s*(?::\s*([0-5]\d)|[點点時时]\s*(?:(半)|(\d{1,2}|[零〇一二兩两三四五六七八九十]{1,3})\s*分?)?)\s*(?:整|了)?$/u);
 if(!m)return null;
 const n=s=>num(String(s).replace(/〇/gu,'零'));
 let hour=n(m[3]);const minute=m[5]?30:m[4]!==undefined?Number(m[4]):m[6]!==undefined?n(m[6]):0;const period=m[2]||'';
 if(!Number.isInteger(hour)||!Number.isInteger(minute)||hour<0||hour>23||minute<0||minute>59)return null;
 if(/^(?:下午|午後|午后|傍晚|黃昏|黄昏|晚上|夜晚|深夜|中午)$/u.test(period)&&hour<12)hour+=12;
 if(/^(?:凌晨|清晨|早晨|早上|上午|半夜)$/u.test(period)){if(hour===12)hour=0;if(hour>=12)return null;}
 return {hour,minute,nextDay:Boolean(m[1])};
}
// REGULAR_RELATIVE_CLOCK_V3: deterministic completed-scene durations.
// Durations are calculated from the committed clock, not the model's guess.
const relativePrefixV3=/^(?:(?:故事|劇情|剧情|場景|场景|鏡頭|镜头|畫面|画面)?(?:時間|时间|時光|时光)|故事|劇情|剧情|場景|场景|鏡頭|镜头|畫面|画面)?\s*(?:已經|已经|已)?\s*(?:過(?:了|去)?|过(?:了|去)?|經過了?|经过了?|推進(?:了|至|到)?|推进(?:了|至|到)?|流逝了?|跳過了?|跳过了?|快轉了?|快转了?|往後推(?:進)?|往后推(?:进)?)\s*/u;
const relativeUnsafeV3=/(?:假如|假設|假设|假使|倘若|如果|回憶|回忆|回想|想起|夢見|梦见|夢裡|梦里|以前|曾經|曾经|當年|当年|打算|計畫|计划|預計|预计|希望|約好|约好|約定|约定|等到|等著|等着|還沒|还没|尚未|[?？])/u;
const futureTailV3=/^(?:請|请|要|將|将|會|会|可能|應該|应该|預計|预计|打算|計畫|计划|希望|記得|记得|提醒|再(?:來|来|找|叫|打|見|见|聯絡|联络)|(?:我們|我们|你|妳|我|他|她|兩人|两人)\s*(?:要|將|将|會|会|打算|記得|记得|再(?:來|来|找|叫|打|見|见))|見面|见面|見$|见$|等我|叫我)/u;
function durationNumberV3(s){
 if(/^\d+(?:\.\d+)?$/u.test(s))return Number(s);
 if(s==='半')return .5;
 s=s.replace(/[兩两]/gu,'二').replace(/〇/gu,'零');
 const digits='零一二三四五六七八九';
 if(!/[十百千萬万]/u.test(s))return [...s].every(x=>digits.includes(x))?Number([...s].map(x=>digits.indexOf(x)).join('')):NaN;
 let total=0,part=0,digit=null,last=10000;
 for(const x of s){
  if(digits.includes(x)){digit=digits.indexOf(x);continue;}
  if(x==='萬'||x==='万'){total+=(part+(digit??0)||1)*10000;part=0;digit=null;last=10000;continue;}
  const u={十:10,百:100,千:1000}[x];if(!u||u>=last)return NaN;
  part+=(digit??1)*u;digit=null;last=u;
 }
 return total+part+(digit??0);
}
function relativeDurationV3(clause){
 let s=norm(clause).trim().replace(/[。！!]+$/u,'').trim();
 if(!s||relativeUnsafeV3.test(s)||s.length>240)return null;
 // Support a duration immediately followed by a clearly completed action.
 const attached=s.match(/^(.+?(?:過後|过后|之後|之后|以後|以后|後|后))\s*((?:自己|我們|我们|兩人|两人|我|他|她)?\s*(?:終於|终于|已經|已经|便|就)?\s*(?:抵達|抵达|到了|走進|走进|回到|離開|离开|醒來|醒来|起床|下車|下车|回家了|出門了|出门了|結束了|结束了).*)$/u);
 if(attached&&!futureTailV3.test(attached[2]))s=attached[1];
 const prefix=s.match(relativePrefixV3);if(prefix)s=s.slice(prefix[0].length);
 const suffix=s.match(/\s*(?:過後|过后|之後|之后|以後|以后|後|后|過去了|过去了|過了|过了|流逝了)\s*$/u);
 if(suffix)s=s.slice(0,suffix.index);
 if(!prefix&&!suffix)return null;
 s=s.replace(/^(?:大約|大约|大概|約莫|约莫|差不多|約|约|將近|将近|近)\s*/u,'');
 const token=/\s*(\d+(?:\.\d+)?|[零〇一二兩两三四五六七八九十百千萬万]+|半)\s*(?:[個个]\s*)?(半\s*)?(小時|小时|鐘頭|钟头|時辰|时辰|分鐘|分钟|分|星期|禮拜|礼拜|週|周|天|日|月|年)\s*(半)?/uy;
 let at=0,months=0,minutes=0,count=0;
 while(at<s.length){
  token.lastIndex=at;const m=token.exec(s);if(!m)return null;
  if(m[2]&&m[4])return null;
  const n=durationNumberV3(m[1])+(m[2]||m[4]?0.5:0);
  if(!Number.isFinite(n)||n<=0)return null;
  const unit=m[3];
  if(unit==='年'||unit==='月')months+=n*(unit==='年'?12:1);
  else minutes+=n*({'小時':60,'小时':60,'鐘頭':60,'钟头':60,'時辰':120,'时辰':120,'分鐘':1,'分钟':1,'分':1,'星期':10080,'禮拜':10080,'礼拜':10080,'週':10080,'周':10080,'天':1440,'日':1440}[unit]);
  at=token.lastIndex;if(++count>8)return null;
  const rest=s.slice(at);const sep=rest.match(/^\s*(?:又|零|和|及|加上)?\s*/u);at+=sep[0].length;
 }
 // Whole-minute and whole-calendar-month resolution, matching stored clock.
 if(!count||!Number.isSafeInteger(minutes)||!Number.isSafeInteger(months)||months>119988||minutes>5259490000||(!months&&!minutes))return null;
 return {months,minutes};
}
function addRelativeV3(base,duration){
 if(!base||![base.year,base.month,base.day,base.hour,base.minute].every(Number.isInteger))return null;
 const d=new Date(0);d.setUTCFullYear(base.year,base.month-1,1);d.setUTCHours(base.hour,base.minute,0,0);
 d.setUTCMonth(d.getUTCMonth()+duration.months);
 const end=new Date(d);end.setUTCMonth(end.getUTCMonth()+1,0);
 d.setUTCDate(Math.min(base.day,end.getUTCDate()));
 d.setUTCMinutes(d.getUTCMinutes()+duration.minutes);
 const year=d.getUTCFullYear();if(!Number.isFinite(d.getTime())||year<100||year>9999)return null;
 return {...base,year,month:d.getUTCMonth()+1,day:d.getUTCDate(),hour:d.getUTCHours(),minute:d.getUTCMinutes()};
}
function relativeOutsideStageV3(text){
 const clean=text.trim();if(!clean||relativeUnsafeV3.test(clean))return false;
 const clauses=clean.split(/[，,。；;！!\n]+/u).map(s=>s.trim()).filter(Boolean);
 return Boolean(clauses[0]&&relativeDurationV3(clauses[0])&&!futureTailV3.test(clauses[1]||''));
}

const dayAdd=(c,n)=>{const d=new Date(Date.UTC(c.year,c.month-1,c.day+n));return {...c,year:d.getUTCFullYear(),month:d.getUTCMonth()+1,day:d.getUTCDate()};};
const minuteOf=(h,m)=>h*60+m;
const placeKey=s=>norm(s).replace(/[\s・·，,]/gu,'').replace(/[零一二三四五六七八九]/gu,x=>String('零一二三四五六七八九'.indexOf(x)));
function resolveRegularPlayerScene(base,message){
 if(!base||!base.dateKnown||!base.yearKnown)return null;
 const input=norm(message);if(input.length>10000||/^[「『“"]|^\s*\(\s*(?:如果|假設|回憶|回想|夢見)/u.test(input.trim()))return null;
 // Ignore quoted dialogue; only parenthesized, completed stage directions.
 const unquoted=input.replace(/「[^」]*」|『[^』]*』|“[^”]*”|"[^"\n]*"/gu,' ');
 const stages=[];
 // Ordered outside scene clauses and parenthesized stage directions.
 for(const m of unquoted.matchAll(/\(([^()\n]{1,1500})\)|[^()\n]+/gu)){
   if(m[1]!==undefined)stages.push(m[1]);
   else if(relativeOutsideStageV3(m[0])||declaredClockV2(m[0].trim()))stages.push(m[0]);
 }
 // A standalone, unquoted current-time statement is also a scene instruction.
 if(!stages.length && declaredClockV2(input.trim()))stages.push(input.trim());
 const otherCalendarCue=/(?:隔天|隔日|翌日|次日|第二天|明天|後天|后天|禮拜|礼拜|星期|[週周][一二三四五六日天]|(?:\d{4}\s*年|\d{1,2}\s*月\s*\d{1,2}\s*[日號号])|(?:過了|过了|經過|经过|推進|推进)\s*(?:半|[\d一二兩两三四五六七八九十百千]+)\s*(?:個?月|年|天|日)|(?:半|[\d一二兩两三四五六七八九十百千]+)\s*(?:個?月|年|天|日)後)/u.test(input);
 let day=null,hm=null,place='',detail='',conflict=false,explicitDay=false,relativeApplied=false;
 const hmRe=/(?:(凌晨|清晨|早晨|早上|上午|中午|下午|傍晚|晚上|深夜)\s*)?(\d{1,2}|[零一二兩三四五六七八九十]{1,3})\s*(?::([0-5]\d)|[點时時](?:(半)|([0-5]?\d)\s*分)?)\s*(?:整)?$/u;
 for(const stage of stages){
   if(unsafe.test(stage)||relativeUnsafeV3.test(stage))continue;
   const clauses=stage.split(/[，,。；;]+/u).map(s=>s.trim()).filter(Boolean);
   let observed=false;
   for(let ci=0;ci<clauses.length;ci++){
     const clause=clauses[ci];
     // An explicitly completed relative duration has priority over natural turns.
     // Keep the existing weekday-conflict path for combined date/weekday clauses.
     const delta=relativeDurationV3(clause);
     if(delta && (!/(?:隔天|隔日|翌日|次日|第二天)/u.test(input)||explicitDay) && !/\d{4}\s*年|\d{1,2}\s*月\s*\d{1,2}\s*[日號号]/u.test(input) && !futureTailV3.test(clauses[ci+1]||'')){
       const start={...(day||base),...(hm||{hour:base.hour,minute:base.minute})};
       const next=addRelativeV3(start,delta);
       if(next){
         day=next;if(hm||delta.minutes%1440!==0)hm={hour:next.hour,minute:next.minute};relativeApplied=true;
         explicitDay=explicitDay||Boolean(delta.months)||next.year!==base.year||next.month!==base.month||next.day!==base.day;
         observed=false;continue;
       }
     }
     const elapsed=clause.match(/^(?:(?:時間|時光|劇情|場景)\s*)?(?:過了|經過了?|已過了?)\s*(\d{1,3}|[一二兩三四五六七八九十]{1,3})\s*(?:天|日)(?:\s*(?:已經|就|終於)?\s*(?:到了|來到|已是)\s*(?:這個?|本|下個?)?\s*(?:禮拜|星期|週|周)([一二三四五六日天]))?$/u);
     const weekday=elapsed?.[2]||clause.match(/^(?:(?:時間|時光|劇情|場景)\s*)?(?:已經|終於)?\s*(?:到了|來到|已是)\s*(?:這個?|本)?\s*(?:禮拜|星期|週|周)([一二三四五六日天])$/u)?.[1];
     if(elapsed||weekday){
       const start=day||base;const n=elapsed?num(elapsed[1]):null;if(elapsed&&(!Number.isInteger(n)||n<1||n>366))continue;
       let candidate=elapsed?dayAdd(start,n):start;
       if(weekday){const w=weekday==='天'?0:'日一二三四五六'.indexOf(weekday);const current=new Date(Date.UTC(candidate.year,candidate.month-1,candidate.day)).getUTCDay();
         if(current!==w){if(elapsed)conflict=true;candidate=dayAdd(candidate,(w-current+7)%7);}
         else if(!elapsed&&!explicitDay)candidate=dayAdd(candidate,7);
       }
       day=candidate;explicitDay=true;observed=false;continue;
     }
     // Do not replace an unresolved date transition with an hour-only guess.
     const declared=declaredClockV2(clause);
     if(declared && (!otherCalendarCue||explicitDay||declared.nextDay)){
       if(declared.nextDay){day=dayAdd(day||base,1);explicitDay=true;}
       hm={hour:declared.hour,minute:declared.minute};observed=false;continue;
     }
     if(/^(?:(?:我|自己|我們)\s*)?(?:看了(?:一下)?時間|看了(?:一下)?手錶|看了(?:一下)?時鐘|確認(?:了)?時間|現在(?:的時間)?(?:是)?|此刻|時間是)$/u.test(clause)){observed=true;continue;}
     const arrival=clause.match(/^(?:(?:我|自己|我們|兩人)\s*)?(?:已經|終於)?(?:到了|抵達了?|來到|走到)\s*([^\d:，,。；;]{1,45}?)(?=\s*(?:(?:凌晨|清晨|早晨|早上|上午|中午|下午|傍晚|晚上|深夜)\s*)?\d{1,2}\s*(?::|點|時)|$)/u);
     let timeText=clause;
     if(arrival){const p=arrival[1].trim();if(p&&!/^(?:禮拜|星期|週|周|早上|上午|下午|晚上|凌晨|中午|隔天|第二天)/u.test(p)&&!/[「」『』()]/u.test(p)){place=p;detail='';timeText=clause.slice(arrival[0].length).trim();}}
     const m=timeText.match(hmRe);
     if(m && (arrival||observed||(explicitDay&&m.index===0&&m[1]))){let h=num(m[2]),min=m[4]?30:Number(m[3]??m[5]??0);if(/下午|傍晚|晚上|深夜/u.test(m[1]||'')&&h<12)h+=12;if(/凌晨|清晨|早晨|早上|上午/u.test(m[1]||'')&&h===12)h=0;
       if(h>=0&&h<24&&min>=0&&min<60){if(!explicitDay&&!hm&&minuteOf(h,min)<minuteOf(base.hour,base.minute)){observed=false;continue;}if(!hm||minuteOf(h,min)>=minuteOf(hm.hour,hm.minute))hm={hour:h,minute:min};}}
     const at=clause.match(/^(?:(?:我|自己|我們)\s*)?(?:站在|位於|等在)\s*([零一二兩三四五六七八九十\d]+號出口)$/u);
     if(place&&at)detail=at[1];
     observed=false;
   }
 }
 if(!explicitDay&&!hm)return null;
 const clock={...(day||base),...(hm||{hour:base.hour,minute:base.minute})};
 return {clock,reason:relativeApplied?'player_explicit_elapsed_v3':explicitDay?'player_completed_calendar_scene':'player_completed_timed_scene',location:place?(place+(detail&&!placeKey(place).includes(placeKey(detail))?detail:'')):'',conflict};
}
// A player arrival is not a future appointment. Prefer a later model location
// only if it is distinct from the prior scene and evidenced by the actual reply.
function resolvedRegularLocation(scene,model,prior,narrative){
 const p=scene?.location;if(!p)return model;
 const body=placeKey(String(narrative||'').split(/\r?\n/u).filter(line=>!row.test(line)).join('\n')),target=placeKey(p),old=placeKey(prior),candidate=placeKey(model);
 const detail=p.match(/([零一二兩三四五六七八九十\d]+號出口)$/u)?.[1];
 if(!body.includes(target)&&!(detail&&body.includes(placeKey(p.slice(0,-detail.length)))&&body.includes(placeKey(detail))))return model;
 if(candidate&&candidate!==old&&candidate!==target&&!target.includes(candidate)&&body.includes(candidate))return model;
 return p;
}
const row=/^([ \t]*([^\r\n|｜:：]{1,48}?)[ \t]*[|｜:：][ \t]*)([^\r\n]*)$/u;
const key=s=>norm(s).replace(/[\uFE0E\uFE0F\u200B-\u200D\s]/gu,'');
const plain=s=>key(s).replace(/[\p{Extended_Pictographic}\p{Emoji_Presentation}]/gu,'');
const timeKey=/^(?:日期時間|日期时间|故事時間|故事时间|當前時間|当前时间|目前時間|目前时间|時間|时间|date|datetime|time)$/iu;
const placeLabel=/^(?:地點|地点|位置|當前地點|当前地点|目前地點|目前地点|location|place)$/iu;
const pad=n=>String(n).padStart(2,'0');
function syncRegularDeclaredSceneRows(text,{template,clock,location}={}){
 if(!template||!clock)return text;
 const defs=new Map();for(const line of String(template).split(/\r?\n/u)){const m=line.match(row);if(m)defs.set(key(m[2]),m[3]);}
 const lines=String(text||'').split('\n');let start=lines.length,count=0;
 // Only a contiguous declared footer, never ordinary narrative, never NPC subrows.
 for(let i=lines.length-1;i>=0;i--){if(!lines[i].trim()){start=i;continue;}const m=lines[i].replace(/\r$/u,'').match(row);if(!m||!defs.has(key(m[2])))break;count++;start=i;}
 if(count<2||!lines.slice(0,start).some(l=>l.trim()&&!l.match(row)))return text;
 for(let i=start;i<lines.length;i++){const cr=lines[i].endsWith('\r')?'\r':'';const m=lines[i].replace(/\r$/u,'').match(row);if(!m)continue;const def=defs.get(key(m[2]));if(def===undefined||/(?:玩家|使用者|其他角色|其他人物|NPC|倒數|剩餘|距離|預計|預定|約定|時差)/iu.test(def))continue;
   const k=plain(m[2]),value=m[3].trim();let result=value;
   if(timeKey.test(k)){
     const a=value.match(/^(\d{4})年(\d{1,2})月(\d{1,2})日([ \t・·，,]+)([01]?\d|2[0-3])([:：])([0-5]\d)$/u);
     if(a)result=`${clock.year}年${String(clock.month).padStart(a[2].length,'0')}月${String(clock.day).padStart(a[3].length,'0')}日${a[4]}${pad(clock.hour)}${a[6]}${pad(clock.minute)}`;
   }else if(placeLabel.test(k)&&location&&value&&!/[|｜；;（(]/u.test(value))result=location;
   if(result!==value)lines[i]=m[1]+result+cr;
 }
 return lines.join('\n');
}
module.exports={resolveRegularPlayerScene,resolvedRegularLocation,syncRegularDeclaredSceneRows};
