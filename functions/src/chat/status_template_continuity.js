'use strict';
// A template revision changes presentation, not the same room's saved progress.
const ROW=/^([ \t]*([^：:｜|\r\n]{1,48})[：:｜|][ \t]*)(.*)$/u;
const key=s=>String(s).normalize('NFKC').replace(/[\p{Extended_Pictographic}\p{Emoji_Presentation}\uFE0E\uFE0F\u200D\s]/gu,'').replace(/^[-*•｜|]+/u,'');
const hidden=/(?:隱藏|不顯示|不輸出|才顯示|才輸出|僅在|只有|查詢|觸發|條件|\b(?:if|when|hidden|query)\b)/iu;
const meta=/(?:規則|範例|示例|說明|備註|指令|格式|注意|初始值|起始值)/u;
const dynamic=/(?:心聲|內心|想法|情緒|心情|對話|聊天|訊息|群組|秘密|隱藏)/u;
function rows(text){return String(text||'').split(/\r?\n/u).map(line=>{const m=line.match(ROW);return m?{prefix:m[1],label:m[2],key:key(m[2]),value:m[3].trim()}:null;}).filter(r=>r&&r.key);}
function definitions(template){
  // Complex visibility rules are not safely migratable without an explicit schema.
  if(hidden.test(String(template||'')))return new Map();
  const result=new Map(), duplicates=new Set();
  for(const r of rows(template)){if(meta.test(r.label)||dynamic.test(r.label)||/^[（(「『]/u.test(r.label.trim()))continue;if(result.has(r.key))duplicates.add(r.key);result.set(r.key,r);}
  for(const k of duplicates)result.delete(k);return result;
}
const valid=v=>v&&!/^(?:[-—…\s]+|未知|未確認|待確認|未設定|本輪狀態未能確認|null|undefined)$/iu.test(v);
function migrateStatus(template,prior){
  const defs=definitions(template), old=new Map(), dup=new Set();
  for(const r of rows(prior)){if(!defs.has(r.key)||!valid(r.value))continue;if(old.has(r.key))dup.add(r.key);old.set(r.key,r.value);}
  return [...defs].filter(([k])=>old.has(k)&&!dup.has(k)).map(([k,r])=>r.prefix+old.get(k)).join('\n');
}
function extractMigratableFooter(template,text){
  const lines=String(text||'').trim().split(/\r?\n/u), defs=definitions(template);
  if(!defs.size)return '';
  // Only a contiguous labelled tail, not an opening time header or dialogue.
  let start=lines.length, hits=0;
  for(let i=lines.length-1;i>=0;i--){const line=lines[i].trim();if(!line||/^---$/u.test(line)){start=i;continue;}if(/^【[^】]*狀態欄】$/u.test(line)){start=i;break;}const m=line.match(ROW);if(!m||/^[（(「『]/u.test(line))break;if(defs.has(key(m[2])))hits++;start=i;}
  if(!hits||start===0||!lines.slice(0,start).some(s=>s.trim()&&!ROW.test(s)))return '';
  return migrateStatus(template,lines.slice(start).join('\n'));
}
const progress=/(?:金錢|金幣|銀兩|私庫|帳戶|餘額|存款|資產|貨幣|靈石|信用點|幣$|好感|親密|信任|聲望|等級|經驗|修為|生命|血量|體力|魔力|耐力|進度|積分|點數)/u;
const numberToken=/^[+-]?\d[\d,，]*(?:\.\d+)?(?:\s*[%％])?(?:\s*[^\d\s（）()]{1,12})?$/u;
function numeric(v){const s=String(v||'').normalize('NFKC').replace(/[,，]/gu,'').trim();const m=s.match(/^([+-]?\d+(?:\.\d+)?)(?:\s*%)?/u);return m&&numberToken.test(s)?Number(m[1]):null;}
// Only prevent resets to a literal initial value. A real event may legitimately
// reach the same value; broad event cues intentionally fail open.
function protectInitialReset({template,current,previous,evidence='',regenerate=false}){
  const defs=definitions(template), prior=new Map(rows(migrateStatus(template,previous)).map(r=>[r.key,r.value]));
  const event=/(?:購買|買下|付款|支付|扣除|消耗|獲得|領取|收入|花費|賣出|出售|交易|獎勵|報酬|受傷|攻擊|戰鬥|治療|恢復|升級|降級|增加|減少|下降|提升|完成|失敗|扣款|重置|歸零|清空|好感|信任|聲望|經驗|升階|受損|死亡|復活|休息|訓練)/u;
  let restored=0;
  const status=String(current||'').split(/\r?\n/u).map(line=>{const m=line.match(ROW);if(!m)return line;const k=key(m[2]),def=defs.get(k),old=prior.get(k);if(!def||!old||!progress.test(k))return line;
    const initial=def.value.replace(/^(?:初始(?:值)?|起始(?:值)?)\s*[：:=]?\s*/u,'');const a=numeric(initial),b=numeric(m[3]),c=numeric(old);
    if(a===null||b!==a||c===null||c===b||(!regenerate&&event.test(String(evidence))))return line;
    restored++;return m[1]+old;
  }).join('\n');return {status,restored};
}
module.exports={migrateStatus,extractMigratableFooter,protectInitialReset};
