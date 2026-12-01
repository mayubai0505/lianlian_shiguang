'use strict';
// Only explicit public fields from the existing presence plan are eligible.
// Never infer visibility from generated text or use arbitrary object values.
const ROW = /^\s*([^：:\n]{1,48})[：:]\s*(.*)$/u;
const UNKNOWN = /^(?:[-—–─_…\.\s]+|未知|不明|未設定|無資料|待確認|無法判斷|尚未確認|未確認|本輪狀態未能確認|N\/A|null|undefined)$/iu;
const UNSAFE = /(?:reasoning_content|userRequestSummary|系統提示詞|內部提示詞|隱藏篇章|請系統|請填寫|根據劇情|\{\s*"|YYYY|HH\s*:\s*MM)/iu;
const DURABLE = /(?:位分|官職|爵位|修為|境界|等級|聲望|資產|餘額|私庫|存款|金錢|金幣|銀兩|積分|持有物品|已獲得|累積進度)/u;
const DYNAMIC = /(?:倒數|剩餘|距離|時間|日期|心聲|想法|情緒|心情|位置|地點|群聊|群組|訊息|對話|狀態|當前|目前|本輪|任務)/u;
const labelsOf = plan => new Set((plan?.fields || []).filter(f=>!f.optional).map(f=>String(f.label||'').trim()).filter(Boolean));
function safeValue(value, isGuidance=()=>false) {
  if (typeof value !== 'string' && !(typeof value==='number' && Number.isFinite(value))) return '';
  const s=String(value).trim();
  return s && s.length<=500 && !/[\r\n{}]/u.test(s) && !UNKNOWN.test(s) && !UNSAFE.test(s) && !isGuidance(s) ? s : '';
}
function publicRows(text,plan,isGuidance) {
  const labels=labelsOf(plan), found=new Map();
  for(const line of String(text||'').split(/\r?\n/u)) {
    const m=line.match(ROW); if(!m)continue;
    const label=m[1].trim(), value=safeValue(m[2],isGuidance);
    if(labels.has(label)&&value&&!found.has(label))found.set(label,value);
  }
  return found;
}
function recoverTypedStatus(value,plan,isGuidance) {
  if(typeof value==='string')return value.slice(0,10000);
  if(!plan || !value || typeof value!=='object' || Array.isArray(value))return '';
  const labels=labelsOf(plan), rows=[];
  for(const label of labels) {
    if(!Object.prototype.hasOwnProperty.call(value,label))continue;
    const v=safeValue(value[label],isGuidance);
    if(v)rows.push(`${label}：${v}`);
  }
  return rows.join('\n').slice(0,10000);
}
// Copy only known persistent scalar values, not previous thoughts/locations or
// conditional fields. Preserve every current confirmed value. Do not create facts.
function durablePriorRows(previous,plan,isGuidance) {
  return [...publicRows(previous,plan,isGuidance)].filter(([label])=>DURABLE.test(label)&&!DYNAMIC.test(label))
    .map(([label,value])=>`${label}：${value}`).join('\n');
}
// Final display-only fallback, not a confirmed state snapshot. For complex
// author layouts with no explicit public plan, leave output unchanged.
function publicDisplayFallback(plan,previous,isGuidance) {
  const stable=publicRows(durablePriorRows(previous,plan,isGuidance),plan,isGuidance);
  return [...labelsOf(plan)].map(label=>`${label}：${stable.get(label)||'本輪狀態未能確認'}`).join('\n').slice(0,10000);
}
module.exports={recoverTypedStatus,durablePriorRows,publicDisplayFallback};
