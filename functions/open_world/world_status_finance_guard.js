'use strict';
// Fictional scalar balances only. Never read or write platform wallets.
// Current-turn, explicit, completed events are the only deterministic evidence.
const keyOf = label => String(label).normalize('NFKC').replace(/[\p{Extended_Pictographic}\p{Emoji_Presentation}\uFE0F\u200D\s：:]/gu,'').replace(/^[-*•]+/u,'');
const financialLabel=/(?:金錢|金钱|銀兩|银两|私庫|私库|銀庫|银库|錢包|钱包|荷包|錢袋|钱袋|餘額|余额|存款|現金|现金|金幣|金币|銅錢|铜钱|元寶|元宝|財產|财产|資金|资金|貨幣|货币|結餘|结余|資產|资产|銀票|银票|帳戶|账户|帳號餘款|賬戶|賬號餘款|信用點|信用点|靈石|灵石|貝幣|贝币|balance|wallet|cash|money|funds|savings|currency|bankaccount|treasury|wealth|credits)/iu;
const forbiddenLabel=/(?:花花|好感|價格|价格|售價|售价|單價|单价|匯率|汇率|獎勵|奖励|費用|费用|消費|消费|花費|花费|交易|任務|任务|紀錄|记录|記錄|累計|累计|總收入|总收入|債務|债务|欠款|倒[數数]|price|exchange.?rate|reward|expense|debt|countdown|affection)/iu;
function isFinancial(label,template=''){const k=keyOf(label);if(forbiddenLabel.test(k))return false;if(financialLabel.test(k)||/(?:幣|币|錢|钱|銀|银|鈔|钞)$/u.test(k))return true;
 // Unknown resource names are only balances if the creator identifies them as money.
 const escaped=String(label).trim(); return String(template).split(/\r?\n/u).some(l=>{const clean=keyOf(l);return (clean.startsWith(k)||l.includes('「'+escaped+'」')||l.includes('【'+escaped+'】'))&&financialLabel.test(clean)&&!forbiddenLabel.test(clean);});}
