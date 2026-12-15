'use strict';
const crypto=require('node:crypto');
const {isMissingStatusValue}=require('./status_value_completion');
const {hasAppearanceChange}=require('./scene_continuity_v32');
const KEYS=new Set(['mood','outfit','relationship','thought','weather','currentState','action','affinity']);
const UNKNOWN='本輪狀態未能確認';
const dynamic=new Set(['thought']);
const unsafe=/[{}\[\]]|(?:reasoning_content|userRequestSummary|系統提示詞|系统提示词|內部提示詞|内部提示词|隱藏篇章|隐藏篇章|請系統|请系统|請填寫|请填写|\bnickname\b|\bidentity\b)/iu;
const canonical=v=>Array.isArray(v)?v.map(canonical):v&&typeof v==='object'?Object.fromEntries(Object.keys(v).sort().map(k=>[k,canonical(v[k])])):v;
const hash=v=>crypto.createHash('sha256').update(JSON.stringify(canonical(v))??'').digest('hex');
const scope=(...parts)=>hash(parts);
function normalize(fields,raw,safe=()=>true){const out={};for(const k of fields){if(!KEYS.has(k)||typeof raw?.[k]!=='string')continue;const v=raw[k].replace(/[\r\n]+/gu,' ').replace(/\s{2,}/gu,' ').trim().slice(0,100);if(!v||isMissingStatusValue(v)||/^(?:未明確|未明确|沒有資料|无法确认)$/u.test(v)||unsafe.test(v)||(k==='affinity'&&/[\d%％]/u.test(v))||!safe(v,k))continue;out[k]=v;}return out;}
function readPrior(fields,meta,legacy,expectedScope,message){if(meta){if(meta.scope!==expectedScope||meta.hash!==hash(message)||!Array.isArray(meta.pending))return {status:{},pending:[]};return {status:normalize(fields,meta.status),pending:meta.pending.filter(k=>fields.includes(k))};}return {status:normalize(fields,legacy),pending:[]};}
function needs(fields,current,prior,safe){const now=normalize(fields,current,safe),old=normalize(fields,prior?.status,safe),due=new Set(prior?.pending||[]);return fields.filter(k=>KEYS.has(k)&&(!now[k]&&(!old[k]||due.has(k))||dynamic.has(k)&&due.has(k)&&now[k]===old[k]));}
function reconcile(fields,current,prior,repair,{evidence='',safe=()=>true}={}){const now=normalize(fields,current,safe),old=normalize(fields,prior?.status,safe),fixed=normalize(fields,repair,safe),due=new Set(prior?.pending||[]),status={},pending=[],carried=[];for(const k of fields){if(!KEYS.has(k))continue;let v=now[k];if(dynamic.has(k)&&due.has(k)&&v===old[k])v='';if(!v&&fixed[k]&&(!dynamic.has(k)||!due.has(k)||fixed[k]!==old[k]))v=fixed[k];if(k==='outfit'&&v&&old[k]&&!due.has(k)&&!hasAppearanceChange(evidence))v=old[k];if(!v){pending.push(k);if(old[k]&&!due.has(k)){v=old[k];carried.push(k);}else v=UNKNOWN;}status[k]=v;}return {status,pending,carried};}
function metadata(scopeValue,result,message){return {scope:scopeValue,hash:hash(message),status:result.status,pending:result.pending};}
function changes(fields,previous,current,pending=[]){const before=normalize(fields,previous),after=normalize(fields,current),result={};for(const k of fields)if(before[k]&&after[k]&&before[k]!==after[k]&&!pending.includes(k))result[k]={previousValue:before[k],value:after[k],changed:true};return result;}
function directive(prior){return '所有已勾選欄位每輪均須在獨立狀態物件輸出有效內容。若上一輪曾補值，本輪重新確認；想法不可照抄過時句子。衣著無實際換裝不得改變；不得虛構玩家心理或行動。'+(prior?.pending?.length?' 本輪必須重新確認：'+JSON.stringify(prior.pending):'');}
function repairJSON(content){if(typeof content!=='string'||content.length>4000)return {};try{const v=JSON.parse(content.trim().replace(/^```(?:json)?\s*/iu,'').replace(/\s*```$/u,''));return v&&typeof v==='object'&&!Array.isArray(v)?v:{};}catch(_){return {};}}
function singleNpcId(segments){const npc=(Array.isArray(segments)?segments:[]).filter(s=>s?.kind==='npc'&&!s.isStatusBar);const ids=new Set(npc.map(s=>String(s.npcId||'')));return ids.size===1&&!ids.has('')?[...ids][0]:'';}
module.exports={singleNpcId,normalize,scope,readPrior,needs,reconcile,metadata,changes,directive,repairJSON,UNKNOWN};
