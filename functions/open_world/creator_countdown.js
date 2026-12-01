'use strict';
// Countdown values are durations, not wall-clock timestamps. Keep full minutes
// between turns; never feed a rounded display value back into arithmetic.
const duration = /^(\d+(?:\.\d+)?|[零一二兩三四五六七八九十]+|半)\s*(個?時辰|個?小時|分鐘|天|日|分)(?![\d])/u;
function numberOf(text) {
  if (/^\d+(?:\.\d+)?$/.test(text)) return Number(text);
  if (text === '半') return 0.5;
  const d={零:0,一:1,二:2,兩:2,三:3,四:4,五:5,六:6,七:7,八:8,九:9};
  if (text.includes('十')) {const [a,b]=text.split('十');return (a ? d[a] : 1)*10+(b ? d[b] : 0);}
  return d[text];
}
function readDuration(text) {
  const match=String(text||'').trim().match(duration);
  if (!match) return null;
  const n=numberOf(match[1]), factor=match[2].includes('時辰')?120:match[2].includes('小時')?60:/^[天日]$/u.test(match[2])?1440:1;
  if (!Number.isFinite(n)||n<0||n*factor>5256000) return null;
  return {minutes:n*factor,unit:match[2],factor,matched:match[0],raw:match[1]};
}
const keyOf=label=>label.replace(/^[\s\-*•\p{Extended_Pictographic}\p{Emoji_Presentation}\uFE0F]+/u,'').trim();
function rowOf(line) {
  const m=String(line).match(/^(\s*[^：:\n]{1,60}[：:][ \t]*)(.*)$/u);
  return m ? {prefix:m[1],value:m[2],key:keyOf(m[1].replace(/[：:][ \t]*$/u,''))} : null;
}
// Explicit confirmation only: do not assume sunrise from the real world or
// from an arbitrary hour in a fictional setting. No quotes/future plans.
function playerConfirmedDawn(message) {
 const input=String(message||'').trim();
 const clause=/(?:已經天亮了|已天亮|天已亮|天亮了|天色已亮|已經日出)(?:[。！!，,；;\s]*[）)]?\s*)$/u;
 if(/^(?:[（(]\s*)?(?:已經天亮了|已天亮|天已亮|天亮了|天色已亮|已經日出)[。！!\s]*[）)]?$/u.test(input))return true;
 return /^(?:[（(]\s*)?(?:故事時間|劇情時間|時間)\s*(?:設定(?:為|成)?|改成|改為|跳到|跳至)\s*[:：]?\s*(?:早上|上午|早晨|清晨)?\s*(?:[01]?\d|2[0-3])\s*[:：]\s*[0-5]\d\s*[，,；;]\s*/u.test(input) && clause.test(input) && !/(?:如果|假如|假設|還沒|沒有|未曾|希望|等到|「|『|“|\?|？)/u.test(input);
}
const dawnKey=key=>/^(?:距離|距|剩餘|剩下|倒數)\s*(?:天亮|日出|黎明)(?:時間|倒數|剩餘)?$/u.test(key);
function alignDawnClockSuffix(value,clock) {
 if(!clock || !Number.isInteger(clock.hour)||clock.hour<0||clock.hour>23)return value;
 const branch='子丑寅卯辰巳午未申酉戌亥'[Math.floor(((clock.hour+1)%24)/2)];
 const phase=(clock.hour+1)%2===0?'初':'正';
 const minute=Number.isInteger(clock.minute)&&clock.minute>=0&&clock.minute<60?clock.minute:null;
  return value.replace(/([（(])([子丑寅卯辰巳午未申酉戌亥])(時)?([初正])?([零一二三四五六七八]刻)?([）)])/gu,(full,a,b,shi,oldPhase,quarter,z)=>{
    if(!shi&&!oldPhase)return full;
    // A branch + 初/正 uses quarters within that hour (e.g. 未初三刻).
    // Without 初/正, retain the existing branch-relative quarter convention.
    if(quarter&&minute===null)return full;
    const q=quarter?(oldPhase?Math.floor(minute/15):Math.floor(((clock.hour*60+minute+60)%120)/15)):0;
    const shown=quarter?'零一二三四五六七八'[q]+'刻':'';
    return a+branch+(shi||'')+(oldPhase?phase:'')+shown+z;
  });
}
function updateCreatorCountdown({template,status,previous='',saved={},elapsedMinutes=0,backendDaysElapsed=0,regenerate=false,clock=null,playerMessage=''}) {
  const definitions=new Map(String(template||'').split(/\r?\n/u).map(rowOf).filter(r=>r &&
    /(?:^距離|^距|剩餘|剩下|倒數|倒计时|倒計時)/u.test(r.key) && /時辰|小時|分鐘|天|日/u.test(r.value))
    .map(r=>[r.key,r]));
  const prior=new Map(String(previous||'').split(/\r?\n/u).map(rowOf).filter(Boolean).map(r=>[r.key,r]));
  const entries=Object.entries(saved||{}).filter(([k])=>definitions.has(k));let changed=false;
  const elapsed=Number.isFinite(elapsedMinutes)?Math.max(0,elapsedMinutes):0;
  const text=String(status||'').split(/\r?\n/u).map(line=>{
    const row=rowOf(line),def=row&&definitions.get(row.key);
    if(!def)return line; // No inserting hidden/absent conditional fields.
    const old=readDuration(prior.get(row.key)?.value),current=readDuration(row.value);
    const instruction=def.value.split(/例如|範例|示例/u)[0];
    const start=instruction.match(/(?:從|初始(?:值)?\s*[：:=]?|起始(?:值)?\s*[：:=]?)\s*([^（）()]+)/u);
    const initial=start?readDuration(start[1]):null;
    const state=Object.hasOwn(saved||{},row.key)?saved[row.key]:null;
    const stored=state && Number.isFinite(state.remainingMinutes) && state.remainingMinutes>=0 && state.remainingMinutes<=5256000;
    const format=old||initial||current;
    if(!format)return line;
    // Old rooms migrate from their most recent saved display, not the opening.
    const base=stored?state.remainingMinutes:old?old.minutes:initial?initial.minutes:current?.minutes;
    if(!Number.isFinite(base))return line;
    const decrement=format.factor===1440?Math.max(0,Number(backendDaysElapsed)||0)*1440:elapsed;
     const remaining=regenerate?base:dawnKey(row.key)&&playerConfirmedDawn(playerMessage)?0:Math.max(0,base-(stored||old||initial?decrement:0));
    entries.push([row.key,{remainingMinutes:remaining}]);changed=true;
    // Keep positive countdowns positive even inside the last display increment.
    const amount=remaining/format.factor;
    let shown=(format.factor===1||format.factor===1440)?String(Math.ceil(amount)):
      (amount===0?'0':String(Math.max(0.1,Math.round(amount*10)/10)));
    if(/^[零一二兩三四五六七八九十]+$/u.test(format.raw) && /^\d+$/u.test(shown) && Number(shown)<100){const n=Number(shown),d='零一二三四五六七八九';shown=n<10?d[n]:(n<20?'十':d[Math.floor(n/10)]+'十')+(n%10?d[n%10]:'');}
     const spacing=format.matched.match(/\s+/u)?.[0]||'';
     const value=current?row.value.replace(duration,shown+spacing+format.unit):shown+spacing+format.unit;
    return row.prefix+(dawnKey(row.key)?alignDawnClockSuffix(value,clock):value);
  }).join('\n');
  return {status:text,state:Object.fromEntries(entries),handled:changed};
}
// Only a completed duration at a sentence boundary is a clock instruction.
// Future plans, questions, negation and quotations must not advance the clock.
function explicitAncientElapsed(text) {
  const m=String(text||'').match(/(?:^|[\n。！；;])\s*[（(]?\s*(?:時間推進|時間過了|過了|經過|等待了|等了)\s*(半|\d+(?:\.\d+)?|[一二兩三四五六七八九十]+)\s*個?時辰(?:又|零)?(?:\s*(半))?\s*(?=[）)。！，,；;\n]|$)/u);
  if(!m)return null;
  const n=numberOf(m[1])+(m[2]?0.5:0);
  return Number.isFinite(n)&&n>0&&n<=720?n*120:null;
}
module.exports={updateCreatorCountdown,explicitAncientElapsed,playerConfirmedDawn,alignDawnClockSuffix};
