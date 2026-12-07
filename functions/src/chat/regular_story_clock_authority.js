'use strict';
// Regular characters only. A stored instant is UTC; visible Gregorian story time
// is always Taipei wall-clock time. Never parse display text with Date(string).
const OFFSET = 8 * 3600000;
const pad = n => String(n).padStart(2, '0');
const part = h => h < 5 ? '凌晨' : h < 7 ? '清晨' : h < 12 ? '早上' : h < 13 ? '中午' : h < 17 ? '下午' : h < 19 ? '傍晚' : h < 23 ? '晚上' : '深夜';
const DATE_TIME = /^(\d{4})([\/.-])(\d{1,2})\2(\d{1,2})([ \t]*)(凌晨|清晨|早上|上午|中午|下午|傍晚|黃昏|晚上|夜晚|深夜|半夜)?([ \t]*)(\d{1,2})([:：])([0-5]\d)(?!\d)/u;
const ISO = /^\d{4}-\d{2}-\d{2}T\d{2}:\d{2}(?::\d{2}(?:\.\d{1,9})?)?(?:Z|[+-]\d{2}:\d{2})$/u;
const HEADER = /^([ \t]*(?:時間|时间|當前時間|当前时间|目前時間|目前时间|故事時間|故事时间|時刻|时刻)[ \t]*[：:][ \t]*)(.*)$/u;
const CALENDAR = /^([ \t]*(?:📅|📆|🗓️?|🕒|🕰️?|⏰|⌚)(?:[ \t]*(?:日期時間|日期时间|日期|時間|时间|當前時間|当前时间|故事時間|故事时间|時刻|时刻))?[ \t]*[：:][ \t]*)(.*)$/u;
function parts(date) {
  const d = new Date(date.getTime()+OFFSET);
  return {year:d.getUTCFullYear(), month:d.getUTCMonth()+1, day:d.getUTCDate(), hour:d.getUTCHours(), minute:d.getUTCMinutes(),yearKnown:true,dateKnown:true};
}
function instant(c) {
  if (!c || ![c.year,c.month,c.day,c.hour,c.minute].every(Number.isInteger) || c.year<100 || c.year>9999 || c.hour<0 || c.hour>23 || c.minute<0 || c.minute>59) return null;
  const d=new Date(Date.UTC(c.year,c.month-1,c.day,c.hour,c.minute)-OFFSET);
  const p=parts(d);
  return ['year','month','day','hour','minute'].every(k=>p[k]===c[k]) ? d : null;
}
function parseDisplay(value) {
  const s=String(value||'').trim();
  if (ISO.test(s)) {const d=new Date(s);return Number.isFinite(d.getTime())?d:null;}
  const m=s.match(DATE_TIME);
  if (!m || !/^(?:[ \t]*$|[ \t]*[｜|])/u.test(s.slice(m[0].length))) return null;
  let h=Number(m[8]); const period=m[6]||'';
  if (/^(?:下午|傍晚|黃昏|晚上|夜晚|深夜)$/u.test(period) && h<12) h+=12;
  if (/^(?:凌晨|清晨|早上|上午|半夜)$/u.test(period) && h===12) h=0;
  return instant({year:+m[1],month:+m[3],day:+m[4],hour:h,minute:+m[10]});
}
function parseStored(value) {
  if (value instanceof Date) return Number.isFinite(value.getTime())?value:null;
  if (value && typeof value.toDate==='function') return parseStored(value.toDate());
  if (typeof value!=='string') return null;
  return parseDisplay(value);
}
function display(date) {const p=parts(date);return `${p.year}/${pad(p.month)}/${pad(p.day)} ${part(p.hour)}${pad(p.hour)}:${pad(p.minute)}`;}
function editedHeader(message) {
  if (!message || message.isEdited!==true || !(message.sender==='ai'||message.role==='assistant') || !message.editedAt) return null;
  // Only the top-level system header, never dialogue, past events or a footer.
  const lines=String(message.text||message.content||'').trimStart().split(/\r?\n/u);
  const match=lines[0]?.match(HEADER);
  if (!match || !/^\s*(?:地點|地点|位置|所在位置)\s*[：:]/u.test(lines[1]||'')) return null;
  return parseDisplay(match[2]);
}
// A leading scene anchor is not a future appointment or a remembered event.
// Do not scan the whole narrative for incidental times or quoted dialogue.
function leadingSceneClock(text) {
  const source=String(text||'').trimStart().replace(/^[（(]\s*/u,'');
  const first=source.split(/\r?\n/u)[0].trim();
  const header=first.match(HEADER);
  if(header){
    const date=parseDisplay(header[2]);
    if(date)return parts(date);
  }
  const fullDate=first.match(/^(?:時間[：:]\s*)?(\d{4}[/.\-]\d{1,2}[/.\-]\d{1,2}\s*(?:凌晨|清晨|早上|上午|中午|下午|傍晚|黃昏|晚上|夜晚|深夜|半夜)?\s*\d{1,2}[:：][0-5]\d)(?=$|[，,。\s｜|）])/u);
  if(fullDate){const date=parseDisplay(fullDate[1]);if(date)return parts(date);}
  const head=header?header[2]:first;
  const prefix=head.split(/[，,。；;！？!?]/u)[0];
  if(/(?:回憶|回想|想起|曾經|當年|如果|假如|假設|預計|約定|打算|將會|明天|昨天|以前|之後|後才|嗎|是否)/u.test(prefix))return null;
  const m=head.match(/^(凌晨|清晨|早晨|早上|上午|中午|午後|下午|傍晚|黃昏|晚上|夜晚|深夜|半夜)\s*(?:(\d{1,2}|[零一二兩三四五六七八九十]{1,3})(?:(?:[:：]([0-5]\d))|(?:點|時)(半|[零一二兩三四五六七八九十]{1,3}分)?))?(?=$|[，,。；;、\s）)])/u);
  if(!m)return null;
  const n=v=>{if(/^\d+$/u.test(v))return Number(v);const a='零一二三四五六七八九';v=v.replace(/兩/g,'二');if(v.includes('十')){const [l,r]=v.split('十');return (l?a.indexOf(l):1)*10+(r?a.indexOf(r):0);}return a.indexOf(v);};
  const defaults={凌晨:3,清晨:6,早晨:7,早上:8,上午:10,中午:12,午後:14,下午:15,傍晚:18,黃昏:18,晚上:20,夜晚:21,深夜:23,半夜:0};
  let hour=m[2]?n(m[2]):defaults[m[1]];
  let minute=m[3]?Number(m[3]):m[4]==='半'?30:m[4]?n(m[4].slice(0,-1)):0;
  if(m[2]&&/^(?:午後|下午|傍晚|黃昏|晚上|夜晚|深夜)$/u.test(m[1])&&hour<12)hour+=12;
  if(m[2]&&/^(?:凌晨|清晨|早晨|早上|上午|半夜)$/u.test(m[1])&&hour===12)hour=0;
  if(hour<0||hour>23||minute<0||minute>59)return null;
  return {hour,minute,yearKnown:false,dateKnown:false};
}
function recoverCommittedClock({roomTime,messages=[],clientTime,roomVerified=false}) {
  // A verified room is authoritative. An old client may hold a stale clock
  // after resetting history or switching rooms; never seed a verified empty
  // room from that value. Preserve legacy/test client clock if no room read.
  const saved=parseStored(roomTime);
  if(saved)return saved;
  for(const m of messages){
    if(!m || !(m.sender==='ai'||m.role==='assistant') || m.type==='callEnded')continue;
    const value=parseStored(m.storyTime);
    if(value)return value;
    const lines=String(m.text||m.content||'').trimStart().split(/\r?\n/u);
    const h=lines[0]?.match(HEADER);
    if(h&&/^\s*(?:地點|地点|位置|所在位置)\s*[：:]/u.test(lines[1]||'')){
      const legacy=parseDisplay(h[2]);if(legacy)return legacy;
    }
  }
  return roomVerified?null:parseStored(clientTime);
}
function initialRegularClock({roomKey,worldSetting='',customOutputFormat='',sceneTexts=[],creatorOpening=[]}) {
  const shared=require('../../open_world/story_clock');
  const crypto=require('node:crypto');
  const digest=crypto.createHash('sha256').update('regular-story-clock-v1:'+String(roomKey||'')).digest();
  // Respect actual recent scene first; never take dates from historical quotes.
  const candidates=[...sceneTexts,...creatorOpening];
  const anchor=candidates.map(leadingSceneClock).find(Boolean);
  const dateAnchor=candidates.map(leadingSceneClock).find(c=>c?.dateKnown);
  const configured=shared.creatorInitialCalendar({worldSetting,customOutputFormat});
  // A date/time in the actual opening wins; otherwise explicit creator
  // calendar settings win over a deterministic fictional per-room date.
  const prior=anchor?{year:dateAnchor?.year||configured.year||2000,month:dateAnchor?.month||configured.month||1,day:dateAnchor?.day||configured.day||1,hour:anchor.hour,minute:anchor.minute,yearKnown:!!dateAnchor||!!configured.year,dateKnown:!!dateAnchor}:null;
  const seed=shared.initialStoryClock({worldSetting,customOutputFormat},'regular:'+String(roomKey||''),prior);
  if(!anchor){seed.hour=digest[8]%24;seed.minute=(digest[9]%12)*5;}
  return instant(seed);
}
function canonicalEnd({base,planned,regenerate,explicit,narratedMinutes}) {
  if (regenerate) return base;
  if (explicit) return planned;
  if (Number.isInteger(narratedMinutes)&&narratedMinutes>=1&&narratedMinutes<=43200) {
    return new Date(new Date(base).getTime()+narratedMinutes*60000).toISOString();
  }
  return planned;
}
function alignValue(value,date) {
  const m=String(value).match(DATE_TIME);
  const p=parts(date);
  if (m && /^(?:[ \t]*$|[ \t]*[｜|])/u.test(value.slice(m[0].length))) {
    const shownPart=m[6]?part(p.hour):'';
    return `${p.year}${m[2]}${String(p.month).padStart(m[3].length,'0')}${m[2]}${String(p.day).padStart(m[4].length,'0')}${m[5]}${shownPart}${m[7]}${pad(p.hour)}${m[9]}${pad(p.minute)}${value.slice(m[0].length)}`;
  }
  if (ISO.test(String(value).trim())) return display(date);
  return value;
}
function syncModernRows(text,date,{guard,template,displayHeader=display(date)}={}) {
  let source=String(text||'');
  const lines=source.split('\n');
  // Header is strictly at the top, paired with location. Preserve line/label.
  const head=lines[0]?.match(HEADER);
  if (head && /^\s*(?:地點|地点|位置|所在位置)\s*[：:]/u.test(lines[1]||'')) {
    const newValue=alignValue(head[2],date);
    // Keep fictional calendars untouched; only change recognized modern time.
    if (DATE_TIME.test(head[2]) || ISO.test(head[2].trim())) lines[0]=head[1]+newValue;
    else if (/^(?:(?:凌晨|清晨|早上|上午|中午|下午|傍晚|黃昏|晚上|夜晚|深夜|半夜)\s*)?\d{1,2}[:：][0-5]\d$/u.test(head[2].trim())) lines[0]=head[1]+displayHeader;
  }
  source=lines.join('\n');
  if (!guard || !template) return source;
  let body;
  try {body=String(guard.bodyOnly(source)||'').trimEnd();} catch (_) {return source;}
  if (!body || body.length>=source.length || !source.startsWith(body)) return source;
  const footer=source.slice(body.length);
  const authored=String(template).split(/\r?\n/u).map(l=>l.match(CALENDAR)||l.match(HEADER)).filter(Boolean).map(m=>m[1].replace(/\s/g,'').replace(/：/g,':'));
  // Only authored current-time rows in the creator footer. Preserve suffix
  // (location, counters), unrelated fields, dialogue and non-Gregorian calendars.
  return body+footer.split('\n').map(l=>{
    const row=l.match(CALENDAR)||l.match(HEADER);
    if (!row || !authored.includes(row[1].replace(/\s/g,'').replace(/：/g,':'))) return l;
    return row[1]+alignValue(row[2],date);
  }).join('\n');
}
module.exports={parts,instant,parseStored,parseDisplay,display,editedHeader,leadingSceneClock,recoverCommittedClock,initialRegularClock,canonicalEnd,syncModernRows};