const row=/^([ \t]*([^\n：:]{1,64})[：:][ \t]*)([^\n\r]*)$/u;
const norm=s=>String(s).normalize('NFKC').trim();
const aliasGroups=[['兩','两','兩銀子','两银子','兩銀','两银','兩白銀','两白银','銀兩','银两'],['金幣','金币','枚金幣','枚金币'],['文','文銅錢','文铜钱'],['銅錢','铜钱'],['元寶','元宝'],['元','塊','块'],['靈石','灵石'],['信用點','信用点'],['貝幣','贝币'],['USD','US$','美元','美金'],['TWD','NT$','新台幣','新臺幣','台幣','臺幣'],['EUR','€','歐元','欧元'],['GBP','£','英鎊','英镑'],['JPY','日圓','日元','円'],['CNY','RMB','人民幣','人民币'],['HKD','HK$','港幣','港币','港元'],['KRW','₩','韓元','韩元'],['BTC','₿','比特幣','比特币'],['ETH','以太幣','以太币']];
// Aliases are optional conveniences, never the supported-currency list. Bare $/¥ are not ISO codes.
const aliasMap=new Map(aliasGroups.flatMap(g=>g.map(u=>[norm(u).toLowerCase(),g])));
const unitKey=u=>norm(u).toLowerCase();
const normalizedUnit=u=>aliasMap.get(unitKey(u))?.[0]||unitKey(u);
const unitAliases=u=>[...new Set([norm(u),...(aliasMap.get(unitKey(u))||[])])];
const amount='(?:[0-9]{1,3}(?:[,，][0-9]{3})+(?:\\.[0-9]{1,18})?|[0-9]{1,30}(?:\\.[0-9]{1,18})?|[零〇一二兩两三四五六七八九十百千萬万億亿]{1,20})';
const SCALE=10n**18n;
function decimal(s){s=norm(s).replace(/[,，]/gu,'');if(/^\d{1,30}(?:\.\d{1,18})?$/u.test(s)){const [a,b='']=s.split('.');return {n:BigInt(a)*SCALE+BigInt(b.padEnd(18,'0')),precision:b.length};}if(!/^[零〇一二兩两三四五六七八九十百千萬万億亿]+$/u.test(s))return null;const d='零一二三四五六七八九';let total=0n,part=0n,digit=0n,used=false;for(const c of s.replace(/[兩两]/gu,'二').replace(/〇/gu,'零')){if(d.includes(c)){digit=digit*10n+BigInt(d.indexOf(c));used=true;continue;}const scale={十:10n,百:100n,千:1000n,萬:10000n,万:10000n,億:100000000n,亿:100000000n}[c];if(scale===100000000n){total=(total+part+digit||1n)*scale;part=0n;}else if(scale===10000n){total+=(part+digit||1n)*scale;part=0n;}else part+=(used?digit:1n)*scale;digit=0n;used=false;}return {n:(total+part+digit)*SCALE,precision:0};}
function formatDecimal(n,precision=0,grouped=false){const neg=n<0n;n=neg?-n:n;let a=(n/SCALE).toString();if(grouped)a=a.replace(/\B(?=(\d{3})+(?!\d))/gu,',');let b=(n%SCALE).toString().padStart(18,'0').replace(/0+$/u,'').padEnd(precision,'0');return (neg?'-':'')+a+(b?'.'+b:'');}
const escapeRx=s=>String(s).replace(/[.*+?^${}()|[\]\\]/gu,'\\$&');
// Currency tokens come from the existing balance, not a guess from arbitrary prose.
// Supports Unicode words, scripts, symbols, and names with spaces, hyphens or apostrophes.
const validUnit=u=>u.length>0&&u.length<=48&&/[\p{L}\p{Sc}\p{So}]/u.test(u)&&/^[\p{L}\p{M}\p{Sc}\p{So}\p{Sk}\p{Pd}\p{Pc}\s.'’·・/]+$/u.test(u)&&!/[\r\n]/u.test(u);
const scalarArabic=/^([^0-9]*?)([0-9]{1,3}(?:,[0-9]{3})+(?:\.[0-9]{1,18})?|[0-9]{1,30}(?:\.[0-9]{1,18})?)([^0-9]*)$/u;
function scalar(v){const raw=norm(v);const note=raw.match(/^(.*?)[ \t]*[（(]([^()（）\r\n]*)[）)][ \t]*$/u);const base=note?note[1].trim():raw;let m=base.match(scalarArabic);if(!m){const known=aliasGroups.flat().sort((a,b)=>b.length-a.length).map(escapeRx).join('|');m=base.match(new RegExp(`^()([零〇一二兩两三四五六七八九十百千萬万億亿]+)([ \\t]*(?:${known}))$`,'iu'))||base.match(/^()([零〇一二兩两三四五六七八九十百千萬万億亿]+)([^零〇一二兩两三四五六七八九十百千萬万億亿]+)$/u);}
 if(!m)return null;const before=m[1].trim(),after=m[3].trim();if(Boolean(before)===Boolean(after)||!validUnit(before||after))return null;const n=decimal(m[2]);if(!n)return null;const u=before||after;
 // A note containing a second amount in the same currency may be a second balance.
 if(note&&makeMatcher([{rawUnit:u,unit:normalizedUnit(u)}])(note[2]).length)return null;
 return {n:n.n,precision:n.precision,unit:normalizedUnit(u),rawUnit:u,prefix:!!before,format:x=>m[1]+formatDecimal(x,n.precision,m[2].includes(','))+m[3]};}
function makeMatcher(accounts){const units=new Map();for(const a of accounts){if(!a)continue;for(const u of unitAliases(a.rawUnit)){const k=unitKey(u);if(!units.has(k))units.set(k,a.unit);else if(units.get(k)!==a.unit)units.set(k,null);}}
 const alt=[...units.keys()].filter(k=>units.get(k)!==null).sort((a,b)=>b.length-a.length).map(escapeRx).join('|');if(!alt)return ()=>[];
 const rx=new RegExp(`(?<![\\d.,+\\-零〇一二兩两三四五六七八九十百千萬万億亿])(${amount})[ \\t]*(${alt})(?![\\p{Script=Latin}\\d])|(?<![\\p{Script=Latin}\\d])(${alt})[ \\t]*(${amount})(?![\\d.]|,(?=\\d))`,'giu');
 return input=>{const s=norm(input);return [...s.matchAll(rx)].map(m=>{const d=decimal(m[1]||m[4]);const suffix=m[2],tail=s.slice(m.index+m[0].length);if(suffix&&/^[\p{Script=Han}]/u.test(tail)&&! /^(?:給|给|交|付|買|买|購|购|用|作為|作为|的|銀子|银子|現金|现金|入帳|入账|到|去|後|后|並|并|就|了|整|而|來|来)/u.test(tail))return null;return d&&{n:d.n,unit:units.get(unitKey(m[2]||m[3])),index:m.index,end:m.index+m[0].length};}).filter(x=>x&&x.unit&&x.n>0n);};}
// Compatibility for external callers with no account context; the guard always uses dynamic accounts.
const defaultMatcher=makeMatcher(aliasGroups.map(g=>({rawUnit:g[0],unit:g[0]})));
// Clause-level, not a global veto: a recall in one sentence must not hide a new payment in the next.
const uncertain=/(?:本來|本来|差點|差点|尚未|並未|并未|未能|不曾|似乎|夢見|梦见|假裝|假装|提議|提议|計畫|计划|如果|假設|假设|假如|要是|曾經|曾经|之前|上次|昨天|前天|以前|回憶|回忆|記得|记得|提到|說起|说起|先前|買過|买过|未[曾付買买領领收]|還沒|还没|沒[有付買买領领收]|没[有付買买領领收]|不要|不[買买付收領领]|拒絕|拒绝|退回|取消|打算|準備|准备|想要|預計|预计|(?:將|将|要|會|会)(?:要|去|再)?(?:支付|付款|付錢|付钱|買|买|給|给|賞賜|赏赐|領取|领取|收下)|願意|愿意|答應|答应|承諾|承诺|詢問|询问|問價|问价|多少|幾兩|几两|是否|能否|可以嗎|可以吗|[？?]|報價|报价|開價|开价|價值|价值|標價|标价)/u;
const spend=/(?:付了|付給|付给|支付(?:了)?|付款|付出|付清|交付|交給|交给|花了|花費(?:了)?|花费(?:了)?|花掉|掏出|拿出|取出|買下|买下|購買|购买)/u;
const receive=/(?:收到|收下|收了|收進|收进|領取|领取|領了|领了|獲得|获得|賺了|赚了|收入|入帳|入账|賣出|卖出|出售)/u;
const award=/(?:賞賜(?:了)?|赏赐(?:了)?|賞給|赏给|賜給|赐给|贈予|赠予|贈送|赠送|給了|给了|交給|交给|發給|发给)/u;
function clauses(s){return String(s||'').slice(0,16000).split(/[。！!；;\n]+/u).map(x=>x.trim()).filter(Boolean);}
function oneAmount(s,match=defaultMatcher){const matches=match(s);return matches.length===1?matches[0]:null;}
function englishPlayerEvent(c,match){const t=c.trim().replace(/^[（(\s]+|[）)\s]+$/gu,'');if(!/^I\s+(?:paid|spent|received|earned|gave|transferred)\b/iu.test(t)||/\b(?:yesterday|previously|last week|not|if|almost|about|approximately|would|will|plan|might|could|instead|refused)\b|[?"“”]/iu.test(t))return null;const m=oneAmount(t,match);if(!m)return null;return {...m,sign:/^I\s+(?:received|earned)\b/iu.test(t)?1:-1};}
function playerEvent(c,match=defaultMatcher){const en=englishPlayerEvent(c,match);if(en)return en;if(uncertain.test(c)||/(?:我|玩家|本人)(?:看著|看着|看見|看见|看到|聽說|听说|聽見|听见|見到|见到|讓|让|請|请|叫|命令|要求|詢問|询问|問|问|提醒|告訴|告诉|轉述|转述|說|说)/u.test(c)||/[「」『』“”"]/u.test(c)||!/(?:^|[（(，,、\s])(?:今天|今日|現在|现在|此刻)?\s*(?:我|玩家|本人)(?![的方們们家])/u.test(c))return null;const m=oneAmount(c,match);if(!m||/(?:約|约|大概|至少|最多|將近|将近|不到|超過|超过)/u.test(c))return null;
 // Do not turn withdrawing/holding money or a quoted offer into spending.
 const out=spend.test(c),inc=receive.test(c);if(out&&inc)return null;
 const completedOut=/(?:付了|付給|付给|付清|付款|支付|花了|花掉|花費了|花费了|買下|买下|購買了|购买了|(?:掏出|拿出|取出|交付|交給|交给)[^。]{0,35}(?:付|給掌櫃|给掌柜|給店家|给店家))/u.test(c);
 if(out&&completedOut)return {...m,sign:-1};if(inc)return {...m,sign:1};return null;}
function awardEvent(c,match=defaultMatcher){if(uncertain.test(c)||!award.test(c)||!/(?:你|妳|玩家)(?!們|们)/u.test(c))return null;const m=oneAmount(c,match);if(!m||/(?:約|约|大概|至少|最多|將近|将近|不到|超過|超过)/u.test(c))return null;
 // In a regular reply, “我賞賜你” is the character speaking; in world narration,
 // the NPC is the giver. Require the recipient after the transfer verb, not a payment by the player.
 if(/(?:你|妳|玩家)[^，,。]{0,16}(?:賞賜|赏赐|給了|给了|交給|交给|支付|付了)/u.test(c))return null;
 if(!/(?:賞賜|赏赐|賞給|赏给|賜給|赐给|贈予|赠予|贈送|赠送|給了|给了|交給|交给|發給|发给)[^，,。]{0,30}(?:你|妳|玩家)/u.test(c))return null;
 // Promises, direct quoted plans and dialogue are not settled transfers.
 if(/[「」『』“”"]/u.test(c))return null;
 return {...m,sign:1};}
// A complete roleplay allocation, e.g. （給青禾10兩，給小順子10兩）.
// Require every comma-separated part to be an explicit outgoing transfer;
// do not interpret quoted requests, promises, amounts in a list of prices,
// third-party transfers or a partial match as a completed payment.
function allocationEvents(c,match=defaultMatcher){
 if(uncertain.test(c)||/[「」『』“”"？?]/u.test(c))return [];
 const body=norm(c).replace(/^[（(\s]+|[）)\s]+$/gu,'');
 const parts=body.replace(/(\d),(?=\d{3}(?:\D|$))/gu,'$1\u0001').split(/[，,、]/u).map(x=>x.replace(/\u0001/gu,',').trim());
 if(!parts.length||parts.length>12)return [];
 const events=[];
 for(const part of parts){const m=oneAmount(part,match);if(!m||part.slice(m.end).trim())return [];
   const recipient=part.slice(0,m.index).match(/^(?:(?:我|玩家|本人)\s*)?(?:賞給|赏给|賜給|赐给|送給|送给|給了|给了|給|给)\s*([\p{L}\p{M}\p{N}_.\-・· ]{1,40}?)\s*$/u)?.[1];
   if(!recipient||/^(?:我|自己|本人|玩家|你|妳|我們|我们|大家|所有人|每人|他們|他们|她們|她们)$/u.test(recipient)||/(?:各|每|合計|合计|總共|总共|一共|再給|再给|或|還是|还是|應該|应该|不要|不能|不必|讓|让|請|请|拿|取|付|說|说|問|问|要|會|会|將|将|從|从|替|幫|帮)/u.test(recipient))return [];
   events.push({...m,sign:-1,allocation:true});}
 return events;
}
function transactionEvidence(playerMessage,action,scene='',match=defaultMatcher){
 if(!['send','continue'].includes(action))return [];
 const denied=/(?:沒有收下|没有收下|沒收下|没收下|拒絕收|拒绝收|拒收|退還|退还|退回|未付款|並未支付|并未支付|付款失敗|付款失败|交易取消|交易失敗|交易失败)/u.test(String(scene||''));
 const player=action==='send'&&!denied?clauses(playerMessage).flatMap(c=>{const allocations=allocationEvents(c,match);if(allocations.length)return allocations;const event=playerEvent(c,match)||(!/[「」『』“”"]/u.test(c)&&/(?:賞賜了|赏赐了|賞給|赏给|賜給|赐给|給了|给了|交給|交给|發給|发给)我/u.test(c)?awardEvent(c.replace(/我/u,'玩家'),match):null);return event?[event]:[];}):[];
 const npc=denied?[]:clauses(scene).map(c=>awardEvent(c,match)).filter(Boolean);
 // Do not add the writer's paraphrase to the same player event. If the player
 // described a receipt, treat the equivalent NPC transfer as the same event.
 const events=[...player,...npc.filter(n=>!player.some(p=>p.sign===n.sign&&p.unit===n.unit&&p.n===n.n))];
 return events;}
function hasExplicitCurrentTransaction(message,action){return transactionEvidence(message,action).length>0;}
const explicitPlayer=k=>/(?:玩家|我的|你的|妳的|本人|player|yourwallet|yourbalance)/iu.test(k);
const otherOwner=k=>/(?:角色|NPC|皇上|皇帝|掌櫃|掌柜|商人|店家|國庫|国库|公庫|公库|家族|宗門|宗门|公司|共同|共享|npc|character|shared|company|guild)/iu.test(k);
const sharedOwner=k=>/(?:國庫|国库|公庫|公库|家族|宗門|宗门|公司|共同|共享|shared|company|guild)/iu.test(k);
function characterEvents(scene,action,roleName,match=defaultMatcher){if(!['send','continue'].includes(action))return [];const name=String(roleName||'').trim();return clauses(scene).map(c=>{if(/[「」『』“”"]/u.test(c)||uncertain.test(c))return null;const stripped=c.replace(/^[（(\s]+/u,'');if(/^(?:我(?![的們们])|I\s)/u.test(stripped))return playerEvent(stripped,match);if(name&&stripped.startsWith(name)&&!stripped.startsWith(name+'的'))return playerEvent('我'+stripped.slice(name.length),match);return null;}).filter(Boolean);}
function parseRows(s,template){const lines=String(s||'').split(/\r?\n/u),map=new Map();for(let i=0;i<lines.length;i++){const m=lines[i].match(row);if(!m||!isFinancial(m[2],template))continue;const k=keyOf(m[2]);map.set(k,map.has(k)?null:{i,prefix:m[1],label:k,value:m[3],scalar:scalar(m[3])});}return {lines,map};}
function protectWorldFinancialStatus({current,previous,playerMessage,action,scene='',scope='world',template='',publicLabels,roleName='',settleOnly=false}){
 const next=String(current||''),prior=String(previous||'');const result={status:next,restoredRows:0,settledRows:0};if(!next||!prior)return result;
 const before=parseRows(prior,template).map,out=parseRows(next,template);
 const allowed=Array.isArray(publicLabels)?new Set(publicLabels.map(keyOf)):null;
 // No deterministic arithmetic for complex/custom balance rules (interest,
 // automatic salary, percentage, etc.). Existing model/rule audit owns them.
 const complex=/(?:利息|利率|每(?:輪|轮|日|天|回合|小時|小时|月|年)[^。；;]{0,20}(?:增加|減少|减少|扣除|獲得|获得|收入|支出|發放|发放|薪資|薪资|利息)|自動(?:增|減|减|扣|發|发|結算|结算)|抽成|百分比|手續費|手续费|匯率|汇率|透支|分成|折扣|稅率|税率|上限|下限|不可超過|不可超过|不得扣|不得增加|不扣(?:款|除)|免費|免费|interest|tax rate|exchange rate|overdraft|transaction fee|commission|automatic deduction)/iu;
 const templateText=String(template||'');
 // Only suppress arithmetic when the explicit balance definition or a rule
 // about currency is complex, not when unrelated status rows mention time.
 const complexFinance=templateText.split(/\r?\n/u).some(l=>complex.test(l)&&(financialLabel.test(l)||[...before.entries()].some(([k,v])=>v?.scalar&&(keyOf(l).includes(k)||l.includes(v.scalar.rawUnit)))));
 // A named third-party balance is not the player's wallet, even for a name
 // not previously encountered. Unqualified balance labels keep existing defaults.
 function namedAccount(k,old){const generic=/(?:餘額|余额|錢包|钱包|私庫|私库|銀庫|银库|存款|現金|现金|資金|资金|帳戶|账户|wallet|balance|cash|funds|savings|account|treasury)$/iu;
   let qualifier=k.replace(generic,'');if(qualifier===k||!qualifier)return false;
   qualifier=qualifier.replace(/^(?:當前|当前|目前|現有|现有|可用|剩餘|剩余|current|available|remaining)/iu,'');
   if(!qualifier||/^(?:金錢|金钱|貨幣|货币|銀行|银行|個人|个人|personal|bank|money|currency)$/iu.test(qualifier))return false;
   return !unitAliases(old.scalar.rawUnit).some(u=>keyOf(u).toLowerCase()===qualifier.toLowerCase());
 }
 const candidates=[];
 for(const [k,r] of out.map){const old=before.get(k);if(!r||!old||!old.scalar||!r.scalar||old.scalar.unit!==r.scalar.unit||allowed&&!allowed.has(k)||sharedOwner(k))continue;
   const playerOwned=explicitPlayer(k)||templateText.split(/\r?\n/u).some(l=>explicitPlayer(l)&&l.includes(k));
   if(scope==='world'&&(otherOwner(k)||namedAccount(k,old))&&!playerOwned)continue;
   if(scope==='regular'&&namedAccount(k,old)&&!playerOwned&&!/^(?:角色|NPC|character)/iu.test(k)&&!(roleName&&k.includes(keyOf(roleName))))continue;
   // Regular character templates default to the role; explicit player fields override.
   if(scope==='regular'&&otherOwner(k)&&!playerOwned&&!/(?:角色|NPC)/iu.test(k)&&!(roleName&&k.includes(roleName)))continue;
   candidates.push({k,r,old,owner:scope==='regular'&&!playerOwned?'character':'player'});}
 // Distinct same-unit accounts are ambiguous, even when only one is a player
 // account. Never guess which account a transfer belongs to.
 const match=makeMatcher([...before.values()].map(v=>v?.scalar));
 const events=transactionEvidence(playerMessage,action,scene,match);
 const roleEvents=scope==='regular'?characterEvents(scene,action,roleName,match):[];
 for(const {k,r,old,owner} of candidates){let expected=old.scalar.n;const matches=(owner==='character'?roleEvents:events).filter(e=>e.unit===old.scalar.unit);const accounts=[...before.values()].filter(v=>v?.scalar?.unit===old.scalar.unit);
   if(action!=='regenerate'&&complexFinance)continue;
   const exactEvents=matches.length===1||(matches.length>1&&(matches.every(e=>e.allocation===true&&e.sign===-1)||new Set(matches.map(e=>`${e.sign}:${e.n}`)).size===matches.length));
   if(settleOnly&&action!=='regenerate'&&!(exactEvents&&accounts.length===1))continue;
   // Unknown/ambiguous role events stay with the writer in regular rooms.
   if(scope==='regular'&&owner==='character'&&action!=='regenerate'&&matches.length===0)continue;
   if(action!=='regenerate'&&exactEvents&&accounts.length===1){const value=matches.reduce((balance,event)=>balance+BigInt(event.sign)*event.n,expected);if(value>=0n){expected=value;result.settledRows++;}}
   else if(action!=='regenerate'&&(matches.length>1||accounts.length>1))continue;
   if(r.scalar.n!==expected){out.lines[r.i]=r.prefix+old.scalar.format(expected);result.restoredRows++;}
 }
 result.status=out.lines.join('\n');return result;
}
const transactionDirective='【虛構財務狀態】以上一輪最新已保存（含玩家編輯）的餘額為起點。只結算本輪已完成、可辨識帳戶與金額的收支；自然動作、括號敘事、NPC 已交付的賞賜均可成立。購買已付款應扣款，收入應增加；詢價、意願、承諾、過往回憶、取出但尚未花費均不是交易。不可重複扣款或因重新生成再次結算；同一交易的玩家敘述與 AI 重述只計一次；同輪明確賞給不同對象的各筆金額應分別計入；幣別、符號與精度以創作者定義的帳戶為準（含未見過的自訂貨幣）；不可擅自換匯或把非貨幣資源當錢，不可只算其中一筆。依創作者明確的其他財務規則與帳戶歸屬處理，不得將虛構餘額當成真正花花。';
module.exports={isFinancial,protectWorldFinancialStatus,hasExplicitCurrentTransaction,transactionEvidence:(...args)=>transactionEvidence(...args).map(e=>({...e,n:Number(e.n)/Number(SCALE)})),transactionDirective};
