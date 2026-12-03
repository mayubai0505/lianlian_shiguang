'use strict';
// V2: creator-defined, declarative fictional reward resources. Never writes real
// wallet, affinity, clock, permissions, hidden fields or platform inventory.
const legacy=require('./task_reward_guard_legacy');
const {digest}=legacy;
const norm=v=>String(v??'').normalize('NFKC').trim();
const key=v=>norm(v).replace(/[\s\p{Emoji_Presentation}\uFE0F\uFE0E]/gu,'').toLowerCase();
const bounded=(v,n=120)=>typeof v==='string'&&norm(v).length>0&&norm(v).length<=n&&!/[\r\n{}<>]/u.test(v)?norm(v):'';
const phrase=v=>typeof v==='string'&&bounded(v.replaceAll('{instance}','INSTANCE'),180)?norm(v):'';
const reserved=/(?:花花|好感度|日期|時間|时间|時辰|时辰|倒數|倒数|心聲|心声|隱藏|隐藏|平台|password|secret|clock|time|date|affinity|platform|flowerpoints)/iu;
const neg=/(?:尚未|還沒|还没|未完成|未發放|沒有|没有|不要|不得|不能|假裝|假装|假設|假设|如果|假如|回憶|回忆|昨天|上次|打算|預計|预计|將會|将会|[?？]|\b(?:not|never|if|would|will|yesterday|previously|plan|might)\b)/iu;
const row=/^([ \t]*([^：:\n]{1,64})[：:][ \t]*)([^\r\n]*)$/u;
function rows(text){const lines=String(text??'').split(/\r?\n/u),map=new Map();lines.forEach((l,i)=>{const m=l.match(row);if(m){const k=key(m[2]);map.set(k,map.has(k)?null:{i,prefix:m[1],label:m[2].trim(),value:m[3].trim()});}});return {lines,map};}
const SCALE=10n**18n;
function decimal(s){const t=norm(s);if(!/^(?:\d{1,30}|\d{1,3}(?:,\d{3}){1,9})(?:\.\d{1,18})?$/u.test(t))return null;const [a,b='']=t.replace(/,/gu,'').split('.');return BigInt(a)*SCALE+BigInt(b.padEnd(18,'0'));}
function scalar(value){const m=norm(value).match(/^([^0-9]*?)(\d{1,3}(?:,\d{3})+(?:\.\d{1,18})?|\d{1,30}(?:\.\d{1,18})?)([^0-9]*)$/u);if(!m||/[+\-−/／()（）]/u.test(m[1]+m[3]))return null;const n=decimal(m[2]);if(n===null)return null;return {n,unit:key(m[1]+m[3]),format:x=>{let a=(x/SCALE).toString();if(m[2].includes(','))a=a.replace(/\B(?=(\d{3})+(?!\d))/gu,',');const b=(x%SCALE).toString().padStart(18,'0').replace(/0+$/u,'').padEnd((m[2].split('.')[1]||'').length,'0');return m[1]+a+(b?'.'+b:'')+m[3];}};}
const listEmpty=new Set(['','無','无','沒有','没有','none','empty','[]','—','-']);
function list(value){const s=norm(value);if(listEmpty.has(s.toLowerCase()))return [];const a=s.split(/[、,，;；]/u).map(v=>bounded(v,100));if(!a.length||a.length>100||a.some(v=>!v)||new Set(a.map(key)).size!==a.length)return null;return a;}
function inventory(value){const a=list(value);if(!a)return null;const m=new Map();for(const item of a){const v=item.match(/^(.{1,80}?)\s*[×x]\s*(\d{1,12})$/u);if(!v||!bounded(v[1],80)||BigInt(v[2])<=0n||m.has(key(v[1])))return null;m.set(key(v[1]),{name:v[1].trim(),quantity:BigInt(v[2])});}return m;}
const MAX_TASKS=200,MAX_STAGES=12,MAX_REWARDS=12;
function validRule(rule,fields){if(!rule||!bounded(rule.id,64)||!bounded(rule.name,100)||!bounded(rule.recipient,80)||!['manual','auto','claim','conditional'].includes(rule.mode)||!['once','repeat'].includes(rule.repeat??'once'))return null;
 const stages=Array.isArray(rule.stages)?rule.stages:[];if(!stages.length||stages.length>MAX_STAGES||stages.some(s=>!s||!bounded(s.id,64)||!phrase(s.evidence)||!['player','scene'].includes(s.source))||new Set(stages.map(s=>key(s.id))).size!==stages.length)return null;
 const issue=phrase(rule.issue);if(!issue||new Set(stages.map(s=>s.source+'|'+norm(s.evidence))).size!==stages.length||stages.some(s=>s.source==='player'&&norm(s.evidence)===issue))return null;
 const grant=rule.grant;if(rule.mode!=='auto'&&(!grant||!phrase(grant.evidence)||!['player','scene'].includes(grant.source)||(rule.mode==='manual'&&grant.source!=='player')))return null;
 if(!Array.isArray(rule.rewards)||!rule.rewards.length||rule.rewards.length>MAX_REWARDS)return null;
 if(rule.mode!=='auto'&&(stages.some(s=>s.source===grant.source&&norm(s.evidence)===norm(grant.evidence))||(grant.source==='player'&&norm(grant.evidence)===issue)))return null;
 if((rule.repeat??'once')==='repeat'&&(!issue.includes('{instance}')||stages.some(s=>!s.evidence.includes('{instance}'))||(rule.mode!=='auto'&&!grant.evidence.includes('{instance}'))))return null;
 const rewards=[];for(const r of rule.rewards){const f=fields.get(key(r?.field));if(!f)return null;const x={field:f.key,kind:f.kind};if(f.kind==='number'){const d=decimal(r.amount);if(d===null||d<=0n)return null;x.amount=norm(r.amount);}else {x.item=bounded(r.item,80);if(!x.item||/[、,，;；×]/u.test(x.item)||listEmpty.has(x.item.toLowerCase()))return null;if(f.kind==='inventory'){if(!/^\d{1,12}$/u.test(norm(r.quantity))||BigInt(r.quantity)<=0n)return null;x.quantity=norm(r.quantity);}}rewards.push(x);}
 return {id:norm(rule.id),name:norm(rule.name),recipient:norm(rule.recipient),mode:rule.mode,repeat:rule.repeat??'once',issue,stages:stages.map(s=>({id:norm(s.id),source:s.source,evidence:norm(s.evidence)})),grant:rule.mode==='auto'?null:{source:grant.source,evidence:norm(grant.evidence)},rewards};}
