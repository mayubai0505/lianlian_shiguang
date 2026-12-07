'use strict';

// Legacy system headings may still appear in old history or model output.
// Preserve them during footer processing, then remove only from new writer replies.
const TIME = /^(?:時間|时间|當前時間|当前时间|目前時間|目前时间|故事時間|故事时间|時刻|时刻|time|story time)$/iu;
const PLACE = /^(?:地點|地点|位置|所在位置|目前地點|目前地点|當前地點|当前地点|所在地|location|place)$/iu;
const rowPattern = /^([ \t]*([^：:\n]{1,48}?)[ \t]*[：:][ \t]*)([^\n\r]*)$/u;
function keyOf(label) {
  return String(label || '').normalize('NFKC').replace(/[\p{Extended_Pictographic}\p{Emoji_Presentation}\uFE0E\uFE0F\u200D]/gu,'').replace(/^[\s*•#\-｜|]+|[\s*]+$/gu,'').trim();
}
function rowOf(line) {
  const m = String(line).match(rowPattern);
  return m ? {prefix:m[1], key:keyOf(m[2]), label:m[2].trim(), value:m[3].trim()} : null;
}
function openingOf(text) {
  const source = String(text || '');
  const m = source.match(/^([ \t]*[^\n\r]+\r?\n[ \t]*[^\n\r]+(?:\r?\n)+)/u);
  if (!m) return null;
  const lines = m[1].split(/\r?\n/u);
  const time=rowOf(lines[0]), place=rowOf(lines[1]);
  if (!time || !place || !TIME.test(time.key) || !PLACE.test(place.key)) return null;
  // A narration may begin on the location line. Preserve such legacy text;
  // do not treat it as a plain location field or cut it off.
  if (/[（(「『]/u.test(place.value)) return null;
  return {prefix:m[1], rest:source.slice(m[1].length), time, place};
}
function splitFullReply(text) {
  const source=String(text || '');
  const opening=openingOf(source);
  // Even a single short quoted line counts as real narrative. Do not strip
  // standalone footer-only payloads merely because they start with time/place.
  if (!opening || !/^[\s]*[（(「『“]/u.test(opening.rest)) return {prefix:'',rest:source};
  return opening;
}
function protectRegularOpening(base) {
  const split=splitFullReply;
  const restore=(prefix, text)=>prefix+String(text||'');
  const mapText=(method,text,...args)=>{
    const s=split(text); const result=base[method](s.rest,...args);
    return {...result,text:restore(s.prefix,result.text)};
  };
  return {...base,
    bodyOnly(text){const s=split(text);return restore(s.prefix,base.bodyOnly(s.rest));},
    clean(text){const s=split(text);return restore(s.prefix,base.clean(s.rest));},
    missing(text){return base.missing(split(text).rest);},
    validate(text){return base.validate(split(text).rest);},
    mergeRepair(text,repair){return mapText('mergeRepair',text,split(repair).rest);},
    salvage(text,previous,context){return mapText('salvage',text,split(previous).rest,context);},
    carryForward(text,previous,context){return mapText('carryForward',text,split(previous).rest,context);},
  };
}
function cleanCreatorStatus(value, guard) {
  if (typeof value !== 'string') return '';
  // The model may wrap text in code fences despite the JSON contract.
  return guard.clean(value.trim().replace(/^```(?:text|markdown)?[ \t]*\r?\n/iu,'').replace(/\r?\n```$/u,'')).trim();
}
function combineCreatorOutput(body, status, guard) {
  const source=String(body||'').trim();
  if (!source || !status) return source;
  const oldBody=guard.bodyOnly(source).trimEnd();
  const oldFooter=source.slice(oldBody.length).trim();
  // Backwards compatibility with older providers that still put the footer
  // inside response. Never append the same footer twice or discard an existing
  // complete legacy footer in favor of a partial structured field.
  if (oldFooter && oldBody.trim()) {
    if (oldFooter === status || guard.validate(source)) return source;
    const merged=guard.mergeRepair(source,status).text;
    if (guard.bodyOnly(merged).trim() === oldBody.trim() && guard.missing(merged).length < guard.missing(source).length) return merged;
    return source;
  }
  return source+'\n\n'+status;
}
function narrativeHan(text, guard) {
  const body=guard ? guard.bodyOnly(text) : String(text||'');
  const opening=openingOf(body);
  const prose=opening ? opening.rest : body.replace(/^\s*(?:時間|日期|地點|位置)[：:][^\n]*$/gmu,line=>/[（(「『]/u.test(line)?line:'');
  return (prose.match(/\p{Script=Han}/gu)||[]).length;
}
function safePlace(value) {
  const s=typeof value==='string'?value.trim():'';
  return s && s.length<=180 && !/[\r\n「」『』【】]/u.test(s) && !/^(?:未知|不明|未設定|待確認|N\/A|由你推斷真實場景|本輪結束後人物實際所在位置|當前地點)$/iu.test(s) ? s : '';
}
function acceptedSceneLocation(modelLocation, text, previous='') {
  return safePlace(modelLocation) || safePlace(openingOf(text)?.place?.value) || safePlace(previous) || '';
}
function daypart(h) {return h<5?'凌晨':h<7?'清晨':h<12?'上午':h<13?'中午':h<17?'下午':h<19?'傍晚':h<23?'晚上':'深夜';}
const pad=n=>String(n).padStart(2,'0');
// Only translate unambiguous clock values. Fictional calendars, durations,
// relative counters, compound status rows and named-person locations are left
// to the existing creator clock/visibility rules.
function alignSimpleClock(value, clock, display) {
  if (!clock) return value;
  const raw=String(value||'').trim();
  if (/^\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}(?:\.\d+)?(?:Z|[+-]\d{2}:\d{2})$/u.test(raw)) return display || raw;
  const hm=raw.match(/^(?:(凌晨|清晨|早上|上午|中午|下午|傍晚|黃昏|晚上|夜晚|深夜|半夜)\s*)?([01]?\d|2[0-3])([:：])([0-5]\d)$/u);
  if (hm) {
    // Daypart-prefixed 1-12 values often use a 12-hour clock. A prefixed
    // 13-23 is explicitly 24-hour. Preserve the display convention.
    const h=hm[1] && Number(hm[2])<=12 ? (clock.hour%12||12) : clock.hour;
    return (hm[1]?daypart(clock.hour):'')+String(h).padStart(hm[2].length,'0')+hm[3]+pad(clock.minute);
  }
  const date=raw.match(/^(\d{4})([-/.])(\d{1,2})\2(\d{1,2})(\s+)([01]?\d|2[0-3])([:：])([0-5]\d)$/u);
  if(date) return String(clock.year)+date[2]+String(clock.month).padStart(date[3].length,'0')+date[2]+String(clock.day).padStart(date[4].length,'0')+date[5]+String(clock.hour).padStart(date[6].length,'0')+date[7]+pad(clock.minute);
  const chineseDate=raw.match(/^(\d{4})年(\d{1,2})月(\d{1,2})日([ \t]*)(?:(（|\()?(星期|週|周)([一二三四五六日天])(）|\))?([ \t]*))?((?:(?:凌晨|清晨|早上|上午|中午|下午|傍晚|黃昏|晚上|夜晚|深夜|半夜)\s*)?[0-2]?\d[:：][0-5]\d)$/u);
  if (chineseDate) {
    const d=new Date(Date.UTC(clock.year,clock.month-1,clock.day));
    const week=chineseDate[6] ? (chineseDate[5]||'')+chineseDate[6]+'日一二三四五六'[d.getUTCDay()]+(chineseDate[8]||'')+(chineseDate[9]||'') : '';
    return `${clock.year}年${String(clock.month).padStart(chineseDate[2].length,'0')}月${String(clock.day).padStart(chineseDate[3].length,'0')}日${chineseDate[4]}${week}${alignSimpleClock(chineseDate[10],clock,display)}`;
  }
  if (/^(?:凌晨|清晨|早上|上午|中午|下午|傍晚|黃昏|晚上|夜晚|深夜|半夜)$/u.test(raw)) return daypart(clock.hour);
  const exact=require('../../open_world/universal_scene_time').exactSceneTime(raw);
  if(exact&&!exact.nextDay)return daypart(clock.hour)+pad(clock.hour)+':'+pad(clock.minute);
  const branch=raw.match(/^([子丑寅卯辰巳午未申酉戌亥])時(?:([ \t]*)([一二三四五六七八])刻)?$/u);
  if(branch) return '子丑寅卯辰巳午未申酉戌亥'[Math.floor((clock.hour+1)%24/2)]+'時'+(branch[3]?branch[2]+'一二三四五六七八'[Math.floor(((clock.hour*60+clock.minute+60)%120)/15)]+'刻':'');
  return value;
}
// Only the exact legacy pair at the start of a full narrative is removed.
// Do not search/replace the footer, emoji fields, or quoted/narrated time/location.
function stripRegularSystemHeader(text, guard) {
  const source=String(text||'');
  const match=source.match(/^[ \t]*(?:時間|时间|Time)[ \t]*[：:][ \t]*([^\r\n]+)\r?\n[ \t]*(?:地點|地点|Location)[ \t]*[：:][ \t]*([^\r\n]+)(?:\r?\n)+/iu)
    || source.match(/^[ \t]*(?:時間|时间|Time)[ \t]*[：:][ \t]*([^\r\n|｜]+)[|｜][ \t]*(?:地點|地点|Location)[ \t]*[：:][ \t]*([^\r\n]+)(?:\r?\n)+/iu);
  if(!match || /[（(「『“]/u.test(match[1]+match[2])) return source;
  const rest=source.slice(match[0].length);
  if(!rest.trim()) return source;
  const body=guard ? String(guard.bodyOnly(rest)||'') : rest;
  // Require a real prose line rather than a standalone status payload.
  if(!body.split(/\r?\n/u).some(line=>line.trim() && !rowOf(line))) return source;
  return rest;
}
function syncRegularSceneDisplay(text,{guard,template,clock,display,location}) {
  const source=String(text||'');
  const opening=openingOf(source);
  const body=guard ? guard.bodyOnly(source) : source;
  const suffix=source.slice(body.length);
  const lines=body.split('\n');
  // Render the existing system headings from the final, committed scene.
  if(opening && display) lines[0]=opening.time.prefix+display;
  if(opening && location) lines[1]=opening.place.prefix+location;
  const authored=new Set((guard?.fields||[]).map(f=>String(f.label||'').normalize('NFKC').replace(/[\uFE0E\uFE0F]/gu,'').trim()));
  const definitions=new Map(String(template||'').split(/\r?\n/u).map(rowOf).filter(Boolean).map(row=>[row.label.normalize('NFKC').replace(/[\uFE0E\uFE0F]/gu,'').trim(),row.value]));
  const footer=suffix.split('\n').map(line=>{
    const row=rowOf(line); if (!row || !authored.has(row.label.normalize('NFKC').replace(/[\uFE0E\uFE0F]/gu,'').trim()))return line;
    const definition=definitions.get(row.label.normalize('NFKC').replace(/[\uFE0E\uFE0F]/gu,'').trim())||'';
    if (/(?:玩家|使用者|user|NPC|其他人物|其他角色|另一個人物|倒數|剩餘|經過|距離|時差|未來|預計)/iu.test(definition)) return line;
    if (TIME.test(row.key)) return row.prefix+alignSimpleClock(row.value,clock,display);
    if (PLACE.test(row.key) && location && safePlace(row.value) && !/[｜|；;（(]/u.test(row.value)) return row.prefix+location;
    return line;
  }).join('\n');
  return lines.join('\n')+footer;
}
// Run on the final creator footer only, after all other status repairs.
function syncRegularEmojiClock(text,{guard,template,previous,clock}) {
  const source=String(text||'');
  if(!guard || !template) return source;
  let body;
  try {body=String(guard.bodyOnly(source)||'');} catch (_) {return source;}
  if(!body.trim() || !source.startsWith(body) || body.length>=source.length) return source;
  const result=require('../../open_world/universal_scene_time').alignEmojiClockRows(template,source.slice(body.length),previous,clock);
  return body+result.status;
}
module.exports={syncRegularEmojiClock,protectRegularOpening,cleanCreatorStatus,combineCreatorOutput,narrativeHan,acceptedSceneLocation,syncRegularSceneDisplay,alignSimpleClock,stripRegularSystemHeader};
