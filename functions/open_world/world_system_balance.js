'use strict';
// Fictional creator status only. Never used for wallet/billing or NPC affinity.
const normalize = s => String(s || '').normalize('NFKC');
const deniedRole = /(?:不得|禁止|不允許|不允许|不可|不能|不是|並非|并非|無權|无权|不可以|不作為|不作为)/u;
const roleStatement = /(?:玩家|使用者|主角)\s*(?:的\s*(?:身[分份]|角色)\s*[：:]\s*|(?:將|将|可以|可|必須|必须)?\s*(?:是|為|为|擔任|担任|扮演|充當|充当|作為|作为|當|当)\s*(?:一個|一个|一名|本世界的)?\s*)系統(?=$|[\s，,。；;、！!）)】]|(?:，|。|負責|负责|管理|發放|发放|本身))/u;
function hasFictionalSystemRole(worldSetting, worldLore, profileIdentity) {
  const creator = normalize([worldSetting, worldLore].filter(Boolean).join('\n'));
  const clauses = s => normalize(s).split(/[\n。；;！？!?]/u).map(x=>x.trim());
  // Fail closed on a creator prohibition involving the player's system role.
  if (clauses(creator).some(c=>deniedRole.test(c)&&/(?:玩家|使用者|主角)/u.test(c)&&/系統|系统/u.test(c))) return false;
  const positive = s=>clauses(s.replace(/系统/gu,'系統')).some(c=>!deniedRole.test(c)&&!/(?:如果|假設|假设|例如|範例|范例|曾經|曾经)/u.test(c)&&roleStatement.test(c));
  const identity = normalize(profileIdentity).replace(/系统/gu,'系統').trim();
  return positive(creator) || positive(identity) || /^(?:(?:身[分份]|角色)[：:]\s*)?系統$/u.test(identity);
}
const amount = '(?:\\d{1,3}(?:,\\d{3})+|\\d{1,12})';
const unit = '(?:金幣|金币|銀兩|银两|銅錢|铜钱|點數|点数|積分|积分|靈石|灵石|信用點|信用点|元|幣|币|金|銀|银|點|点)';
const command = new RegExp('^(?:系[統统]\\s*[：:]\\s*)?(?:(?:現在|现在|本輪|本轮|立即)\\s*)?(?:發放|发放|發給|发给|給予|给予|派發|派发)\\s*(?:獎勵|奖励|獎金|奖金)\\s*[：:]?\\s*('+amount+')\\s*(?:'+unit+')?\\s*[,，、；;。]\\s*(?:(?:目前|當前|当前|現有|现有|最新)\\s*)?(?:帳戶|账户|賬戶|账戶|账戶|账户)\\s*(?:餘額|余额)\\s*(?:為|为|是|變為|变为|更新為|更新为|[：:=])?\\s*('+amount+')\\s*('+unit+')?\\s*[。.!！]?$', 'u');
function parseSystemRewardBalance({action,playerMessage,worldSetting,worldLore,profileIdentity}) {
  if(action!=='send'||!hasFictionalSystemRole(worldSetting,worldLore,profileIdentity))return null;
  let text=normalize(playerMessage).trim();
  if(text.length>240)return null;
  if(text.startsWith('(')&&text.endsWith(')'))text=text.slice(1,-1).trim();
  const match=text.match(command);if(!match)return null;
  const reward=Number(match[1].replace(/,/g,'')),balance=Number(match[2].replace(/,/g,''));
  if(!Number.isSafeInteger(reward)||!Number.isSafeInteger(balance)||reward<=0||balance<0||balance>999999999999||reward>999999999999)return null;
  return {balance,unit:match[3]||''};
}
const labelKey=s=>normalize(s).replace(/[\p{Extended_Pictographic}\p{Emoji_Presentation}\uFE0F\u200D\s*•【】\[\]：:]/gu,'').replace(/^(?:目前|當前|当前|現有|现有|最新)/u,'').replace(/(?:账户|賬戶|账戶|账户)/gu,'帳戶').replace(/余额/gu,'餘額');
const rowPattern=/^([ \t]*([^：:\n]{1,48})[：:][ \t]*)([^\n]*)$/u;
const scalar=/^([+-]?(?:\d{1,3}(?:,\d{3})+|\d{1,12}))([ \t]*(?:[\p{Script=Han}A-Za-z]{0,8}))$/u;
function balanceRows(text) {
  return String(text||'').split(/\r?\n/u).flatMap((line,index)=>{const m=line.match(rowPattern); if(!m)return [];const key=labelKey(m[2]);return /^(?:帳戶餘額|餘額)$/u.test(key)?[{index,prefix:m[1],key,value:m[3]}]:[];});
}
function applySystemRewardBalance({current,previous,template,declared}) {
  const text=String(current||'');const unchanged={status:text,updatedRows:0};
  if(!declared||!Number.isSafeInteger(declared.balance)||declared.balance<0)return unchanged;
  // Only a single visible, pre-existing account balance row is eligible. No new
  // row is inserted; ambiguous multiple currencies/rows stay model-owned.
  const now=balanceRows(text),prior=balanceRows(previous),defs=balanceRows(template);
  if(now.length!==1||prior.length!==1||prior[0].key!==now[0].key||defs.length!==1||defs[0].key!==now[0].key)return unchanged;
  const row=now[0]; const before=normalize(prior[0].value).trim().match(scalar);
  if(!before)return unchanged;
  const after=normalize(row.value).trim().match(scalar);
  if(!after&&!/^(?:未確認|未确认|未知|待確認|待确认|尚未設定|尚未设定)$/u.test(row.value.trim()))return unchanged;
  const existingUnit=before[2].trim();
  if(/(?:花花|台幣|台币|新臺幣|人民幣|人民币|美元|港幣|港币|TWD|USD|CNY|HKD)/iu.test(existingUnit))return unchanged;
  if(declared.unit&&normalize(declared.unit)!==normalize(existingUnit))return unchanged;
  if(after&&after[2].trim()!==existingUnit)return unchanged;
  const formatted=before[1].includes(',')?String(declared.balance).replace(/\B(?=(\d{3})+(?!\d))/g,','):String(declared.balance);
  const result=row.prefix+formatted+before[2]; const lines=text.split(/\r?\n/u);
  if(lines[row.index]===result)return unchanged;
  lines[row.index]=result;
  return {status:lines.join('\n'),updatedRows:1};
}
module.exports={hasFictionalSystemRole,parseSystemRewardBalance,applySystemRewardBalance};
