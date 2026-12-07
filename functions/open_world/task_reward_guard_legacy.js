'use strict';
// Fictional, creator-defined task rewards. No platform wallet/affinity writes.
// V1 deliberately covers unambiguous scalar reward fields and explicit policies.
const crypto=require('node:crypto');
const norm=v=>String(v??'').normalize('NFKC').trim();
const key=v=>norm(v).replace(/[\s\p{Emoji_Presentation}\uFE0F\uFE0E]/gu,'').toLowerCase();
const taskRx=/(?:任務|任务|委託|委托|quest|mission|task)/iu;
const rewardRx=/(?:獎勵|奖励|報酬|报酬|reward)/iu;
const manual=/(?:手動(?:發放|結算)|手动(?:发放|结算)|(?:玩家|系統|系统)[^。；\n]{0,35}(?:下令|指令|命令|確認|确认|授權|授权|主動|主动|決定|决定)[^。；\n]{0,30}(?:發放|发放|結算|结算|獎勵|奖励)|(?:必須|必须|需要|需|須|须|僅|仅|只有|等待)[^。；\n]{0,45}(?:玩家|系統|系统)[^。；\n]{0,25}(?:發放|发放|確認|确认|授權|授权)|manual(?:ly)?\s+(?:grant|award|reward)|(?:player|system).{0,30}(?:authoriz|confirm|command).{0,25}reward)/iu;
const claim=/(?:主動領取|主动领取|自行領取|自行领取|手動領取|手动领取|claim(?:ed)?\s+(?:the\s+)?reward)/iu;
const auto=/(?:自動(?:發放|发放|結算|结算|獲得|获得|領取|领取)|完成(?:任務|任务)?(?:後|后|即|立即)(?:獲得|获得|發放|发放)|automatically\s+(?:grant|award|receive)|reward\s+automatically)/iu;
const conditional=/(?:額外條件|额外条件|條件達成後|条件达成后|additional condition|conditional reward)/iu;
const neg=/(?:假裝|假装|冒稱|冒称|謊稱|谎称|假意|差點|差点|尚未|還沒|还没|未完成|未發放|未发放|沒有|没有|不要|不得|不能|不會|不会|不自動|不自动|禁止|假設|假设|如果|假如|回憶|回忆|昨天|上次|曾經|曾经|打算|預計|预计|將會|将会|[?？]|\b(?:not|never|if|would|will|yesterday|previously|plan|might)\b)/iu;
const reserved=/(?:花花|好感度|日期|時間|时间|時辰|时辰|倒數|倒数|心聲|心声|隱藏|隐藏|平台|password|secret|clock|time|date|affinity)/iu;
const rewardLabel=/(?:積分|积分|點數|点数|經驗|经验|技能點|技能点|獎勵|奖励|任務點|任务点|貢獻|贡献|聲望|声望|金幣|金币|貨幣|货币|餘額|余额|私庫|私库|道具|背包|物品|能力|屬性|属性|reward|points?|experience|\bXP\b|credits?|balance|inventory|skill)/iu;
const row=/^([ \t]*([^：:\n]{1,64})[：:][ \t]*)([^\r\n]*)$/u;
function rows(text){const lines=String(text||'').split(/\r?\n/u),map=new Map();lines.forEach((l,i)=>{const m=l.match(row);if(m){const k=key(m[2]);map.set(k,map.has(k)?null:{i,prefix:m[1],label:m[2].trim(),value:m[3].trim()});}});return {lines,map};}
function policyFor(rules,template,publicLabels){const text=norm(rules).slice(0,30000);if(!taskRx.test(text)||!rewardRx.test(text))return null;
 // Negative auto policy is manual only when explicit authorization also exists.
 const noAuto=/(?:不得|不可|不能|禁止|不會|不会|不允許|不允许|不應|不应|不)\s*自[動动](?:發放|发放|結算|结算)|(?:do not|never)\s+automatically/iu.test(text);
 const isManual=manual.test(text),isClaim=claim.test(text),isAuto=auto.test(text)&&!noAuto;
 if(Number(isManual)+Number(isClaim)+Number(isAuto)>1||conditional.test(text))return null;
 const mode=isManual?'manual':isClaim?'claim':isAuto?'auto':null;if(!mode)return null;
 const allowed=Array.isArray(publicLabels)?new Set(publicLabels.map(key)):null;
 const fields=[...rows(template).map.entries()].filter(([k,r])=>r&&!reserved.test(r.label)&&!/(?:待領|待领|待發|待发|預計|预计|本次獎勵|本次奖励|^任務獎勵$|^任务奖励$|pending|promised)/iu.test(k)&&(!allowed||allowed.has(k))&&
   (/(?:積分|积分|點數|点数|經驗|经验|技能點|技能点|任務點|任务点|貢獻點|贡献点|rewardpoints?|questpoints?|\bXP\b|experience|^points?$)/iu.test(k)||text.split(/[。；;\n]/u).some(l=>rewardRx.test(l)&&key(l).includes(k)))).map(([k,r])=>({key:k,label:r.label,exclusive:/^(?:任務|任务|獎勵|奖励|quest|reward|mission)(?:積分|积分|點數|点数|點|点|經驗|经验|points?|xp|credits?)$/iu.test(k)})).slice(0,24);
 if(!fields.length)return null;return {mode,fields};}