function policyFor(rules,template,publicLabels){const text=String(rules??'');const blocks=[...text.matchAll(/【任務獎勵規則 JSON】\s*([\s\S]*?)\s*【結束任務獎勵規則】/gu)];if(!blocks.length)return legacy.policyFor(rules,template,publicLabels);if(blocks.length!==1||blocks[0][1].length>16000)return null;let config;try{config=JSON.parse(blocks[0][1]);}catch{return null;}
 if(!config||config.version!==2||!Array.isArray(config.fields)||!Array.isArray(config.tasks)||!config.fields.length||config.fields.length>24||!config.tasks.length||config.tasks.length>40)return null;
 const declared=rows(template).map,allowed=Array.isArray(publicLabels)?new Set(publicLabels.map(key)):null,fields=new Map();
 for(const f of config.fields){const label=bounded(f?.label,64),k=key(label);if(!label||!declared.get(k)||fields.has(k)||reserved.test(label)||(allowed&&!allowed.has(k))||!['number','inventory','set'].includes(f.kind))return null;const initial=f.initial===undefined?null:bounded(f.initial,500);if(f.initial!==undefined&&(!initial||(f.kind==='number'?scalar(initial):f.kind==='inventory'?inventory(initial):list(initial))===null))return null;fields.set(k,{key:k,label,kind:f.kind,initial});}
 const tasks=config.tasks.map(t=>validRule(t,fields));if(tasks.some(t=>!t)||new Set(tasks.map(t=>key(t.id))).size!==tasks.length||new Set(tasks.map(t=>key(t.issue))).size!==tasks.length)return null;
 const grantCommands=tasks.filter(t=>t.grant).map(t=>t.grant.source+'|'+key(t.grant.evidence));if(new Set(grantCommands).size!==grantCommands.length)return null;
 return {version:2,mode:'configured',fields:[...fields.values()],tasks};}
