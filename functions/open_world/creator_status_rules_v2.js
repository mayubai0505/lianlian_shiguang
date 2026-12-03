'use strict';
// Explicit opt-in for fictional public status. No eval, no external writes.
const crypto=require('node:crypto');
const SCALE=10n**18n, LIMIT=10n**42n;
const norm=s=>String(s??'').normalize('NFKC').trim();
const key=s=>norm(s).replace(/[\s\uFE0E\uFE0F]/gu,'');
const ROW=/^([ \t]*([^：:\n]{1,64})[：:][ \t]*)([^\r\n]*)$/u;
const forbidden=/(?:花花|平台|好感度|好感|affection|affinity|platform|flowerpoints|日期|时间|時間|時辰|时辰|時刻|时刻|紀元|纪元|曆|历|倒數|倒数|天數|天数|日序|週期|周期|clock|calendar|countdown|\b(?:date|time|day|days)\b|秘密|隱藏|隐藏|secret|hidden|任務|任务|獎勵|奖励|quest|reward|mission|password)/iu;
const neg=/(?:尚未|還沒|还没|未完成|沒有|没有|不要|不能|假裝|假装|假設|假设|如果|假如|回憶|回忆|昨天|上次|打算|預計|预计|將會|将会|[?？「」『』“”"]|\b(?:not|never|if|would|will|yesterday|previously|plan|might)\b)/iu;
const ownershipKey=s=>key(s).replace(/[\p{Extended_Pictographic}\p{Emoji_Presentation}\u200D]/gu,'').toLowerCase();
const own=(x,k)=>Object.prototype.hasOwnProperty.call(x,k);
const obj=x=>x&&typeof x==='object'&&!Array.isArray(x);
const safe=(x,n=100)=>typeof x==='string'&&x===x.trim()&&x.length>0&&x.length<=n&&!/[\r\n{}<>]/u.test(x);
const only=(x,ks)=>obj(x)&&Object.keys(x).every(k=>ks.includes(k));
function decimal(x){if(typeof x!=='string'||! /^-?\d{1,24}(?:\.\d{1,18})?$/u.test(x))throw Error('decimal string');const neg=x[0]==='-';const [a,b='']=(neg?x.slice(1):x).split('.');return (neg?-1n:1n)*(BigInt(a)*SCALE+BigInt(b.padEnd(18,'0')));}
function fmt(n){if(n<=-LIMIT||n>=LIMIT)throw Error('overflow');const sign=n<0n?'-':'';if(n<0n)n=-n;const b=(n%SCALE).toString().padStart(18,'0').replace(/0+$/u,'');return sign+(n/SCALE)+(b?'.'+b:'');}
function readRows(text){const lines=String(text||'').split(/\r?\n/u),map=new Map();for(let i=0;i<lines.length;i++){const m=lines[i].match(ROW);if(m){const k=key(m[2]);map.set(k,map.has(k)?null:{i,prefix:m[1],label:m[2],value:m[3].trim()});}}return {lines,map};}
function compile(args){try{const p=JSON.parse(args.config);if(!only(p,['fields','events','layout'])||!Array.isArray(p.fields)||!p.fields.length||p.fields.length>40||!Array.isArray(args.publicLabels)||!args.publicLabels.length||typeof args.isFinancial!=='function')return null;
 const tr=readRows(args.template),allowed=new Set(args.publicLabels.map(key)),task=new Set((args.taskPolicy?.fields||[]).map(f=>ownershipKey(f.label))),fields=new Map();
 // Never reinterpret legacy secret/conditional templates. V2 visibility is presentation only.
 if(!args.autoVerifiedPublicLayout&&/(?:隱藏|隐藏|秘密|查詢|查询|條件|条件|不顯示|不显示|才顯示|才显示|僅在|仅在|只有|\b(?:hidden|secret|query|only if|hide|omit)\b)/iu.test(args.template))return null;
 for(const f of p.fields){if(!only(f,['field','type','initial','min','max','perTurn','values','unit','formula','visibleWhen'])||!safe(f.field,64))return null;const k=key(f.field),r=tr.map.get(k);if(!r||!allowed.has(k)||fields.has(k)||forbidden.test(f.field)||task.has(ownershipKey(k))||args.isFinancial(f.field,args.template))return null;
  const type=f.type||'number';if(!['number','enum'].includes(type))return null;const x={key:k,label:r.label,prefix:r.prefix,type,unit:f.unit??'',formula:f.formula,visibleWhen:f.visibleWhen};
  if(type==='number'){if(!['',undefined].includes(f.unit)&&(!safe(f.unit,32)||/[\d：:]/u.test(f.unit)))return null;if(f.values!==undefined)return null;for(const prop of ['initial','min','max','perTurn'])if(own(f,prop))x[prop]=decimal(f[prop]);if(!own(x,'initial')&&!x.formula)return null;if(x.formula&&own(x,'perTurn'))return null;if(x.min!==undefined&&x.max!==undefined&&x.min>x.max)return null;if(x.initial!==undefined&&(x.min!==undefined&&x.initial<x.min||x.max!==undefined&&x.initial>x.max))return null;}
  else {if(['formula','unit','min','max','perTurn'].some(k=>own(f,k))||!Array.isArray(f.values)||!f.values.length||f.values.length>40||!f.values.every(v=>safe(v)&&!/[：:]/u.test(v))||new Set(f.values).size!==f.values.length||!f.values.includes(f.initial))return null;x.values=f.values;x.initial=f.initial;}
  fields.set(k,x);
 }
 const getField=s=>{const f=fields.get(key(s));if(!f)throw Error('unknown field');return f;};
 function expr(e,depth=0){if(depth>8)throw Error('depth');if(typeof e==='string'){decimal(e);return [];}if(only(e,['field'])&&typeof e.field==='string'){const f=getField(e.field);if(f.type!=='number')throw Error('not numeric');return [f.key];}if(!only(e,['op','args'])||!['+','-','*','/','min','max'].includes(e.op)||!Array.isArray(e.args)||e.args.length!==2)throw Error('formula');return e.args.flatMap(a=>expr(a,depth+1));}
 function cond(c,depth=0){if(depth>6)throw Error('condition depth');if(only(c,['all'])||only(c,['any'])){const a=c.all??c.any;if(!Array.isArray(a)||!a.length||a.length>8)throw Error('condition');a.forEach(x=>cond(x,depth+1));return;}if(only(c,['not']))return cond(c.not,depth+1);if(!only(c,['field','op','value'])||!['eq','ne','lt','le','gt','ge'].includes(c.op))throw Error('condition');const f=getField(c.field);if(f.type==='number')decimal(c.value);else if(!['eq','ne'].includes(c.op)||!f.values.includes(c.value))throw Error('enum condition');}
 const order=[],done=new Set(),visiting=new Set();function visit(f){if(done.has(f.key))return;if(visiting.has(f.key))throw Error('cyclic dependency');visiting.add(f.key);if(f.formula)expr(f.formula).forEach(k=>visit(fields.get(k)));visiting.delete(f.key);done.add(f.key);order.push(f);}for(const f of fields.values()){visit(f);if(f.visibleWhen)cond(f.visibleWhen);}
 const events=[];if(p.events!==undefined){if(!Array.isArray(p.events)||p.events.length>40)return null;const ids=new Set();for(const e of p.events){if(!only(e,['id','description','source','phrases','semantic','when','effects'])||!safe(e.id,64)||ids.has(e.id)||!['player','scene'].includes(e.source)||!Array.isArray(e.effects)||!e.effects.length||e.effects.length>12)return null;ids.add(e.id);if(e.semantic===true){if(!safe(e.description,300)||e.source!=='scene')return null;}else if(!Array.isArray(e.phrases)||!e.phrases.length||e.phrases.length>20||!e.phrases.every(x=>safe(x,200)&&!neg.test(x)))return null;if(e.when)cond(e.when);const effects=[],seen=new Set();for(const a of e.effects){if(!only(a,['field','set','delta'])||own(a,'set')===own(a,'delta'))return null;const f=getField(a.field);if(f.formula||seen.has(f.key))return null;seen.add(f.key);if(f.type==='enum'){if(!f.values.includes(a.set))return null;effects.push({key:f.key,set:a.set});}else{const op=own(a,'set')?'set':'delta';effects.push({key:f.key,[op]:decimal(a[op])});}}events.push({...e,effects});}}
 // Strict renderer is only for a declarative, public scalar layout. Other templates use patch mode.
 const layout=p.layout??'patch';if(!['patch','template'].includes(layout))return null;
 if(layout==='template'&&tr.lines.some(l=>{const m=l.match(ROW);return m?!fields.has(key(m[2])):l.trim()&&!/^\s*(?:【[^】\r\n]+】|[-─━—=_*]{2,})\s*$/u.test(l);}))return null;
 if(layout==='template'&&[...tr.map.values()].some(x=>!x))return null;
 if(layout==='patch'&&[...fields.values()].some(f=>f.visibleWhen))return null; // no hidden continuation leaks in free-form layout
 // Keep at least one stable visible row so old regular clients can recognize the footer.
 if([...fields.values()].every(f=>f.visibleWhen)|| (layout==='template'&&fields.get([...tr.map.keys()][0])?.visibleWhen))return null;
 const hash=crypto.createHash('sha256').update(JSON.stringify([args.template,p])).digest('hex');return {version:2,hash,fields:[...fields.values()],order:order.map(f=>f.key),events,layout,template:args.template};
 }catch{return null;}}
function evalExpr(e,values){if(typeof e==='string')return decimal(e);if(e.field!==undefined)return values.get(key(e.field));const a=evalExpr(e.args[0],values),b=evalExpr(e.args[1],values);if(typeof a!=='bigint'||typeof b!=='bigint')throw Error('missing dependency');let n;switch(e.op){case '+':n=a+b;break;case '-':n=a-b;break;case '*':n=a*b/SCALE;break;case '/':if(!b)throw Error('zero division');n=a*SCALE/b;break;case 'min':n=a<b?a:b;break;case 'max':n=a>b?a:b;break;}fmt(n);return n;}
function condition(c,values,fields){if(c.all)return c.all.every(x=>condition(x,values,fields));if(c.any)return c.any.some(x=>condition(x,values,fields));if(c.not)return !condition(c.not,values,fields);const k=key(c.field),f=fields.get(k),a=values.get(k),b=f.type==='number'?decimal(c.value):c.value;if(a===undefined)throw Error('missing condition value');return ({eq:()=>a===b,ne:()=>a!==b,lt:()=>a<b,le:()=>a<=b,gt:()=>a>b,ge:()=>a>=b})[c.op]();}
const bound=(f,n)=>{if(f.type==='number'){if(f.min!==undefined&&n<f.min)n=f.min;if(f.max!==undefined&&n>f.max)n=f.max;fmt(n);}return n;};
function parseValue(f,v){if(typeof v!=='string')throw Error('missing');if(f.type==='enum'){if(!f.values.includes(v))throw Error('invalid enum');return v;}let s=v.trim();if(f.unit){if(!s.endsWith(f.unit))throw Error('unit');s=s.slice(0,-f.unit.length).trim();}return decimal(s);}
function show(f,v){return f.type==='number'?fmt(v)+f.unit:v;}
function clauses(s){return norm(s).split(/[\n。！!；;]+/u).map(x=>x.replace(/^[（(\s]+|[）)\s]+$/gu,'').trim()).filter(x=>x&&!neg.test(x));}
function occurs(e,player,scene,proposals){const source=e.source==='player'?player:scene,lines=clauses(source);if(e.semantic===true){return (Array.isArray(proposals)?proposals.slice(0,40):[]).some(p=>p?.id===e.id&&safe(p.evidence,400)&&!neg.test(p.evidence)&&lines.some(l=>l.includes(norm(p.evidence))));}return lines.some(l=>e.phrases.some(p=>l===norm(p)));}
function directive(p){return `【狀態規則 V2】後端負責以下公開虛構欄位的初始化、計算及顯示條件。請依規則提供狀態欄，勿自行重複結算。對於 semantic:true 的事件，僅本輪實際發生且符合描述時，在原回覆 JSON 新增 creatorStatusEvents 陣列（每筆 {"id":"事件ID","evidence":"本輪正文的逐字證據"}），勿引用回憶、假設、預告或對白引述。此資料不得寫入正文。\n${JSON.stringify({fields:p.fields,events:p.events},(_,v)=>typeof v==='bigint'?fmt(v):v)}`;}
function apply({policy:p,previous,current,action,player='',scene='',events=[],saved=null,firstTurn=false}){const result={status:String(current??''),checked:0,corrected:0,state:null,error:null};if(!['send','continue','regenerate'].includes(action))return result;try{const old=readRows(previous),out=readRows(current),fields=new Map(p.fields.map(f=>[f.key,f])),values=new Map(),stored=saved?.hash===p.hash&&Array.isArray(saved.values)?new Map(saved.values.slice(0,40).filter(x=>x&&typeof x.key==='string'&&typeof x.value==='string').map(x=>[x.key,x.value])):new Map();
 if(!String(current||'').trim()&&p.fields.some(f=>readRows(scene).map.has(f.key)))throw Error('ambiguous footer boundary');
 for(const f of p.fields){if(old.map.has(f.key)&&!old.map.get(f.key)||out.map.has(f.key)&&!out.map.get(f.key))throw Error('duplicate row');if(f.formula)continue;let v;const r=old.map.get(f.key);if(r)v=parseValue(f,r.value);else if(stored.has(f.key))v=parseValue(f,stored.get(f.key));else if(firstTurn&&action!=='regenerate')v=f.initial;else throw Error('missing prior');if(action!=='regenerate'&&f.perTurn!==undefined)v+=f.perTurn;values.set(f.key,bound(f,v));}
 // Formulas and conditions may depend on current field values. Recompute before and after each event.
 const recompute=()=>{for(const k of p.order){const f=fields.get(k);if(f.formula)values.set(k,bound(f,evalExpr(f.formula,values)));}};recompute();
 if(action!=='regenerate')for(const e of p.events){if(!occurs(e,action==='send'?player:'',scene,events)||(e.when&&!condition(e.when,values,fields)))continue;for(const a of e.effects){const f=fields.get(a.key);values.set(a.key,bound(f,own(a,'set')?a.set:values.get(a.key)+a.delta));}recompute();}
 const visible=f=>!f.visibleWhen||condition(f.visibleWhen,values,fields);const rendered=f=>f.prefix+show(f,values.get(f.key));
 if(p.layout==='template'){result.status=readRows(p.template).lines.flatMap(l=>{const m=l.match(ROW);if(!m)return [l];const f=fields.get(key(m[2]));return visible(f)?[rendered(f)]:[];}).join('\n');}
 else {const lines=out.lines.slice();for(const f of p.fields){const row=out.map.get(f.key);if(row){const next=lines[row.i+1]?.trim();if(next&&!ROW.test(next)&&!/^[-─━—=_*]+$/u.test(next)&&!/^【[^】]+】$/u.test(next))throw Error('multiline managed row');lines[row.i]=visible(f)?row.prefix+show(f,values.get(f.key)):null;}else if(visible(f))lines.push(rendered(f));}result.status=lines.filter(x=>x!==null).join('\n');}
 result.checked=fields.size;result.corrected=result.status!==String(current??'')?fields.size:0;
 // Persist presentation-only values. Never use this for secret data; room readers can see it.
 result.state={version:2,hash:p.hash,values:p.fields.map(f=>({key:f.key,value:show(f,values.get(f.key))}))};return result;
 }catch(e){result.error=String(e.message||'invalid state');return result;}}
module.exports={compile,directive,apply,readRows};
