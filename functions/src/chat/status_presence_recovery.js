'use strict';
const {createCustomStatusGuard} = require('./custom_status_guard');
const {literalCreatorStatus} = require('./literal_creator_status');
const {markUnresolvedStatus} = require('./status_value_completion');

// Whole-footer rescue is deliberately limited to author-declared visible fields.
// An explicit mixed row-only layout can be rescued without sending its hidden
// fields to another model. Free-form visibility rules fail closed.
const VISIBILITY = /(?:隱藏|秘密|查詢|條件|不顯示|不輸出|省略|僅在|只有|觸發|才(?:會|可|能)?顯示|才輸出|如果|若|HIDDEN|QUERY|\b(?:if|when|only|hide|omit)\b)/iu;
const META_LABEL = /(?:規則|範例|示例|示範|備註|說明|格式|指令|初始值|注意事項|請|必須|不得)/u;
const GLOBAL_VISIBILITY = /(?:其他|其餘|全部|所有|以上|以下|整個|整份|整體|一律|任何欄位|HIDDEN\s+STATUS|QUERY\s+DISPLAY|STATUS\s+COMMAND|隱藏狀態資料|查詢回覆格式|查詢指令)/iu;
const withoutMandatoryOmission = s => String(s || '').replace(/(?:不可|不得|不准)省略(?:任何一項)?/gu, '');
const safeLabel = label => label && !META_LABEL.test(label) && !VISIBILITY.test(label) && !/^[（(「『【\[]/u.test(label);
const explicitRow = /^[ \t]*([^：:｜|\r\n]{1,48})[：:｜|][ \t]*(.*)$/u;
const emojiDirective = /^\s*(\p{Extended_Pictographic}(?:[\uFE0E\uFE0F]|\u200D\p{Extended_Pictographic})*)\s*((?:請系統|請描述|請依|請輸出|請填寫|請列出|顯示目前|描述當前).*)$/u;
function createStatusPresencePlan(template, originalGuard) {
  const source = String(template || '').trim();
  if (!source) return null;
  const guard = originalGuard || createCustomStatusGuard(String(template || ''),String(template || ''),{regularPipeRows:true});
  const fields = guard.fields.filter(f => !f.optional && safeLabel(f.label));
  // A recognized gated section does not disable rescue of independent public
  // rows. Never send the gated section or its instructions to a repair model.
  // Any additional unrecognized directive still fails closed.
  if (guard.visibilityPolicy?.sections.length) {
    const sections=guard.visibilityPolicy.sections;
    const allowed=new Map(fields.map(f=>[f.label.trim(),f]));
    const rows=[]; const seen=new Set();
    for (const [index,raw] of String(template || '').split(/\r?\n/u).entries()) {
      const section=sections.find(s=>index>=s.directiveIndex && index<s.endIndex);
      if(section){
        if(index!==section.directiveIndex && /(?:全部|所有|整個|整份|整體|其他|其餘|all|entire).{0,30}(?:隱藏|不顯示|不輸出|hide|omit)/iu.test(raw))return null;
        continue;
      }
      const line=raw.trim();
      if (!line || /^[-─━—=_*]+$/u.test(line) || /^【[^】]{0,48}狀態欄】$/u.test(line)) continue;
      const match=line.match(emojiDirective)||line.match(explicitRow);
      if (!match || !allowed.has(match[1].trim()) || VISIBILITY.test(withoutMandatoryOmission(line)) || GLOBAL_VISIBILITY.test(line)) return null;
      if(seen.has(match[1].trim()))return null;
      seen.add(match[1].trim()); rows.push(line);
    }
    if (!rows.length || seen.size!==allowed.size) return null;
    const repairTemplate=rows.join('\n');
    const repairGuard=createCustomStatusGuard(repairTemplate,repairTemplate,{regularPipeRows:true});
    const fixed=repairGuard.fields.filter(f=>!f.optional&&safeLabel(f.label));
    if(!fixed.length)return null;
    return {template:repairTemplate,guard:repairGuard,fields:fixed,mixed:true};
  }
  if (!VISIBILITY.test(withoutMandatoryOmission(source))) {
    if (!fields.length) return null;
    return {template:source, guard, fields, mixed:false};
  }
  // Only accept explicit row-by-row mixed visibility, not instruction manuals,
  // examples or globally gated status sections. Never copy the conditional rows.
  const allowed = new Map(fields.map(f => [f.label.trim(), f]));
  const rows = [];
  let localCondition = false;
  for (const raw of source.split(/\r?\n/u)) {
    const line=raw.trim();
    if (!line || /^[-─━—=_*]+$/u.test(line) || /^【[^】]{0,48}狀態欄】$/u.test(line) && !VISIBILITY.test(line)) continue;
    const match=line.match(emojiDirective) || line.match(explicitRow);
    if (!match || !safeLabel(match[1].trim()) || GLOBAL_VISIBILITY.test(line)) return null;
    const label=match[1].trim();
    if (VISIBILITY.test(withoutMandatoryOmission(match[2]))) {localCondition=true;continue;}
    if (!allowed.has(label)) return null;
    rows.push(line);
  }
  if (!localCondition || !rows.length) return null;
  const repairTemplate=rows.join('\n');
  const repairGuard=createCustomStatusGuard(repairTemplate,repairTemplate,{regularPipeRows:true});
  const fixed=repairGuard.fields.filter(f=>!f.optional&&safeLabel(f.label));
  if (!fixed.length) return null;
  return {template:repairTemplate,guard:repairGuard,fields:fixed,mixed:true};
}
function statusPresenceFallback(plan, context={}) {
  if (!plan) return '';
  const baseline=literalCreatorStatus(plan.template,'',context);
  if (baseline !== null) return markUnresolvedStatus(baseline);
  return plan.fields.map(f=>`${f.label}：本輪狀態未能確認`).join('\n');
}
// Mixed layouts deliberately accept only exact public field rows. Do not let
// mergeRepair interpret an excluded row as a continuation of a public field.
function filterStatusPresenceRepair(plan, answer) {
  if (!plan || !plan.mixed) return String(answer || '');
  const labels = new Set(plan.fields.map(f=>f.label.trim()));
  const seen = new Set();
  return String(answer || '').split(/\r?\n/u).filter(line=>{
    const match=line.match(explicitRow);
    if (!match) return false;
    const label=match[1].trim();
    if (!labels.has(label) || seen.has(label)) return false;
    seen.add(label);
    return true;
  }).join('\n');
}
module.exports={createStatusPresencePlan,statusPresenceFallback,filterStatusPresenceRepair};

// V3: a display-only, one-turn carry ledger stored on the actual AI message.
// It is not an event ledger, does not authorize state changes or reveal hidden rows.
const crypto = require('node:crypto');
const {isMissingStatusValue} = require('./status_value_completion');
const visibility = require('./creator_status_visibility');
const carryKey = s=>String(s||'').normalize('NFKC').replace(/[\uFE0E\uFE0F\u200B-\u200D\s]/gu,'').trim();
const carryRow = /^([ \t]*([^：:｜|\r\n]{1,48}?)\s*[：:｜|][ \t]*)(.*)$/u;
const dynamicRow = /(?:💭|🗯|📱|心聲|心声|內心|内心|想法|情緒|情绪|心情|反應|反应|群組|群组|群聊|訊息|消息|彈幕|弹幕|thought|mood|reaction|chat)/iu;
const protectedRow = /(?:📅|📆|🕐|🕒|🕰|⏰|⏳|時間|时间|日期|倒數|倒数|剩餘|剩余|金錢|金钱|金額|金额|餘額|余额|資產|资产|私庫|私库|存款|銀兩|银两|積分|积分|點數|点数|任務|任务|獎勵|奖励|好感|time|date|money|balance|reward|points|countdown)/iu;
const carryUnsafe = /(?:reasoning_content|userRequestSummary|系統提示詞|系统提示词|內部提示詞|内部提示词|隱藏篇章|隐藏篇章|請系統|请系统|請填寫|请填写|\{\s*"|YYYY|HH\s*:\s*MM)/iu;
const unknown = '本輪狀態未能確認';
const noPlayerThought = b=>/^[（(]?未提供心聲[）)]?$/u.test(b?.value||'');
const hash = value=>crypto.createHash('sha256').update(String(value??''),'utf8').digest('hex');
function canonicalMessage(value){
  if(Array.isArray(value))return value.map(canonicalMessage);
  if(value&&typeof value==='object')return Object.fromEntries(Object.keys(value).sort().map(k=>[k,canonicalMessage(value[k])]));
  return value;
}
const messageHash = value=>hash(typeof value==='string'?value:JSON.stringify(canonicalMessage(value)));
function createStatusCarryPlan(template, guard, scopeParts=[]) {
  const source=String(template||'');
  if(!source || !guard || source.length>16000)return null;
  if(/(?:隐藏|不显示|不输出|查询|秘密|隐秘|\b(?:secret|hidden|query)\b)/iu.test(source))return null;
  // First reuse the existing public-only plan; an explicit pipe layout can
  // also be projected, but do not relax ambiguous global hide/query policies.
  let base=createStatusPresencePlan(source,guard);
  if(!base){
    const lines=source.split(/\r?\n/u);
    const byKey=new Map(guard.fields.map(f=>[carryKey(f.label),f]));
    const rows=[];let prior=null;let unsafe=false;
    for(let i=0;i<lines.length;i++){
      const raw=lines[i].trim();
      const section=guard.visibilityPolicy?.sections?.find(s=>i>=s.directiveIndex&&i<s.endIndex);
      if(section)continue;
      if(!raw||/^[-─━—=_*]+$/u.test(raw)||/^【[^】]{0,48}狀態欄】$/u.test(raw))continue;
      const m=raw.match(carryRow);const em=raw.match(emojiDirective);const f=byKey.get(carryKey(m?.[2]||em?.[1]));
      if(f){prior=f;if(!f.optional&&!VISIBILITY.test(withoutMandatoryOmission(raw))&&!GLOBAL_VISIBILITY.test(raw)&&safeLabel(f.label))rows.push(f);else if(!f.optional){unsafe=true;break;}continue;}
      // Explicit local note attached to an already optional field only.
      if(prior?.optional && /^(?:[（(]\s*)?(?:若|如果|當|僅在|只有|無|沒有)/u.test(raw) && VISIBILITY.test(raw) && !GLOBAL_VISIBILITY.test(raw))continue;
      // A standalone mandatory header with no hidden/query semantics.
      if(/^(?:每回合|每輪|每次回覆|狀態欄格式|固定生成)/u.test(raw)&&!VISIBILITY.test(withoutMandatoryOmission(raw))&&!GLOBAL_VISIBILITY.test(raw))continue;
      unsafe=true;break;
    }
    if(unsafe||!rows.length)return null;
    base={fields:rows,guard,mixed:true};
  }
  const fields=base.fields.filter(f=>!f.optional&&safeLabel(f.label));
  if(!fields.length||fields.length>80||new Set(fields.map(f=>carryKey(f.label))).size!==fields.length)return null;
  const all=new Map(guard.fields.map(f=>[carryKey(f.label),f]));
  const fixed=new Map(fields.map(f=>[carryKey(f.label),f]));
  const prefixes=new Map();
  for(const line of source.split(/\r?\n/u)){
    const m=line.match(carryRow);if(m&&fixed.has(carryKey(m[2])))prefixes.set(carryKey(m[2]),m[1]);
  }
  const header=source.split(/\r?\n/u).find(l=>/^\s*【[^】]{0,48}狀態欄】\s*$/u.test(l))||'';
  return {fields,all,fixed,prefixes,header,guard,scope:hash(JSON.stringify([source,...scopeParts])),policy:guard.visibilityPolicy};
}
function carryBlocks(plan,text){
  const lines=String(text||'').split(/\r?\n/u);const starts=[];
  for(let i=0;i<lines.length;i++){
    const raw=lines[i];const m=raw.match(carryRow);let k=carryKey(m?.[2]);let value=m?.[3]||'';
    if(!plan.all.has(k)){
      const em=raw.trim().match(/^(\p{Extended_Pictographic}(?:[\uFE0E\uFE0F]|\u200D\p{Extended_Pictographic})*)\s*(.*)$/u);
      if(em&&plan.all.has(carryKey(em[1]))){k=carryKey(em[1]);value=em[2].replace(/^\s*[：:｜|]\s*/u,'');}
    }
    if(plan.all.has(k))starts.push({i,k,value});
  }
  const map=new Map();const duplicates=new Set();
  for(let j=0;j<starts.length;j++){
    const start=starts[j];let end=start.i+1;
    // Multiline details only when clearly attached. A different field, section
    // heading, divider or unknown emoji is never copied as part of this row.
    while(end<(starts[j+1]?.i??lines.length)){
      const line=lines[end];if(!line.trim())break;
      if(/^\s*(?:【|#{1,6}\s|[-─━—=_]{3,}|\p{Extended_Pictographic})/u.test(line))break;
      if(!/^\s*[「『“（(]|^\s+\S/u.test(line)&&!(dynamicRow.test(start.k)&&/^\s*[^：:｜|]{1,40}[：:｜|]\s*\S/u.test(line)))break;
      end++;
    }
    const block=lines.slice(start.i,end).join('\n');
    const value=[start.value,...lines.slice(start.i+1,end)].join('\n').trim();
    const valid=Boolean(value&&!isMissingStatusValue(value)&&!carryUnsafe.test(block)&&!/[{}]/u.test(block)&&block.length<=2400&&end-start.i<=20&&!plan.guard.missing(block).some(l=>carryKey(l)===start.k));
    if(map.has(start.k))duplicates.add(start.k);
    else map.set(start.k,{...start,end,block,value,valid});
  }
  for(const k of duplicates)map.delete(k);
  return {lines,map,duplicates};
}
function snapshotStatusCarry(plan,text){
  if(!plan)return '';
  const parsed=carryBlocks(plan,text);
  const rows=[];let size=0;
  for(const f of plan.fields){const b=parsed.map.get(carryKey(f.label));if(!b?.valid||size+b.block.length+1>10000)continue;rows.push(b.block);size+=b.block.length+1;}
  return rows.join('\n');
}
function readStatusCarry(plan,meta,legacy='',messageText=''){
  if(!plan)return {status:'',pending:[]};
  if(meta){
    // An edit, profile switch or template revision invalidates this snapshot;
    // never fall back to the old metadata in a different identity scope.
    if(meta.scope!==plan.scope||meta.hash!==messageHash(messageText)||typeof meta.status!=='string'||!Array.isArray(meta.pending))return {status:'',pending:[]};
    return {status:snapshotStatusCarry(plan,meta.status),pending:meta.pending.filter(k=>typeof k==='string'&&plan.fixed.has(k))};
  }
  return {status:snapshotStatusCarry(plan,legacy),pending:[]};
}
function statusCarryDirective(plan,prior){
  if(!plan)return '';
  const due=(prior?.pending||[]).map(k=>plan.fixed.get(k)?.label).filter(Boolean);
  return '【固定狀態欄逐欄更新】每輪完整輸出所有固定欄位。上一輪缺漏而暫補的欄位，本輪必須依當前有效劇情重新確認並輸出；數值、服裝等未變的事實可以維持原值；心聲、反應、群組新訊息不得照抄舊句。不得重播事件、虛構玩家心聲或展開條件／隱藏欄位。'+(due.length?' 本輪必須重新確認的欄位：'+JSON.stringify(due):'');
}
function statusCarryNeeds(plan,current,raw,prior,options={}){
  if(!plan)return [];
  const now=carryBlocks(plan,current).map, original=carryBlocks(plan,raw).map, old=carryBlocks(plan,prior?.status).map;
  const equal=(a,b)=>a&&b&&carryKey(a.value)===carryKey(b.value);
  return (prior?.pending||[]).filter(k=>{
    if(!plan.fixed.has(k)||protectedRow.test(k)||options.protect?.(k))return false;
    const b=now.get(k),p=old.get(k),r=original.get(k);
    return !b?.valid || (!noPlayerThought(b)&&equal(b,p)&&(dynamicRow.test(k)||!r?.valid));
  });
}
function reconcileStatusCarry(plan,current,raw,prior,repair='',options={}){
  const src=String(current||'');if(!plan)return {status:src,pending:[],carried:[],snapshot:''};
  const parsed=carryBlocks(plan,src), original=carryBlocks(plan,raw).map, old=carryBlocks(plan,prior?.status).map;
  const repairs=carryBlocks(plan,repair).map;
  const due=new Set(prior?.pending||[]),pending=[],carried=[];
  const equal=(a,b)=>Boolean(a&&b&&carryKey(a.value)===carryKey(b.value));
  const replacements=new Map(),insertions=[];
  const accepted=(b,k)=>b?.valid&&(!options.safe||options.safe(b.block,k));
  for(const [k,f] of plan.fixed){
    // Ambiguous duplicate rows remain under the original guard, not rewritten.
    if(parsed.duplicates.has(k)){pending.push(k);continue;}
    const b=parsed.map.get(k),r=original.get(k),p=old.get(k),candidate=repairs.get(k);
    const currentValid=accepted(b,k), priorValid=accepted(p,k);
    const dynamic=dynamicRow.test(k)&&!noPlayerThought(b),protectedValue=protectedRow.test(k)||options.protect?.(k);
    const authoritative=Boolean(options.authoritative?.(k));
    const stale=currentValid&&priorValid&&equal(b,p)&&(dynamic||(!r?.valid&&!authoritative));
    if(currentValid&&(!stale||noPlayerThought(b)))continue;
    // Earlier deterministic settlement/clock routines are authoritative. Do
    // not let a late repair model overwrite a valid server-owned value.
    if(currentValid&&authoritative&&!dynamic)continue;
    let replacement='';
    if(due.has(k)&&!protectedValue&&accepted(candidate,k)&&(!dynamic||!equal(candidate,p)))replacement=candidate.block;
    else if(!due.has(k)&&priorValid){replacement=p.block;pending.push(k);carried.push(k);}
    else {replacement=(plan.prefixes.get(k)||`${f.label}：`)+unknown;pending.push(k);}
    if(b)replacements.set(b.i,{end:b.end,text:replacement});
    else insertions.push({k,text:replacement});
  }
  const before=new Map();const order=[...plan.fixed.keys()];
  for(const item of insertions){
    const after=[...parsed.map.values()].filter(b=>plan.fixed.has(b.k)&&order.indexOf(b.k)>order.indexOf(item.k)).sort((a,b)=>a.i-b.i)[0];
    // If no later fixed field, insert immediately after the last known fixed
    // block, before any optional section or its heading.
    const last=[...parsed.map.values()].filter(b=>plan.fixed.has(b.k)).sort((a,b)=>b.end-a.end)[0];
    const at=after?.i??last?.end??0;
    if(!before.has(at))before.set(at,[]);before.get(at).push(item.text);
  }
  const out=[];
  if(!src.trim()&&insertions.length){const header=plan.header;if(header)out.push(header);}
  for(let i=0;i<=parsed.lines.length;){
    if(before.has(i))out.push(...before.get(i));
    if(i===parsed.lines.length)break;
    if(replacements.has(i)){const x=replacements.get(i);out.push(x.text);i=x.end;}else out.push(parsed.lines[i++]);
  }
  let status=out.join('\n').trim();
  // A prior value is never evidence to reveal a conditional section.
  if(carried.some(k=>plan.policy?.conditionKeys?.has(visibility.key(plan.fixed.get(k)?.label))))status=visibility.filter(plan.policy,status,{recovered:true}).status;
  return {status,pending,carried,snapshot:snapshotStatusCarry(plan,status)};
}
function makeStatusCarryMeta(plan,status,pending,messageText){
  if(!plan)return null;
  return {scope:plan.scope,hash:messageHash(messageText),status:snapshotStatusCarry(plan,status),pending:[...new Set(pending||[])].filter(k=>plan.fixed.has(k))};
}
function memoryBodyWithoutCarriedStatus(data){
  const text=String(data?.text||'');const meta=data?.statusCarryV3;
  const end=data?.creatorStatusBodyEnd;
  if(!Array.isArray(meta?.pending)||!meta.pending.length||meta.hash!==messageHash(text)||data.creatorStatusTextHash!==hash(text)||!Number.isInteger(end)||end<=0||end>=text.length)return text;
  return text.slice(0,end).trimEnd();
}
Object.assign(module.exports,{memoryBodyWithoutCarriedStatus,createStatusCarryPlan,snapshotStatusCarry,readStatusCarry,statusCarryDirective,statusCarryNeeds,reconcileStatusCarry,makeStatusCarryMeta});