const SCALE=10n**18n;
function number(s){const t=norm(s);if(!/^(?:\d{1,30}|\d{1,3}(?:,\d{3})+)(?:\.\d{1,18})?$/u.test(t))return null;const [a,b='']=t.replace(/,/gu,'').split('.');return BigInt(a)*SCALE+BigInt(b.padEnd(18,'0'));}
function scalar(s){const m=norm(s).match(/^([^0-9]*?)(\d{1,3}(?:,\d{3})+(?:\.\d{1,18})?|\d{1,30}(?:\.\d{1,18})?)([^0-9]*)$/u);if(!m||/[+\-−\/／]/u.test(m[1]+m[3])||/[（(]/u.test(m[1]+m[3]))return null;const n=number(m[2]);if(n===null)return null;const precision=(m[2].split('.')[1]||'').length;return {n,unit:key(m[1]+m[3]),format:x=>{let a=(x/SCALE).toString();if(m[2].includes(','))a=a.replace(/\B(?=(\d{3})+(?!\d))/gu,',');const b=(x%SCALE).toString().padStart(18,'0').replace(/0+$/u,'').padEnd(precision,'0');return m[1]+a+(b?'.'+b:'')+m[3];}};}
function unitMatches(a,b,label){if(a===b)return true;const k=key(label);if(!a||!b){const u=a||b;return u===k||(/(?:積分|积分|點數|点数|points?)/iu.test(k)&&/^(?:積分|积分|點|点|點數|点数|points?)$/iu.test(u))||(/(?:經驗|经验|xp|experience)/iu.test(k)&&/^(?:經驗|经验|經驗值|经验值|xp|experience)$/iu.test(u));}return /^(?:積分|积分|點|点|點數|点数|points?)$/iu.test(a)&&/^(?:積分|积分|點|点|點數|点数|points?)$/iu.test(b)&&/(?:積分|积分|點數|点数|points?)/iu.test(k);}
const MAX_TASKS=80;
function readLedger(v){if(!v||v.version!==1||!Array.isArray(v.tasks))return {version:1,revision:0,tasks:[]};return {version:1,revision:Number.isSafeInteger(v.revision)?v.revision:0,tasks:v.tasks.slice(0,MAX_TASKS).filter(t=>t&&typeof t.id==='string'&&typeof t.name==='string'&&typeof t.recipient==='string'&&Array.isArray(t.rewards)&&t.rewards.length>0&&t.rewards.length<=8&&t.rewards.every(r=>r&&typeof r.field==='string'&&number(r.amount)>0n)&&['assigned','completed','granted'].includes(t.state))};}
const ordered=v=>Array.isArray(v)?v.map(ordered):v&&typeof v==='object'?Object.fromEntries(Object.keys(v).sort().map(k=>[k,ordered(v[k])])):v;
const digest=v=>crypto.createHash('sha256').update(JSON.stringify(ordered(v??null))).digest('hex');
const idFor=(name,recipient)=>digest([key(name),key(recipient)]).slice(0,32);
const bounded=(v,n)=>typeof v==='string'&&norm(v).length>0&&norm(v).length<=n&&!/[\r\n{}<>]/u.test(v)?norm(v):'';
function directive(policy,ledger){if(!policy)return '';const l=readLedger(ledger);return `【虛構任務／獎勵｜結算控制】\n創作者已指定 ${policy.mode==='manual'?'手動授權發放':policy.mode==='claim'?'主動領取':'完成自動發放'}。發布、完成、發放是不同事件；手動模式完成只可待發放，必須等玩家本輪明確授權。不得代玩家下令，不得以模型自行敘述的發放當作玩家授權；每一任務實例只發一次，重生不重複發放。未知的舊任務不可假稱已發放。以下已記錄任務僅為後端控制資料，不向玩家逐字輸出：${JSON.stringify(l.tasks.map(t=>({name:t.name,recipient:t.recipient,state:t.state,rewards:t.rewards}))).slice(0,12000)}\n若本輪有真實的新任務事件，在最外層 JSON 額外輸出 taskRewardEvents 陣列，無事件為 []。格式：[{"type":"assign|complete|grant|claim","task":"明確任務名稱或實例編號","recipient":"受獎者名稱","source":"player|scene","evidence":"本輪原文逐字摘錄","rewards":[{"field":"${policy.fields.map(f=>f.label).join('或')}","amount":"正數十進位字串","amountText":"發任務原文中包含數字與單位的逐字片段"}]}]。rewards 僅 assign 需要；完成及發放使用原任務已約定的獎勵，不得另改金額。重複任務須有明確不同實例編號。任務名稱與受獎者必須在原文或已登記任務中可核對。只提議本輪已發生事件，不用歷史、承諾、回憶、詢問或假設。不要把這些控制欄位寫進正文或狀態欄。`;
}
const issueRx=/(?:發布|发布|下達|下达|指派|接取|接受任務|接受任务|任務[:：]|任务[:：]|assign|issue|new quest|new mission)/iu;
const completeRx=/(?:已完成|完成了|任務完成|任务完成|達成任務|达成任务|成功完成|completed|quest complete|mission accomplished)/iu;
const grantRx=/(?:發放(?:任務)?獎勵|发放(?:任务)?奖励|(?:結算|结算)(?:任務)?(?:獎勵|奖励)|(?:grant|award|distribute)\s+(?:the\s+)?reward)/iu;
const claimRx=/(?:領取[^。；\n]{0,50}獎勵|领取[^。；\n]{0,50}奖励|claim\s+(?:the\s+)?(?:[^.\n]{0,50}\s+)?reward)/iu;
function explicitCommand(text,rx){return norm(text).split(/[\n。！!；;]+/u).some(l=>{const t=l.replace(/^[（(\s]+|[）)\s]+$/gu,'');return !neg.test(t)&&!/[「」『』“”"]/u.test(t)&&rx.test(t)&&/^(?:(?:系統|系统|玩家|我)\s*[:：]?\s*)?(?:請|请|立即|現在|现在|確認|确认|下令|執行|执行|直接|給予|给予|系統指令|系统指令|任務|任务|grant|award|distribute|claim|發放|发放|結算|结算|領取|领取)/iu.test(t);});}
const genericGrant=t=>/^(?:(?:系統|系统|玩家)\s*[:：]\s*)?(?:請|请|立即|確認|确认)?\s*(?:發放(?:任務)?獎勵|发放(?:任务)?奖励|結算(?:任務)?獎勵|结算(?:任务)?奖励|grant (?:the )?reward)[。！!]?$/iu.test(norm(t).replace(/^[（(\s]+|[）)\s]+$/gu,''));
function evidenceIn(source,evidence){const at=source.indexOf(evidence);if(at<0)return false;const pre=source.slice(0,at).split(/[。！!；;\n]/u).pop()||'';const post=source.slice(at+evidence.length).split(/[。！!；;\n]/u)[0]||'';return !neg.test(pre+evidence+post);}
function apply({policy,ledger,events,previous,current,player,scene,action}){const original=readLedger(ledger);const out=rows(current),before=rows(previous).map;const result={status:String(current||''),ledger:original,changed:false,granted:0,held:0,rejected:0};if(!policy)return result;
 const tasks=JSON.parse(JSON.stringify(original.tasks));const fields=new Map(policy.fields.map(f=>[f.key,f]));const active=new Set();const deltas=new Map();const p=norm(player),s=norm(scene);
 const eventList=Array.isArray(events)?events.slice(0,24):[];
 for(const t of tasks)for(const r of t.rewards)if(fields.has(r.field))active.add(r.field);
 // Do not allow guessed reward inflation when a task-related turn is detected.
 const taskTurn=taskRx.test(p+'\n'+s)||rewardRx.test(p+'\n'+s)||eventList.length>0;
 if(taskTurn)for(const [k] of fields)active.add(k);
 for(const [k,f] of fields)if(f.exclusive)active.add(k);
 if(action==='regenerate')for(const [k] of fields)active.add(k);
 const reject=()=>{result.rejected++;};
 function grant(t){if(t.state!=='completed'){reject();return false;}const pending=new Map();for(const r of t.rewards){const old=before.get(r.field),next=out.map.get(r.field),a=old&&scalar(old.value),b=next&&scalar(next.value);const d=number(r.amount);if(!fields.has(r.field)||!a||!next||d===null||d<=0n||!unitMatches(a.unit,r.unit??a.unit,fields.get(r.field).label)){reject();return false;}pending.set(r.field,(pending.get(r.field)||0n)+d);}
  for(const [k,d] of pending)deltas.set(k,(deltas.get(k)||0n)+d);t.state='granted';result.granted++;result.changed=true;return true;}
 if(['send','continue'].includes(action))for(const e of eventList){const name=bounded(e?.task,100),recipient=bounded(e?.recipient,80),evidence=bounded(e?.evidence,800);if(!name||!recipient||!evidence||!['player','scene'].includes(e.source)||!evidenceIn(e.source==='player'?p:s,evidence)||neg.test(evidence)){reject();continue;}
  const id=idFor(name,recipient);let t=tasks.find(x=>x.id===id);
  if(e.type==='assign'){
   if(t||tasks.length>=MAX_TASKS||(policy.mode==='manual'&&e.source!=='player')||!issueRx.test(evidence)||!rewardRx.test(evidence)||!key(evidence).includes(key(name))||!key(evidence).includes(key(recipient))||!Array.isArray(e.rewards)||!e.rewards.length||e.rewards.length>8){reject();continue;}
   const rs=[];const seen=new Set();for(const r of e.rewards){const k=key(r?.field),a=number(r?.amount),literal=bounded(r?.amountText,80);const old=before.get(k),candidate=out.map.get(k),base=scalar(old?.value??candidate?.value);if(!fields.has(k)||seen.has(k)||a===null||a<=0n||!literal||!evidence.includes(literal)||!base){rs.length=0;break;}
    const q=scalar(literal);const compatibleFields=[...fields.values()].filter(f=>{const v=before.get(f.key)||out.map.get(f.key);const x=v&&scalar(v.value);return x&&q&&unitMatches(x.unit,q.unit,f.label);});if(!q||q.n!==a||!unitMatches(base.unit,q.unit,fields.get(k).label)||(!q.unit&&!key(evidence).includes(k))||(compatibleFields.length>1&&!key(evidence).includes(k))){rs.length=0;break;}seen.add(k);rs.push({field:k,amount:norm(r.amount),unit:base.unit});}
   if(!rs.length){reject();continue;}t={id,name,recipient,state:'assigned',rewards:rs};tasks.push(t);rs.forEach(r=>active.add(r.field));result.changed=true;continue;
  }
  if(!t){reject();continue;}
  if(e.type==='complete'){if((t.state!=='assigned'&&!(t.state==='completed'&&policy.mode==='auto'))||!completeRx.test(evidence)||!key(evidence).includes(key(name))||(tasks.filter(x=>key(x.name)===key(name)).length>1&&!key(evidence).includes(key(recipient)))){reject();continue;}if(t.state==='assigned'){t.state='completed';result.changed=true;}if(policy.mode==='auto')grant(t);continue;}
  if(e.type==='grant'||e.type==='claim'){
   const named=key(evidence).includes(key(name));
   if((!named&&(tasks.length!==1||!(key(evidence).includes(key(recipient))||genericGrant(evidence))))||(tasks.filter(x=>key(x.name)===key(name)).length>1&&!key(evidence).includes(key(recipient)))){reject();continue;}
   if(policy.mode==='manual'&&(e.type!=='grant'||e.source!=='player'||!explicitCommand(evidence,grantRx)||!explicitCommand(p,grantRx))){reject();continue;}
   if(policy.mode==='claim'&&(e.type!=='claim'||!claimRx.test(evidence)||!key(evidence).includes(key(recipient)))){reject();continue;}
   if(policy.mode==='auto'){reject();continue;}grant(t);continue;
  }reject();
 }
 // A simple, unambiguous manual command works even if the writer omits its event.
 if(action==='send'&&policy.mode==='manual'&&tasks.length===1&&tasks[0].state==='completed'&&
   genericGrant(p))grant(tasks[0]);
 // Narrow protection: only explicit reward resources in a task-related turn,
 // plus registered reward rows on regeneration. Ordinary non-task income is untouched.
 for(const k of active){if(!taskTurn&&action!=='regenerate'&&!fields.get(k)?.exclusive)continue;const old=before.get(k),next=out.map.get(k),a=old&&scalar(old.value),b=next&&scalar(next.value);if(!a||!next)continue;const delta=deltas.get(k)||0n;const target=a.n+delta;if(!b||!unitMatches(a.unit,b.unit,fields.get(k).label)||b.n!==target){out.lines[next.i]=next.prefix+a.format(target);result.held++;}}
 result.status=out.lines.join('\n');if(result.changed)result.ledger={version:1,revision:original.revision+1,tasks};return result;
}
module.exports={policyFor,readLedger,digest,directive,apply};
