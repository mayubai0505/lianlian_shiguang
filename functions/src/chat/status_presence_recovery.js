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
const explicitRow = /^\s*([^：:\n]{1,48})[：:]\s*(.*)$/u;
const emojiDirective = /^\s*(\p{Extended_Pictographic}(?:[\uFE0E\uFE0F]|\u200D\p{Extended_Pictographic})*)\s*((?:請系統|請描述|請依|請輸出|請填寫|請列出|顯示目前|描述當前).*)$/u;
function createStatusPresencePlan(template, originalGuard) {
  const source = String(template || '').trim();
  if (!source) return null;
  const guard = originalGuard || createCustomStatusGuard(String(template || ''));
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
    const repairGuard=createCustomStatusGuard(repairTemplate);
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
  const repairGuard=createCustomStatusGuard(repairTemplate);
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
