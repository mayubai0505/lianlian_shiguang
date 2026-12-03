'use strict';
// Translate only fully understood, explicitly authored public scalar rows.
// No model-generated config, eval, extra model request, or change to creator text.
const N='-?\\d{1,24}(?:\\.\\d{1,18})?';
const key=s=>String(s??'').normalize('NFKC').replace(/[\s\uFE0E\uFE0F]/gu,'');
const norm=s=>String(s??'').normalize('NFKC').trim();
const row=/^\s*([^：:\n]{1,48})[：:]\s*(.*)$/u;
const reject=/(?:秘密|隱藏|隐藏|查詢|查询|保密|私密|不可見|不可见|僅本人|仅本人|限本人|僅系統可見|仅系统可见|不顯示|不显示|不輸出|不输出|省略|secret|hidden|private|password|query|omit|hide)/iu;
const meta=/(?:規則|规则|範例|范例|示例|說明|说明|備註|备注|格式|指令|初始值|注意事項|請|请|必須|必须|不得)/u;
const protectedLabel=/(?:花花|平台|好感|affinity|affection|platform|日期|時間|时间|時辰|时辰|時刻|时刻|紀元|纪元|曆|历|倒數|倒数|天數|天数|日序|週期|周期|clock|calendar|countdown|\b(?:date|time|day|days)\b|任務|任务|獎勵|奖励|quest|reward|mission)/iu;
const plainLabel=s=>key(s).replace(/[\p{Extended_Pictographic}\p{Emoji_Presentation}\u200D]/gu,'').toLowerCase();
const staticLine=s=>!s.trim()||/^\s*(?:【[^】\r\n]+】|[-─━—=_*]{2,})\s*$/u.test(s);
const cache=new Map();
const rx=(s)=>new RegExp(s,'iu');
function translate({template,publicLabels=[],taskPolicy,isFinancial}){
 if(typeof template!=='string'||!template.trim()||template.length>16000||reject.test(template)||typeof isFinancial!=='function')return null;
 const lines=template.split(/\r?\n/u),all=[],seen=new Set(),allowed=new Set(publicLabels.map(key));
 for(const line of lines){if(staticLine(line))continue;const m=line.match(row);if(!m||meta.test(m[1])||seen.has(key(m[1])))return null;seen.add(key(m[1]));all.push({label:m[1].trim(),value:norm(m[2])});}
 if(!all.length||all.length>40)return null;
 const task=new Set((taskPolicy?.fields||[]).map(f=>plainLabel(f.label))),aliases=new Map();
 for(const r of all){for(const k of new Set([key(r.label),plainLabel(r.label)])){if(!k)continue;aliases.set(k,aliases.has(k)&&aliases.get(k)!==r.label?null:r.label);}}
 const resolve=s=>aliases.get(key(s))||aliases.get(plainLabel(s));
 const number=s=>rx(`^${N}$`).test(s)?s:null;
 function term(s){s=norm(s);const n=number(s);if(n!==null)return n;const l=resolve(s);return l?{field:l}:null;}
 function formula(s){let m=s.match(rx(`^(.+?)(?:的|乘以|×|\\*)\\s*(${N})\\s*(?:倍)?$`));if(m){let a=term(m[1]);if(a)return {op:'*',args:[a,m[2]]};}m=s.match(/^(.+?)\s*([+＋\-−×*/÷])\s*(.+)$/u);if(m){const a=term(m[1]),b=term(m[3]);if(a&&b)return {op:({'＋':'+','−':'-','×':'*','÷':'/'})[m[2]]||m[2],args:[a,b]};}m=s.match(rx(`^(.+?)\\s+(?:times|multiplied by)\\s+(${N})$`));if(m&&term(m[1]))return {op:'*',args:[term(m[1]),m[2]]};return null;}
 function condition(s){const m=s.match(rx(`^(.+?)\\s*(低於|低于|小於|小于|少於|少于|高於|高于|大於|大于|超過|超过|至少|達到|达到|不低於|不低于|不超過|不超过|至多|等於|等于|<=|>=|<|>|=|below|above|at least|at most|equals)\\s*(${N})\\s*(?:時|时)?(?:才(?:顯示|显示)|show)$`));if(!m)return null;const l=resolve(m[1]);const op=({'低於':'lt','低于':'lt','小於':'lt','小于':'lt','少於':'lt','少于':'lt','高於':'gt','高于':'gt','大於':'gt','大于':'gt','超過':'gt','超过':'gt','至少':'ge','達到':'ge','达到':'ge','不低於':'ge','不低于':'ge','不超過':'le','不超过':'le','至多':'le','等於':'eq','等于':'eq','<=':'le','>=':'ge','<':'lt','>':'gt','=':'eq','below':'lt','above':'gt','at least':'ge','at most':'le','equals':'eq'})[m[2].toLowerCase()];return l&&op?{field:l,op,value:m[3]}:null;}
 const fields=[],events=[];
 for(const r of all){if(protectedLabel.test(r.label)||task.has(plainLabel(r.label))||isFinancial(r.label,template))continue;
  const clauses=r.value.replace(/[。.]$/u,'').split(/[,，;；]/u).map(s=>s.trim());if(!clauses.length||clauses.some(s=>!s))continue;
  const f={field:r.label};const local=[];let valid=true;
  const put=(k,v)=>{if(k in f){valid=false;return;}f[k]=v;};
  for(const c of clauses){let m=c.match(rx(`^(初始(?:值)?|上限|下限|initial|max|min)\\s*(?:=|為|为|is)?\\s*(${N})\\s*(點|点)?$`));if(m){const prop=/^(初始|initial)/iu.test(m[1])?'initial':/^(上限|max)/iu.test(m[1])?'max':'min';put(prop,m[2]);if(prop==='initial'&&m[3])put('unit',m[3]);continue;}
   m=c.match(rx(`^(?:每(?:輪|轮|回合)|each turn|per turn)\\s*(增加|減少|减少|扣除|恢復|恢复|\\+|-|increase by|decrease by)\\s*(${N})\\s*(?:點|点)?$`));if(m&&!m[2].startsWith('-')){put('perTurn',(/^(?:減少|减少|扣除|-|decrease)/iu.test(m[1])?'-':'')+m[2]);continue;}
   m=c.match(/^(?:固定文字|顯示文字|显示文字|fixed text)\s*(?:=|為|为)?\s*[「『"“](.{1,100})[」』"”]$/iu);if(m){put('type','enum');put('initial',m[1]);put('values',[m[1]]);continue;}
   const cond=condition(c);if(cond){put('visibleWhen',cond);continue;}
   const expr=formula(c.replace(/^(?:等於|等于|公式\s*[=：:]?|=)\s*/u,''));if(expr){put('formula',expr);continue;}
   // Explicit event description plus exact numeric effect. The existing writer
   // proposes evidence; backend matches the actual scene and applies once.
   m=c.match(rx(`^(.{2,100}?)(?:後|后)\\s*(增加|減少|减少|扣除|恢復|恢复)\\s*(${N})\\s*(?:點|点)?$`));if(m&&!m[3].startsWith('-')&&!/[?？「」『』“”"\r\n]|(?:如果|假設|尚未|未完成|打算|回憶|預計|可能|每次|每天|每週|每月|每年|首次|第一次|只能|僅限|限一次)/u.test(m[1])){local.push({source:'scene',semantic:true,description:m[1]+'後',effects:[{field:r.label,delta:(/^(減少|减少|扣除)$/u.test(m[2])?'-':'')+m[3]}]});continue;}
   m=c.match(rx(`^(?:輸入|输入)\\s*[「『"“](.{1,100})[」』"”]\\s*(?:時|时)?\\s*(增加|減少|减少|扣除)\\s*(${N})\\s*(?:點|点)?$`));if(m&&!m[3].startsWith('-')){local.push({source:'player',phrases:[m[1]],effects:[{field:r.label,delta:(/^(減少|减少|扣除)$/u.test(m[2])?'-':'')+m[3]}]});continue;}
   valid=false;break;
  }
  if(!valid||(!f.initial&&!f.formula)||(!f.visibleWhen&&!allowed.has(key(r.label))))continue;
  // Initial-only/bounds-only mutable fields must not be frozen by V2.
  if(!f.formula&&f.perTurn===undefined&&!local.length&&f.type!=='enum')continue;
  fields.push(f);for(const e of local)events.push({id:'auto_'+events.length,...e});
 }
 if(!fields.length||(!events.length&&!fields.some(f=>f.formula||f.visibleWhen||f.type==='enum')))return null;
 const fieldKeys=new Set(fields.map(f=>key(f.field)));
 // Only fully understood, non-secret scalar layouts can introduce conditional rows.
 const conditional=fields.some(f=>f.visibleWhen);
 const complete=fields.length===all.length;
 if(conditional&&!complete)return null;
 if(!complete&&all.some(r=>!fieldKeys.has(key(r.label))&&fields.some(f=>plainLabel(f.field)&&key(r.value).includes(plainLabel(f.field)))))return null;
 if(!complete&&/(?:才(?:顯示|显示)|條件|条件|僅在|仅在|只有|\b(?:only if|when|if)\b)/iu.test(template))return null;
 if(fields.some(f=>f.visibleWhen&&!fieldKeys.has(key(f.visibleWhen.field))))return null;
 if(conditional&&fields[0].visibleWhen)return null;
 return {config:JSON.stringify({fields,events,layout:complete?'template':'patch'}),publicLabels:fields.map(f=>f.field),autoVerifiedPublicLayout:complete};
}
function cachedTranslate(args){const k=JSON.stringify([args.template,args.publicLabels,args.taskPolicy?.fields]);if(k.length>55000)return null;if(cache.has(k))return cache.get(k);const result=translate(args);cache.set(k,result);if(cache.size>128)cache.delete(cache.keys().next().value);return result;}
module.exports={translate,cachedTranslate};
