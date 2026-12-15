'use strict';
// REGULAR_CLOCK_EDIT_RECOVERY_V1. Only the authorized latest edited AI reply.
// This module does not write Firestore or invoke a model.
const ROW=/^\s*([^\r\n:：|｜]{1,60})\s*[:：|｜][ \t]*(.*)$/u;
const key=s=>String(s??'').normalize('NFKC').replace(/[\uFE0E\uFE0F\u200B-\u200D*_`#>\s]/gu,'');
const named=/^(?:(?:當前|当前|目前|現在|现在|故事|劇情|剧情|本輪|本轮)?(?:日期(?:時間|时间)?|時間|时间|時刻|时刻)|日期(?:及|與|与)時間|datetime|date|time)$/iu;
const emoji=/^(?:📅|📆|🗓|⏰|🕒|🕰|⌚)/u;
const excluded=/(?:生日|倒數|倒数|剩餘|剩余|距離|距离|期限|預定|预定|預計|预计|約定|约定|約會|约会|時差|NPC|其他角色|其他人物|條件式|條件顯示|隱藏|隐藏|幕後)/iu;
const period='凌晨|清晨|早晨|早上|上午|中午|午後|下午|傍晚|黃昏|晚上|夜晚|深夜|半夜';
const timeOnly=new RegExp('^(?:('+period+')\\s*)?(\\d{1,2})\\s*:\\s*([0-5]\\d)$','u');
const dateTime=new RegExp('^(\\d{4})(?:([/.-])(\\d{1,2})\\2(\\d{1,2})|年\\s*(\\d{1,2})月\\s*(\\d{1,2})日)\\s*[,・·]?\\s*(?:('+period+')\\s*)?(\\d{1,2})\\s*:\\s*([0-5]\\d)$','u');
function validKey(k){const rest=k.replace(emoji,'');return (emoji.test(k)&&!rest)||named.test(rest);}
function parseValue(authority,value,base,allowTimeOnly){
 const text=String(value??'').normalize('NFKC').trim();
 // Only the current-time value preceding the location separator. No free prose.
 const parts=text.split('|');if(parts.length>2)return null;
 const v=parts[0].trim().replace(/[。.]$/u,'').trim();
 if(!v||excluded.test(v))return null;
 let m=v.match(dateTime),c;
 if(m){c={year:Number(m[1]),month:Number(m[3]??m[5]),day:Number(m[4]??m[6]),hour:Number(m[8]),minute:Number(m[9])};c=adjust(c,m[7]);}
 else if(allowTimeOnly && base && (m=v.match(timeOnly))){c=adjust({...authority.parts(base),hour:Number(m[2]),minute:Number(m[3])},m[1]);}
 else return null;
 return c?authority.instant(c):null;
}
function adjust(c,p=''){
 if(c.hour<0||c.hour>23)return null;
 if(/^(?:下午|午後|傍晚|黃昏|晚上|夜晚|深夜)$/u.test(p)&&c.hour<12)c.hour+=12;
 if(/^(?:凌晨|清晨|早晨|早上|上午|半夜)$/u.test(p)){if(c.hour===12)c.hour=0;else if(c.hour>=12)return null;}
 return c;
}
function declared(template){const defs=new Map();for(const line of String(template??'').split(/\r?\n/u)){const m=line.match(ROW);if(!m)continue;const k=key(m[1]);defs.set(k,defs.has(k)?null:m[2]);}return defs;}
function footerOf(text,guard,defs){
 if(guard&&typeof guard.bodyOnly==='function')try{const body=String(guard.bodyOnly(text)||'').trimEnd();if(body.trim()&&body.length<text.length&&text.startsWith(body))return text.slice(body.length);}catch(_){}
 // Conservative fallback: at least two contiguous creator-declared footer rows.
 const lines=text.split(/\r?\n/u);let i=lines.length-1,n=0;
 for(;i>=0;i--){if(!lines[i].trim())continue;const m=lines[i].match(ROW);if(!m||!defs.has(key(m[1])))break;n++;}
 return n>=2&&i>=0&&lines.slice(0,i+1).some(x=>x.trim())?lines.slice(i+1).join('\n'):'';
}
function capture(authority,text,{template,guard,base}={}){
 text=String(text??'');if(text.length>50000)return [];
 const list=[],lines=text.trimStart().split(/\r?\n/u);
 // Existing system header convention. Never scan arbitrary narrative or dialogue.
 const head=lines[0]?.match(ROW),place=lines[1]?.match(ROW);
 if(head&&place&&/^(?:時間|时间|當前時間|当前时间|目前時間|目前时间|故事時間|故事时间|時刻|时刻)$/u.test(key(head[1]))&&/^(?:地點|地点|位置|所在位置)$/u.test(key(place[1]))){
  const d=parseValue(authority,head[2],base,true)||authority.parseDisplay(head[2]);
  if(d)list.push({key:'@header',iso:d.toISOString()});
 }
 const defs=declared(template);if(!defs.size)return list;
 const footer=footerOf(text,guard,defs);const entries=footer.split(/\r?\n/u).map(l=>l.match(ROW)).filter(Boolean);
 const counts=new Map();for(const m of entries){const k=key(m[1]);counts.set(k,(counts.get(k)||0)+1);}
 for(const m of entries){const k=key(m[1]),def=defs.get(k);if(!validKey(k)||def==null||excluded.test(def)||counts.get(k)!==1)continue;
  const onlyTime=!/(?:日期|📅|📆|🗓|date)/iu.test(k);
  const d=parseValue(authority,m[2],base,onlyTime);if(d)list.push({key:'footer:'+k,iso:d.toISOString()});
 }
 return list.length<=12?list:[];
}
function recover(authority,message,{template,guard,saved}={}){
 const none=reason=>({date:null,reason});
 if(!message||message.isEdited!==true||!message.editedAt||!(message.sender==='ai'||message.role==='assistant')||(message.type&&message.type!=='text'))return none('not_edited_ai_text');
 const old=authority.parseStored(message.storyTime),room=authority.parseStored(saved);
 // Never apply a stale message against a different committed room time.
 if(old&&room&&old.getTime()!==room.getTime())return none('room_message_time_mismatch');
 const base=old||room;
 const current=capture(authority,String(message.text||message.content||''),{template,guard,base});
 if(!current.length)return none('no_unique_visible_clock');
 const baseline=message.regularClockEditBaselineV1;
 let changed;
 if(Array.isArray(baseline)){
  // New replies have the actual original visible clock values. This avoids
  // interpreting an unrelated text edit as a correction to a stale footer.
  const prior=new Map();for(const x of baseline){if(!x||typeof x.key!=='string'||typeof x.iso!=='string'||!authority.parseStored(x.iso)||prior.has(x.key))return none('invalid_baseline');prior.set(x.key,x.iso);}
  changed=current.filter(x=>prior.has(x.key)&&prior.get(x.key)!==x.iso);
 }else if(base){
  // Older installed clients save isEdited + text but no original visible time.
  // Use the persisted message/room time as a legacy comparison, not raw AI output.
  changed=current.filter(x=>x.iso!==base.toISOString());
 }else{
  // Preserve historical explicit header recovery when structured time is missing.
  changed=current.filter(x=>x.key==='@header');
 }
 if(!changed.length)return none('no_clock_change');
 const dates=new Set(changed.map(x=>x.iso));if(dates.size!==1)return none('conflicting_clock_changes');
 const d=authority.parseStored(changed[0].iso);return d?{date:d,reason:Array.isArray(baseline)?'verified_visible_baseline':'legacy_edited_clock'}:none('invalid_clock');
}
function baselineFields(authority,text,options){
 try{return {regularClockEditBaselineV1:capture(authority,text,options)};}catch(_){return {};}
}
module.exports={capture,recover,baselineFields};
