'use strict';
const crypto = require('crypto');
const {buildSearchTerms} = require('./search_index');
const CORE_PREFIX = 'worldline.core.';
const STORY_MODES = new Set(['story','immersive','resonance']);
const KINSHIP = /(?:四叔|三叔|二叔|大伯|叔父|叔叔|舅舅|舅父|姑姑|姑母|姨母|阿姨|父親|父亲|母親|母亲|爸爸|媽媽|妈妈|兄長|兄长|哥哥|弟弟|姐姐|妹妹|祖父|祖母|外公|外婆|兒子|儿子|女兒|女儿|侄子|姪子|侄女|姪女|義父|义父|養父|养父|養母|养母|father|mother|uncle|aunt|brother|sister|grandfather|grandmother|son|daughter|nephew|niece)/iu;
const TIME = /(?:\d+|[一二三四五六七八九十百千兩半]+)\s*(?:個?月|年|日|天|小時|years?|months?|days?)/iu;
const HISTORY = /(?:失蹤|失踪|消失|死亡|去世|出生|離開|离开|離世|离世|封印|復活|复活|disappear|missing|died|death|born|reviv)/iu;
const clean = v => typeof v === 'string' ? v.trim() : '';
const norm = v => clean(v).normalize('NFKC').toLowerCase();
const escapeRx = v => v.replace(/[.*+?^${}()|[\]\\]/g,'\\$&');
const isCoreFact = x => typeof x?.factKey === 'string' && /^worldline\.core\.[a-f0-9]{32}$/.test(x.factKey);
// This deliberately accepts only explicit, named kinship or dated-history statements.
// Never promote a generic acknowledgement or an AI-only claim into a confirmed fact.
function validateStoryCoreFact(item, userText) {
 const f = item?.storyCore;
 if (!f || typeof f !== 'object' || !['kinship','history_time'].includes(f.kind)) return null;
 const subject = clean(f.subject), related = clean(f.relatedEntity), value = clean(f.value), evidence = clean(item.evidence);
 const source = clean(userText);
 if (!subject || subject.length>60 || !value || value.length>80 || evidence.length<5 || evidence.length>240 || !source.includes(evidence)) return null;
 if (/[？?]|(?:如果|假如|假設|假设|可能|也許|也许|是不是|難道|难道|聽說|听说|據說|据说|猜測|猜测|假裝|假装|夢見|梦见|不確定|不确定|whether|maybe|perhaps|suppose|what if)/iu.test(source)) return null;
 if (/(?:他說|她說|說過|说过|聲稱|声称|宣稱|宣称|以為|以为|傳聞|传闻|誤以為|误以为|說謊|说谎|謊稱|谎称|\bsaid\b|\bclaimed\b)/iu.test(source)) return null;
 const start=source.indexOf(evidence), end=start+evidence.length;
 if (start>0 && !/[。！？!?；;，,\n（(：:\s]/u.test(source[start-1])) return null;
 if (end<source.length && !/[。！？!?；;，,\n）)\s]/u.test(source[end])) return null;
 if (!norm(evidence).includes(norm(subject)) || !norm(evidence).includes(norm(value))) return null;
 const a=escapeRx(norm(subject)), b=escapeRx(norm(related)), v=escapeRx(norm(value));
 const clause=norm(evidence).replace(/^[（(\s]+|[。！!）)\s]+$/gu,'');
 if (f.kind==='kinship') {
  if (!related || related.length>60 || norm(subject)===norm(related) || !norm(evidence).includes(norm(related)) || !KINSHIP.test(value)) return null;
  // Reject explicit negations and ambiguous statements rather than inventing polarity.
  if (/(?:不是|並非|并非|不是嗎|不再是|不曾是|沒有|没有|\bnot\b|\bnever\b)/iu.test(evidence)) return null;
  if (!new RegExp(`^(?:${a}(?:就是|確實是|确实是|是)${b}的${v}|${b}的${v}(?:就是|是)${a}|${a} is ${b}['’]s ${v})$`,'iu').test(clause)) return null;
 } else {
  if (!related || related.length>60 || !norm(evidence).includes(norm(related)) || !HISTORY.test(related) || !TIME.test(value)) return null;
  if (/(?:不是|並非|并非|沒有|没有|尚未|還沒|还没|\bnot\b|\bnever\b)/iu.test(evidence)) return null;
  if(!new RegExp(`^(?:${a}(?:已經|已经)?${b}(?:了)?${v}|${a}${v}(?:前)?${b}(?:了)?|${a} ${b} ${v})$`,'iu').test(clause)) return null;
 }
 const identity = f.kind==='kinship' ? [norm(subject),norm(related)].sort() : [norm(subject),norm(related)];
 const factKey = CORE_PREFIX + crypto.createHash('sha256').update(JSON.stringify([f.kind,...identity])).digest('hex').slice(0,32);
 return {factKey, factValue:evidence, storyCore:{kind:f.kind,subject,relatedEntity:related,value}, evidence};
}
// A player edit changes the display text. Do not inject its stale original structured value.
function isOriginalCoreRecord(record, profileId, sessionId, appId) {
 if (!isCoreFact(record) || record.active===false || record.deletedByUser===true || record.sourceRole!=='user' ||
     record.playerProfileId!==profileId || record.coreFactProfile!==profileId || record.sourceSessionId!==sessionId ||
     record.sourceAppId!==appId || !record.sourceMessageId || !/^[a-f0-9]{64}$/i.test(record.sourceHash||'')) return false;
 const verified=validateStoryCoreFact(record,record.evidence);
 return Boolean(verified && verified.factKey===record.factKey && verified.factValue===record.factValue &&
     clean(record.playerNameSnapshot) && record.text===`${record.playerNameSnapshot}：${record.evidence}`);
}
function relevantCoreFacts(items, query, limit=4) {
 const q = norm(query), terms = new Set(buildSearchTerms(q,4096));
 return (Array.isArray(items)?items:[]).filter(x=>isCoreFact(x)&&x.active!==false&&x.scope==='session').map((x,i)=>{
  const v=norm(x.factValue||x.content); const overlap=buildSearchTerms(v,128).filter(t=>terms.has(t)).length;
  return {x,i,score:overlap};
 }).sort((a,b)=>b.score-a.score||a.i-b.i).slice(0,limit).map(a=>a.x);
}
function formatStoryCoreFacts(items, query, budget=760) {
 let out='';
 for(const item of relevantCoreFacts(items,query,4)){
  const value=clean(item.factValue||item.content).replace(/[\r\n]+/g,' ');
  const line=`- ${value}\n`;
  if(!value||out.length+line.length>budget)continue;
  out+=line;
 }
 return out ? '【玩家明確確認的本聊天室核心事實】\n'+out.trimEnd()+'\n只在玩家最新明確更正時更新；不要因臨時角色回覆、猜測或文學摘要改寫。' : '';
}
// Older chapters are context, never confirmed facts. Select complete sentences
// with relevant identity/history signals; do not promote or write legacy data.
function selectHistoricalAnchors(docs, query, {limit=3,budget=800}={}) {
 const queryTerms=new Set(buildSearchTerms(query,4096));
 const queryText=norm(query);
 const rows=[];
 for(const [index,doc] of (docs||[]).entries()){
  const data=typeof doc?.data==='function'?doc.data():doc;
  const text=clean(data?.content);
  if(!text)continue;
  for(const s of text.match(/[^。！？!?；;\n]+[。！？!?；;]?/gu)||[]){
   const sentence=s.trim(); if(sentence.length<12||sentence.length>320)continue;
   const identity=KINSHIP.test(sentence), history=HISTORY.test(sentence)&&TIME.test(sentence);
   if(!identity&&!history)continue;
   const terms=buildSearchTerms(sentence,128), overlap=terms.filter(t=>queryTerms.has(t));
   if(overlap.length<2)continue;
   let namedAnchor=0;
   if(identity)for(const m of sentence.matchAll(new RegExp(KINSHIP.source,'giu'))){
    const following=sentence.slice(m.index+m[0].length).match(/^[\p{Script=Han}]{2,4}(?=[，、。；：！？」）\s]|$)/u)?.[0];
    const preceding=sentence.slice(0,m.index).match(/(?:^|[，、。；：！？」（\s])([\p{Script=Han}]{2,4})$/u)?.[1];
    if([following,preceding].some(v=>v&&queryText.includes(norm(v))))namedAnchor=16;
   }
   const score=overlap.length + (identity?3:0)+(history?3:0)+namedAnchor;
   rows.push({sentence:text.length<=400?text:sentence,score,index,id:doc?.id||data?.id||''});
  }
 }
 rows.sort((a,b)=>b.score-a.score||a.index-b.index);
 const chosen=[],seen=new Set(),seenChapters=new Set();let used=0;
 for(const r of rows){
  if(seen.has(r.sentence)||seenChapters.has(r.index)||used+r.sentence.length+3>budget)continue;
  chosen.push(r);seen.add(r.sentence);seenChapters.add(r.index);used+=r.sentence.length+3;if(chosen.length>=limit)break;
 }
 return chosen;
}
module.exports={CORE_PREFIX, STORY_MODES, isCoreFact, validateStoryCoreFact, relevantCoreFacts, formatStoryCoreFacts, selectHistoricalAnchors, isOriginalCoreRecord};
