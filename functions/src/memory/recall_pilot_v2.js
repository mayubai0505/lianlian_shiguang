'use strict';
const {buildSearchTerms}=require('./search_index');
const toTraditional=require('opencc-js').Converter({from:'cn',to:'tw'});
const CONFIG='LLSG_MEMORY_V2_PILOT_UIDS';
const RECENT=40, ARCHIVE=120, SHORTLIST=12;
// Exact, server-side authenticated UID allowlist. No wildcard or client override.
function enabled(uid, raw=process.env[CONFIG]){
  return typeof uid==='string' && uid.length>0 && uid!=='*' && String(raw||'').split(',').map(x=>x.trim()).filter(x=>x&&x!=='*').includes(uid);
}
const GROUPS=[
 ['手鍊','手鏈','手链','手環','手环','bracelet'],['禮物','礼物','送給','送给','送的','gift'],
 ['約定','约定','承諾','承诺','答應','答应','說好','说好','promise','appointment'],
 ['看海','海邊','海边','海岸','seaside','beach'],['取消','作廢','作废','不去了','cancel'],
 ['腳踝','脚踝','踝關節','踝关节','ankle'],['扭傷','扭伤','崴腳','崴脚','崴了','sprain'],
 ['受傷','受伤','傷口','伤口','傷勢','伤势','injury','wound'],['康復','康复','痊癒','痊愈','好了','recovered'],
 ['飛刀','飞刀','throwing knife'],['取回','拿回','還給','还给','歸還','归还','returned'],
 ['鑰匙','钥匙','key'],['生日','birthday'],['醫院','医院','hospital'],
 ['約會','约会','date'],['衣著','衣着','穿著','穿着','clothes'],
];
const NOISE=new Set(['可以','我們','我们','你們','你们','這個','这个','那個','那个','什麼','什么','怎麼','怎么','是不是','不是','就是','今天','現在','现在','一下','真的','知道','記得','记得','好像','已經','已经','一起','他的','她的','我的','你的','妳的','自己','他們','他们','她們','她们','這次','这次','那次','還有','还有','然後','然后','之前','以前','之後','之后','過去','过去','the','you','and','that','this','now','today','remember','was','with','have','what','when','are','for','can']);
const norm=x=>toTraditional(String(x||'').normalize('NFKC').toLowerCase().slice(0,4000));
function features(x){const text=norm(x);return {text,terms:new Set(buildSearchTerms(text,256).filter(t=>!NOISE.has(t))),groups:GROUPS.map((g,i)=>g.some(v=>text.includes(v))?i:-1).filter(i=>i>=0)};}
function overlap(a,b){let exact=0;for(const t of a.terms)if(b.terms.has(t))exact+=t.length>=3?2:1;const aliases=a.groups.filter(g=>b.groups.includes(g)).length;return {exact,aliases,score:Math.min(12,exact)+aliases*5};}
function scorer(current,context=''){
 const q=features(current),c=features(context);
 return value=>{const f=features(value), a=overlap(q,f), b=overlap(c,f);
 // No archive retrieval on context-only matches: prevents unrelated recollections on small talk.
 const matched=a.aliases>0||a.exact>=2;
 return {matched,score:matched?a.score*3+Math.min(8,b.score):0};};
}
function readable(d){return d && d.active!==false && d.deletedByUser!==true && !d.supersededBy;}
function worldSource(d){return readable(d)&&typeof d.requestId==='string'&&/^[A-Za-z0-9_-]{1,256}$/.test(d.requestId)&&/^[a-f0-9]{64}$/i.test(d.sourceUserHash||'')&&/^[a-f0-9]{64}$/i.test(d.sourceAiHash||'');}
function regularSource(d){return readable(d)&&typeof d.sourceMessageId==='string'&&d.sourceMessageId.length>0&&typeof d.sourceSessionId==='string'&&d.sourceSessionId.length>0&&typeof d.sourceAppId==='string'&&d.sourceAppId.length>0&&/^[a-f0-9]{64}$/i.test(d.sourceHash||'');}
function worldText(d){return `${d.fact||''} ${d.subject||''}`;}
function regularText(d){return `${d.content||d.text||''} ${d.factValue||''}`;}
function rank(items,{current,context='',text=x=>x.content||'',eligible=()=>true,limit=SHORTLIST}={}){
 const score=scorer(current,context);
 return (items||[]).map((item,index)=>{if(!eligible(item))return null;const r=score(text(item));return r.matched?{item,index,score:r.score}:null;}).filter(Boolean).sort((a,b)=>b.score-a.score||a.index-b.index).slice(0,limit).map(x=>x.item);
}
// Read only one additional page of this already-authorized collection. No writes or indexes.
// Older source-backed records are short-listed before the caller's existing scope/evidence guards.
async function archive({ref,recentDocs,field,current,context='',kind,scopeEligible=()=>true,logger=console}){
 const recent=(recentDocs||[]).slice(0,RECENT);
 const q=features(current);
 if(recent.length<RECENT||(!q.groups.length&&q.terms.size<2))return [];
 try{
  const page=await ref.orderBy(field,'desc').startAfter(recent[recent.length-1]).limit(ARCHIVE).get();
  const recentIds=new Set((recentDocs||[]).map(d=>d.id));
  const world=kind==='world';
  const selected=rank(page.docs.filter(d=>!recentIds.has(d.id)),{current,context,eligible:d=>scopeEligible(d.data())&&(world?worldSource(d.data()):regularSource(d.data())),text:d=>world?worldText(d.data()):regularText(d.data())});
  logger.info('MEMORY V2 PILOT ARCHIVE',{kind,scanned:page.docs.length,selected:selected.length});
  return selected;
 }catch(error){logger.warn('MEMORY V2 PILOT ARCHIVE DEFERRED',{kind,code:String(error?.code||error?.name||'unknown').slice(0,64)});return [];}
}
function mergeDocs(base,extra){return [...new Map([...base,...extra].map(d=>[d.id,d])).values()];}
function prioritizeRegular({stable,relevant,candidates,current,context}){
 const extra=rank(candidates,{current,context,eligible:d=>d.scope==='session'&&regularSource(d),text:regularText,limit:4});
 const seen=new Set();return [...stable,...extra,...relevant].filter(d=>{const key=`${d.scope}:${d.id||d.factKey||d.content}`;if(seen.has(key))return false;seen.add(key);return true;});
}
// Called only AFTER room and message provenance validation. Recent records still use legacy fallback.
function worldRecall(docs,{current,context='',vector,version,maxItems=4,maxChars=1350,fallback=()=>''}={}){
 const score=scorer(current,context);
 const ranked=docs.map((doc,index)=>{const d=doc.data()||{};if(!readable(d)||!String(d.fact||'').trim())return null;const r=score(worldText(d));if(!r.matched)return null;
  let semantic=0;const v=d.embedding;if(Array.isArray(vector)&&Array.isArray(v)&&v.length===vector.length&&v.length===768&&d.embeddingVersion===version&&v.every(Number.isFinite)&&vector.every(Number.isFinite))semantic=Math.max(0,Math.min(1,v.reduce((n,x,i)=>n+x*vector[i],0)))*4;
  return {d,index,score:r.score+semantic};}).filter(Boolean).sort((a,b)=>b.score-a.score||a.index-b.index);
 if(!ranked.length)return fallback();
 const chosen=[],seen=new Set();let used=0;
 for(const {d} of ranked){const fact=String(d.fact).trim().slice(0,280).replace(/[\r\n]+/g,' ');const key=`${d.kind}:${d.subject}:${d.npcId}:${fact}`;if(seen.has(key))continue;const line=`[${String(d.kind||'event')}] ${String(d.subject||'').slice(0,60)}：${fact}`;if(used+line.length+(chosen.length?1:0)>maxChars)continue;seen.add(key);chosen.push(line);used+=line.length+(chosen.length>1?1:0);if(chosen.length>=maxItems)break;}
 return chosen.length?chosen.join('\n'):fallback();
}
const directive='【回憶使用】先理解玩家本輪真正想表達的意思；舊事件只是背景，不必每輪提起。區分過去發生與現在仍有效：已取消或完成的約定、已轉移的物品、已痊癒的傷勢不可當成仍存在；有矛盾以最新明確且有效的劇情證據為準，無法確認則不要擅自補寫。未證實某人物知情時，不可讓該人物主動說出秘密。不要因回憶取回而改變故事時間。';
module.exports={enabled,rank,archive,mergeDocs,prioritizeRegular,worldRecall,directive,worldSource,regularSource,RECENT,ARCHIVE,SHORTLIST};
