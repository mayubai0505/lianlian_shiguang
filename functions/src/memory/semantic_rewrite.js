'use strict';
const crypto=require('node:crypto');
const directive=`【V5 自動記憶語意重構｜所有模式】
- 「與我相關」不是逐字逐句抄寫。memory 必須是可獨立理解、以指定玩家姓名開頭的第三人稱完整敘述；不得以「姓名：原始第一人稱台詞」冒充重構。
- 先確認真正的說話者、行為者、承受者及關係方向，再以明確的完整人物名稱重述每個指涉。memory 禁止殘留我、你、妳、他、她、自己、本人、對方、彼此、雙方、其母等相對人物指稱（其他語言亦同）。即使同一姓名在一句內重複，也不得省略或改用代詞。人物名稱不翻譯，不假設性別。一般角色中的你也可能是 NPC；開放世界不能一律指向主角。
- 親屬稱謂必須明確標出關係所屬者：使用「程安的媽媽」「默語白的哥哥」而非「自己的媽媽」「他的媽媽」「媽媽」「阿姨」。若有已確認的親屬姓名，也可以使用該姓名並保留必要關係資訊。不得為了行文流暢而省略行為者、承受者、關係所屬者。此規則只約束 memory，evidence 仍逐字保留玩家原文。
- 當前人物設定和本輪之前的對話僅供解析明確指涉，不是新記憶證據。只有玩家本輪表達的內容可以保存。若人物、親屬關係或時間地點無法唯一確認，保留無歧義部分；若核心語意仍含混，略過此項。不能只因「阿姨」便認定為某人的媽媽。
- 例：若玩家為默語白，已知「阿姨」指程安的媽媽，原句「我希望程安去上課不然會被阿姨罵」應寫「默語白希望程安去上課，避免程安被程安的媽媽責罵」。錯誤：「默語白希望程安去上課，避免程安被自己的媽媽責罵」「默語白希望程安去上課，避免被媽媽責罵」。不得寫成程安已經翹課、被責罵，或玩家已通知程安。
- 具持續劇情意義的明確意願、提醒、期待及未來安排可以記錄為玩家的意願（important_event.<具體主題slug>，factValue 保留希望／提醒／未完成等狀態）；純當下需求與無意義日常仍不存。願望、假設、預測、承諾、取消及已發生的事不可互換，未結婚不能寫成 relationship.status=已婚。
- evidence 必須仍逐字引用玩家本輪原文（含主語與述語）；不可為了使記憶好看修改 evidence。不同人物的同類事件／偏好應使用不同且穩定的具體主題 slug，不要將不同對象覆蓋成一筆。未確定的人物不得自創姓名。
- 例：「我不喜歡你抽菸」在對象確定為程安時寫「默語白不喜歡程安抽菸」，而非「默語白不抽菸」。
- 記憶是故事紀錄而非所有 NPC 已知情報。保留私下、否定、條件及知情界線；不新增其他記憶分類。
- 輸出前逐項自檢：把 memory 單獨拿出來，每個指涉是否仍能唯一定位？例如「默語白不希望程安的哥哥責罵程安」才合格；若關鍵人物不能確定，略過而非猜測。`;
const clean=(s,n=500)=>String(s??'').trim().slice(0,n);
function roster({main,characters=[],relations=[],background=''}={}) {
 const people=[...(main?[main]:[]),...characters,...relations].filter(x=>x&&clean(x.name,80)).slice(0,36).map(x=>({id:clean(x.id,120),name:clean(x.name,80),relation:clean(x.relationships||x.relationship||x.relation||x.role,350),description:clean(x.background||x.description,350)}));
 return {people,background:clean(background,1800)};
}
function contextBlock(value={}) {return JSON.stringify(roster({characters:Array.isArray(value.people)?value.people.map(p=>({...p,relationship:p.relation})):[],background:value.background})).slice(0,9500);}
function regularHash(m){return crypto.createHash('sha256').update(JSON.stringify([m?.sender||m?.role||'',String(m?.text||m?.content||'')])).digest('hex');}
function renderHistory(m,kind){
 if(kind==='world'){
  if(m.sender==='user')return {role:'user',content:clean(m.text,1800)};
  if(m.sender!=='ai')return null;
  return {role:'assistant',content:(Array.isArray(m.segments)?m.segments:[]).filter(s=>s&&!s.isStatusBar).map(s=>`${s.kind==='npc'?clean(s.name,80)||'未具名NPC':'世界旁白'}：${clean(s.text,1000)}`).join('\n').slice(0,1800)};
 }
 if(m.sender==='user'||m.role==='user')return {role:'user',content:clean(m.text||m.content,1800)};
 if(m.sender==='ai'||m.role==='assistant')return {role:'assistant',content:clean(m.text||m.content,1800)};
 return null;
}
// Only preceding, live messages from this exact room. No future turns or current AI reply.
async function readContext({room,before,kind,hash=regularHash}){
 if(!before)return {history:[],refs:[]};
 const snap=await room.collection('messages').where('timestamp','<',before).orderBy('timestamp','desc').limit(6).get();
 const rows=snap.docs.slice().reverse().map(d=>({doc:d,render:renderHistory(d.data()||{},kind)})).filter(x=>x.render?.content);
 return {history:rows.map(x=>x.render),refs:rows.map(x=>({id:x.doc.id,hash:hash(x.doc.data()||{})}))};
}
function validContextRef(x){return x&&typeof x.id==='string'&&/^[^/\\\s]{1,256}$/u.test(x.id)&&x.id!=='.'&&x.id!=='..'&&typeof x.hash==='string'&&/^[a-f0-9]{64}$/.test(x.hash);}
function contextRefs(data){return Array.isArray(data?.memoryContextRefs)?data.memoryContextRefs.filter(validContextRef).slice(0,6):[];}
async function verifyContext(tx,room,refs,hash=regularHash){
 for(const r of refs){const s=await tx.get(room.collection('messages').doc(r.id));if(!s.exists||hash(s.data()||{})!==r.hash)return false;}
 return true;
}
// Context is only a dependency when the source needs interpretation (including assent).
// Avoid attaching unrelated preceding messages to plainly self-contained facts.
function needsContext(evidence){return /(?:你|妳|他|她|它|我們|我们|阿姨|叔叔|媽媽|妈妈|爸爸|哥哥|姐姐|姊姊|弟弟|妹妹|那個|那个|對方|对方|那天|當時|当时|剛才|刚才|隔天|這件事|这件事|這裡|这里|那裡|那里|昨天|明天|之前|上次|(?:^|\b)(?:you|your|he|she|his|her|they|their|we|our|there|yesterday|tomorrow)\b|^(?:好|嗯|對|对|是|行)$)/iu.test(String(evidence||''));}
function depsFor(evidence,refs){return needsContext(evidence)?refs:[];}
// A conservative format guard, not a semantic entity resolver. Known proper
// names are masked so that names containing a pronoun character remain intact.
// Do not rewrite guessed relationships on the server or mutate raw evidence.
function hasUnresolvedPersonReferences(text,playerName,personContext={}){
 const names=[...new Set([playerName,...(Array.isArray(personContext?.people)?personContext.people.map(p=>p?.name):[])].map(n=>clean(n,200)).filter(Boolean))].sort((a,b)=>b.length-a.length);
 let value=String(text||'').normalize('NFKC');
 for(const name of names){
  const n=name.normalize('NFKC');
  // A bare pronoun is not a reliable name inside a sentence, even if the
  // default player label is a pronoun. The already validated prefix is separate.
  if(/^(?:我|你|妳|他|她|它|自己|對方|对方|媽媽|妈妈|爸爸|阿姨|叔叔|哥哥|姐姐|弟弟|妹妹|I|me|you|he|she|they|mom|dad|mother|father|aunt|uncle)$/iu.test(n))continue;
  value=value.split(n).join('§');
 }
 // Ordinary lexical words are not human pronouns (e.g. 吉他, 其他, 自我介紹).
 const lexical=value.replace(/(?:其他|其它|吉他|自我|忘我|我國|我国|我軍|我军|我方|利他|他鄉|他乡|他日|他年)/gu,'');
 if(/(?:[我你妳他她]|自己|自身|本人|對方|对方|彼此|雙方|双方|兩人|两人|二人|某人|那個人|那个人|這個人|这个人|其(?:父|母|兄|弟|姐|姊|妹|子|女|夫|妻|親|亲|家人|伴侶|伴侣))/u.test(lexical))return true;
 if(/\b(?:I|me|my|mine|myself|we|us|our|ours|ourselves|you|your|yours|yourself|yourselves|he|him|his|himself|she|her|hers|herself|they|them|their|theirs|themselves|each other|one another|the other person)\b/iu.test(lexical))return true;
 // Common subjectless passive forms omit the person experiencing the event.
 if(/(?:避免|以免|免得|否則|否则|不然|以防)\s*被/u.test(value))return true;
 // Detect common unanchored kinship titles. A possessive owner may be a
 // known name or another explicit name in the evidence; semantic grounding
 // stays with the extractor. The guard does not infer any person's identity.
 const kin=/(?:媽媽|妈妈|爸爸|母親|母亲|父親|父亲|阿姨|叔叔|舅舅|姑姑|姨媽|姨妈|哥哥|姐姐|姊姊|弟弟|妹妹|奶奶|爺爺|爷爷|外公|外婆|祖父|祖母|丈夫|妻子|男朋友|女朋友)/gu;
 for(const match of value.matchAll(kin)){
  const before=value.slice(0,match.index);
  if(!/的$/u.test(before)&&!/(?:成為|成为|想當|想当|想做|當上|当上)$/u.test(before))return true;
 }
 // English kinship must also have an explicit possessive owner. Do not
 // conflate a generic title with a named relationship.
 for(const match of value.matchAll(/\b(?:mother|father|mom|mum|dad|aunt|uncle|brother|sister|grandmother|grandfather|husband|wife|boyfriend|girlfriend)\b/giu)){
  if(!/['’]s\s+$/iu.test(value.slice(0,match.index)))return true;
 }
 return false;
}
function validRewrite({memory,evidence,playerName,personContext={}}){
 const name=clean(playerName,200), text=clean(memory,2000), quote=clean(evidence,6000);
 if(!name||!text.startsWith(name)||!quote)return false;
 const rest=text.slice(name.length).trim();
 if(!rest)return false;
 // Reject pasted dialogue after a name label, or obvious first-person clauses.
 const unlabelled=rest.replace(/^[：:「『"“\s]+/u,'');
 if(/^(?:我(?:的|們|们|自己)?|I\b|my\b|we\b|our\b)/iu.test(unlabelled))return false;
 if(/^[：:]/u.test(rest)&&unlabelled.replace(/[」』"”]$/u,'')===quote)return false;
 // A residual addressee is not a standalone memory. Do not try guessing it.
 if(hasUnresolvedPersonReferences(unlabelled,name,personContext))return false;
 return true;
}
function participantNames(text,people=[]){return [...new Set(people.map(p=>clean(p?.name,80)).filter(n=>n.length>=2&&String(text||'').includes(n)))];}
function participantBoost(query,text,people=[]){const names=participantNames(query,people);if(!names.length)return 0;const found=participantNames(text,people);return names.some(n=>found.includes(n))?5:found.length?-3:0;}
module.exports={directive,roster,contextBlock,regularHash,readContext,contextRefs,verifyContext,depsFor,validRewrite,hasUnresolvedPersonReferences,participantBoost};