function readLedger(v){if(v?.version!==2)return legacy.readLedger(v);return {version:2,revision:Number.isSafeInteger(v.revision)?v.revision:0,tasks:Array.isArray(v.tasks)?v.tasks.slice(0,MAX_TASKS).filter(t=>t&&typeof t.id==='string'&&typeof t.ruleId==='string'&&typeof t.instance==='string'&&typeof t.ruleHash==='string'&&Array.isArray(t.stages)&&t.stages.length<=MAX_STAGES&&['assigned','completed','granted'].includes(t.state)):[],legacy:legacy.readLedger(v.legacy)};}
const instanceId=(r,instance)=>digest([key(r.id),key(r.recipient),key(instance)]).slice(0,40);
function directive(policy,ledger){if(!policy)return '';if(policy.version!==2){if(ledger?.version===2)return '【任務紀錄】創作者規則已改變；不要重新發放既有任務獎勵。';return legacy.directive(policy,ledger);}
 const l=readLedger(ledger);return `【創作者任務獎勵 V2｜僅供內部結算】\n以下是創作者明確定義的任務規則，不可由劇情改寫。每個任務的指定階段完成後，才依其發放模式與條件結算。手動授權不可由 NPC 代替。不可提前宣稱發放，亦不可重複發放。後端以最新已保存欄位和規則計算，不以模型猜測的數字結算。\n規則：${JSON.stringify(policy.tasks)}\n紀錄：${JSON.stringify((l.version===2?l.tasks:[]).slice(-60).map(t=>({ruleId:t.ruleId,instance:t.instance,state:t.state,stages:t.stages})))}\n本輪有實際事件時，輸出 taskRewardEvents：[{'type':'assign|stage|grant','ruleId':'規則ID','instance':'一次性任務填 once；循環任務填玩家明確提供的唯一實例編號','stage':'stage 事件的階段ID','source':'player|scene','evidence':'本輪來源的逐字原文'}]（使用合法 JSON 雙引號）。不能引用歷史、回憶、假設或未發生事件。物品數量欄位使用 名稱×數量、名稱×數量；集合欄位使用 名稱、名稱。保留全部已發放資源；不要在正文輸出結算控制資料。`;
}
// Evidence is intentionally declarative: exact configured phrases, not model
// assertions about arbitrary conditions. Player authorizations are whole lines.
function evidenceOK(source,evidence,phrase,whole=false){const e=bounded(evidence,800),p=norm(phrase);if(!e||!p||neg.test(e)||!e.includes(p))return false;const t=norm(source);const lines=t.split(/[\n。！!；;]+/u).map(x=>x.replace(/^[（(\s]+|[）)\s]+$/gu,''));return lines.some(l=>!neg.test(l)&&!/[「」『』“”"]/u.test(l)&&l.includes(e)&&(!whole||l===p));}
function applyV2({policy,ledger,events,previous,current,player,scene,action}){const old=readLedger(ledger),l=old.version===2?old:{version:2,revision:old.revision,tasks:[],legacy:old};const tasks=JSON.parse(JSON.stringify(l.tasks)),out=rows(current),before=rows(previous).map;
 const result={status:String(current??''),ledger:l,changed:false,granted:0,held:0,rejected:0};const fields=new Map(policy.fields.map(f=>[f.key,f])),rules=new Map(policy.tasks.map(r=>[key(r.id),r]));const values=new Map();
 // Only dedicated creator-declared reward fields are managed. Invalid/missing
 // baselines never authorize settlement; missing current fields can be restored.
 for(const f of fields.values()){const a=before.get(f.key)||(!before.has(f.key)&&!String(previous??'').trim()&&!l.tasks.length&&f.initial!==null?{prefix:f.label+'：',value:f.initial}:null);if(!a)continue;if(out.map.has(f.key)&&!out.map.get(f.key)){for(let i=0;i<out.lines.length;i++){const m=out.lines[i].match(row);if(m&&key(m[2])===f.key)out.lines[i]=m[1]+a.value;}result.held++;continue;}const v=f.kind==='number'?scalar(a.value):f.kind==='inventory'?inventory(a.value):list(a.value);if(v!==null)values.set(f.key,{f,a,v});}
 const reject=()=>result.rejected++;
 const sourceText=e=>e.source==='player'?player:e.source==='scene'?scene:'';
 function payout(t,r){if(t.state!=='completed'||t.ruleHash!==digest(r)){reject();return false;}
  const updates=new Map();for(const rw of r.rewards){const base=values.get(rw.field);if(!base||base.f.kind!==rw.kind){reject();return false;}let v=updates.get(rw.field);if(v===undefined)v=rw.kind==='number'?base.v.n:rw.kind==='inventory'?new Map([...base.v].map(([k,x])=>[k,{...x}])):base.v.slice();if(rw.kind==='number'){v+=decimal(rw.amount);if(v/SCALE>=10n**30n){reject();return false;}}else if(rw.kind==='inventory'){const k=key(rw.item),prior=v.get(k);const qty=(prior?.quantity??0n)+BigInt(rw.quantity);if(qty>=10n**12n||(!prior&&v.size>=100)){reject();return false;}v.set(k,{name:prior?.name??rw.item,quantity:qty});}else if(!v.some(x=>key(x)===key(rw.item))){if(v.length>=100){reject();return false;}v.push(rw.item);}updates.set(rw.field,v);}
  for(const [k,v] of updates){const b=values.get(k);if(b.f.kind==='number')b.v={...b.v,n:v};else b.v=v;}t.state='granted';result.granted++;result.changed=true;return true;
 }
 // Never create a reward event on regenerate. Existing V1 ledger remains as a
 // conservative migration barrier: historical ambiguous rewards cannot be reissued.
 if(['send','continue'].includes(action))for(const e of Array.isArray(events)?events.slice(0,32):[]){const r=rules.get(key(e?.ruleId));if(!r){reject();continue;}const inst=r.repeat==='once'?'once':bounded(e.instance,64);if(!inst||(r.repeat==='repeat'&&inst==='once')){reject();continue;}const id=instanceId(r,inst);let t=tasks.find(x=>x.id===id);const source=sourceText(e);
  if(e.type==='assign'){if(t||tasks.length>=MAX_TASKS||e.source!=='player'||!evidenceOK(source,e.evidence,r.issue.replaceAll('{instance}',inst),true)||(r.repeat==='repeat'&&(!r.issue.includes('{instance}')||!norm(e.evidence).includes(inst)))||l.legacy.tasks.some(x=>key(x.name)===key(r.name)&&key(x.recipient)===key(r.recipient))){reject();continue;}t={id,ruleId:r.id,instance:inst,ruleHash:digest(r),state:'assigned',stages:[]};tasks.push(t);result.changed=true;continue;}
  if(!t||t.state==='granted'||t.ruleHash!==digest(r)){reject();continue;}
  if(e.type==='stage'){const stage=r.stages[t.stages.length];if(!stage||key(e.stage)!==key(stage.id)||e.source!==stage.source||!evidenceOK(source,e.evidence,stage.evidence.replaceAll('{instance}',inst),stage.source==='player')||(r.repeat==='repeat'&&!stage.evidence.includes('{instance}'))){reject();continue;}t.stages.push(stage.id);result.changed=true;if(t.stages.length===r.stages.length){t.state='completed';if(r.mode==='auto')payout(t,r);}continue;}
  if(e.type==='grant'){if(!r.grant||r.mode==='auto'||e.source!==r.grant.source||!evidenceOK(source,e.evidence,r.grant.evidence.replaceAll('{instance}',inst),r.grant.source==='player')||(r.repeat==='repeat'&&!r.grant.evidence.includes('{instance}'))){reject();continue;}payout(t,r);continue;}reject();
 }
 // Deterministic manual authorization even if the writer omits its event;
 // only a single completed task matching the configured command can settle.
 if(action==='send'){const pending=tasks.filter(t=>{const r=rules.get(key(t.ruleId));return t.state==='completed'&&r&&r.grant?.source==='player'&&t.ruleHash===digest(r)&& (r.repeat!=='repeat'||r.grant.evidence.includes('{instance}'))&&evidenceOK(player,r.grant.evidence.replaceAll('{instance}',t.instance),r.grant.evidence.replaceAll('{instance}',t.instance),true);});if(pending.length===1)payout(pending[0],rules.get(key(pending[0].ruleId)));}
 for(const [k,b] of values){const next=out.map.get(k);const target=b.f.kind==='number'?b.v.format(b.v.n):b.f.kind==='inventory'?[...b.v.values()].map(x=>`${x.name}×${x.quantity}`).join('、')||'無':b.v.join('、')||'無';if(next){if(next.value!==target){out.lines[next.i]=next.prefix+target;result.held++;}}else if(!out.map.has(k)){out.lines.push(b.a.prefix+target);result.held++;}}
 result.status=out.lines.join('\n');if(result.changed)result.ledger={version:2,revision:l.revision+1,tasks,legacy:l.legacy};return result;}
function apply(args){if(args.policy?.version===2)return applyV2(args);if(args.ledger?.version===2){const result=legacy.apply({...args,ledger:args.ledger.legacy,events:[],action:'regenerate'});return {...result,ledger:args.ledger,changed:false,granted:0};}return legacy.apply(args);}
module.exports={policyFor,readLedger,digest,directive,apply};
