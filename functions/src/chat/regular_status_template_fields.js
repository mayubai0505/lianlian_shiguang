'use strict';
// General-character validation only. Keep the original creator prompt intact.
// Recognize high-confidence rule rows, not arbitrary colon-containing prose.
const FIELD = /^\s*([^\r\n：:｜|]{1,48})\s*[：:｜|]\s*(.*)$/u;
const EMOJI = /^(\p{Extended_Pictographic}(?:[\uFE0E\uFE0F]|\u200D\p{Extended_Pictographic})*)\s*(.*)$/u;
const key = s => String(s || '').normalize('NFKC').replace(/[\uFE0E\uFE0F\u200B-\u200D]/gu,'').replace(/\s+/gu,'').trim();
const metaKey = s => key(s).replace(/^[#※＊*•▸\-【\[(]+|[】\])]+$/gu,'');
const RANGE = /^(?:\d+(?:\.\d+)?%?)[~～–—至-](?:\d+(?:\.\d+)?%?)$/u;
const META = /^(?:(?:強制|固定|數值|變動|增減|顯示|輸出|更新|計算|判定|觸發|鎖定|隱藏|條件|好感度|羈絆|狀態欄|使用|強制鎖定)*規則|備註|注意事項|補充說明|格式說明|輸出格式|顯示格式|範例|示例|示範)$/u;
function isRuleRow(label,value) {
  const k = metaKey(label);
  if (RANGE.test(k) || META.test(k)) return true;
  if (/^(?:顯示位置|輸出位置|放置位置)$/u.test(k)) {
    return /正文|回覆|狀態欄|最[上下底頂]方?|末尾|結尾|開頭|頁面|訊息|底部|頂部/u.test(value);
  }
  return false;
}
// A whole parenthesized instruction after an emoji is not a label. A colon
// *after* a closed parenthesis (e.g. 💗羈絆（角色）：...) is a real delimiter.
function wrappedContent(value) {
  const text = String(value || '').trim();
  if (!/^[（(]/u.test(text)) return null;
  let depth=0;
  for (let i=0;i<text.length;i++) {
    if (/[（(]/u.test(text[i])) depth++;
    else if (/[）)]/u.test(text[i])) {
      if (--depth < 0) return null;
      if (!depth) return text.slice(i+1).trim() ? null : text.slice(1,i);
    }
  }
  return null;
}
function emojiInstructionRow(line) {
  const m=String(line).trim().match(EMOJI);
  if (!m) return null;
  const inner=wrappedContent(m[2]);
  const datePattern=/(?:Y{2,4}[\/年.\-]M{1,2}|YYYY|HH\s*[:：]\s*mm|年\/月\/日)/iu;
  if (inner !== null && (/[：:]/u.test(inner) || /請(?:系統|描述|依|輸出|填寫|列出)|顯示|描述|當下|目前|心[裡理]話|心聲/u.test(inner) || (key(m[1])==='📅' && datePattern.test(inner)))) {
    return {label:m[1],row:`${m[1]}：${m[2]}`};
  }
  if (key(m[1])==='📅' && datePattern.test(m[2]) && !/^[：:]/u.test(m[2]) && /^(?:Y{2,4}|HH)/iu.test(m[2])) {
    return {label:m[1],row:`${m[1]}：${m[2]}`};
  }
  return null;
}
function classifyRegularStatusTemplate(template) {
  const source=String(template || '');
  const rows=source.split(/\r?\n/u);
  const ruleLabels=new Set();
  let ignored=0, normalized=0;
  const output=rows.map(raw=>{
    const line=raw.trim();
    const emoji=emojiInstructionRow(line);
    if (emoji) {normalized++; return emoji.row;}
    const row=line.match(FIELD);
    if (!row) return raw;
    if (isRuleRow(row[1],row[2])) {
      ignored++; ruleLabels.add(key(row[1]));
      // Non-field directive preserves text for the guard's group-count rules,
      // while the old parser skips the directive heading. The model sees source.
      return `#狀態欄規則 ${line.replace(/[：:｜|]/gu, "，")}`;
    }
    // Explicit local conditional prose with a colon must not become a field.
    // Keep it on the same line, with a non-field separator, so the previous
    // field's existing optional-condition parser can see it.
    if (/^(?:若|如果|當|僅在|只有)[^\n]{0,100}(?:此欄|該欄|本欄)/u.test(line) && /隱藏|不顯示|不輸出|才顯示|才輸出|省略/u.test(line)) {
      ignored++; ruleLabels.add(key(row[1])); return line.replace(/[：:｜|]/gu,'，');
    }
    return raw;
  });
  return {source,validationTemplate:output.join('\n'),changed:ignored+normalized>0,ignored,normalized,ruleLabels};
}
// Strip only recognized author-rule rows inside an already recognized footer.
// Never search/strip story prose, or arbitrary unknown fields. Protect headers
// with the same protectRegularOpening wrapper already used by core.js.
function withRegularStatusRuleCleanup(base, spec) {
  if (!spec.changed || !spec.ruleLabels.size) return base;
  const declared=new Set(base.fields.map(f=>key(f.label)));
  function strip(text) {
    const source=String(text || '');
    const body=base.bodyOnly(source);
    if (body.length>=source.length || !source.startsWith(body)) return source;
    const tail=source.slice(body.length).split('\n');
    const cleaned=tail.filter(line=>{
      const row=line.match(FIELD);
      if (!row || declared.has(key(row[1]))) return true;
      return !(spec.ruleLabels.has(key(row[1])) && isRuleRow(row[1],row[2]));
    }).join('\n');
    return body+cleaned;
  }
  const map=(method,text,...args)=>{
    const result=base[method](strip(text),...args.map((arg,i)=>i===0 && typeof arg==='string'?strip(arg):arg));
    return {...result,text:strip(result.text)};
  };
  return {...base,
    clean:text=>strip(base.clean(strip(text))),
    missing:text=>base.missing(strip(text)),
    validate:text=>base.validate(strip(text)),
    mergeRepair:(text,repair)=>map('mergeRepair',text,repair),
    salvage:(text,previous,context)=>map('salvage',text,previous,context),
    carryForward:(text,previous,context)=>map('carryForward',text,previous,context),
  };
}
module.exports={classifyRegularStatusTemplate,withRegularStatusRuleCleanup};
