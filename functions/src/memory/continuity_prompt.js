'use strict';
// Only receives candidates already resolved and evidence-filtered by core.
const criticalLabels = Object.freeze({
  'relationship.status': '目前已確認關係',
  'worldline.pregnancy_status': '目前世界線懷孕狀態',
  'worldline.identity': '目前世界線身分',
});
const budgets = {story:1000, immersive:2500, resonance:2500, daily:2800, gemini:2800};
const clean = v => String(v ?? '').replace(/[\r\n]+/g,' ').trim();
function formatContinuityMemories(items, mode, {opening=false}={}) {
  const budget=opening?1000:(budgets[mode] || 2800);
  const critical=[], optional=[], seen=new Set();
  for (const item of Array.isArray(items)?items:[]) {
    if (!item || item.active===false) continue;
    const label=Object.prototype.hasOwnProperty.call(criticalLabels,item.factKey)?criticalLabels[item.factKey]:null;
    const value=clean(item.factValue), content=clean(item.content);
    if(item.scope==='session' && label && (value || content)) {
      if(seen.has(item.factKey)) continue;
      seen.add(item.factKey);
      // A structured value is capped at 240 in core. Keep the entire value; never cut mid-fact.
      critical.push(`- ${label}：${value || content}`);
      // Keep explanatory evidence text when space permits, after all critical values.
      if(value && content && value !== content) optional.push(`- [本聊天室世界線補充] ${content}`);
    } else if(content) {
      const scope={session:'本聊天室世界線',character:'此角色長期記憶',profile:'玩家檔案記憶'}[item.scope] || '既有共同回憶';
      optional.push(`- [${scope}] ${item.title?`[${clean(item.title)}] `:''}${item.subtitle?`(${clean(item.subtitle)}) `:''}${content}`);
    }
  }
  let out='';
  function add(line){if(out.length+line.length>budget)return false;out+=line;return true;}
  if(critical.length){
    add('\n【本聊天室已確認的狀態｜依最新明確事件更新】');
    for(const line of critical) add('\n'+line);
  }
  const heading='\n【本輪可能相關的背景記憶｜不是本輪必須提及】';
  let started=false;
  for(const line of optional){
    if(!started){if(out.length+heading.length+1+line.length>budget)continue;add(heading);started=true;}
    add('\n'+line);
  }
  return out;
}
module.exports={formatContinuityMemories};
