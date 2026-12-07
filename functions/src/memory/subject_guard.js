'use strict';
// The player memory collection is not a character biography. A source speaker
// and a fact owner are different concepts. Reject ambiguous personal facts;
// preserve shared events and separately validated story-core records.
const normalize=s=>String(s??'').normalize('NFKC').trim();
const ownKeys=/^(?:identity\.|preference\.|habit\.|trait\.|worldline\.(?:identity$|pregnancy_status$|preference\.)|interaction\.)/u;
const selfStart=/^(?:我(?:自己|本人|的|們|们)?|本人|I\b|my\b|me\b|we\b|our\b)/iu;
const selfPlural=/^(?:我們|我们|we\b|our\b)/iu;
const reporting=/^(?:我(?:聽說|听说|記得|记得|看到|看見|看见|發現|发现|知道|認為|认为|覺得|觉得|猜|想起|問|问|說|说)|I\s+(?:heard|saw|noticed|remember|think|know|said|asked)\b)/iu;
const otherBody=/(?:你|妳|他|她|它|對方|对方)(?:的|身上|手臂|背上|肩上|胸口|腰上|腿上)|\b(?:your|his|her|their)\s+(?:tattoo|scar|body|arm|back|skin)\b/iu;
const bodyFact=/(?:刺青|紋身|纹身|疤痕|傷疤|伤疤|胎記|胎记|\b(?:tattoos?|scars?|birthmarks?)\b)/iu;
const ownBody=/^(?:我(?:自己|本人)?(?:的)?(?:身上|手臂|手上|左手|右手|背上|肩上|胸口|腰上|腿上|皮膚|皮肤|有|沒|没|没有|沒有|刺青|紋身|纹身|疤痕|傷疤|伤疤|胎記|胎记)|my\s+(?:tattoo|scar|birthmark|body|arm|back|skin)\b|I\s+(?:have|do not have|don't have)\b)/iu;
const directPreference=/^(?:我(?:自己|本人)?(?:一直|真的|其實|其实|現在|现在|平常|本來|本来|非常|很|超級|超级|超|最|比較|比较|完全|從來|从来|並不|并不|也|就|只|一向|不再|再也|特別|特别|更|還是|还是|都|每次|通常|偏偏|不太|有點|有点|好|其實|其实)*\s*(?:喜歡|喜欢|愛|爱|討厭|讨厌|不喜歡|不喜欢|不愛|不爱|不吃|不喝|怕|偏好|對|对|吃|喝)|I\s+(?:(?:really|always|never|now|usually|also|just|most)\s+)*(?:like|love|prefer|hate|dislike|enjoy|avoid|eat|drink|am allergic|don't (?:like|eat|drink))\b)/iu;
function validatePlayerSubject({memory,evidence,source,playerName,factKey,coreFact=false,allowShort=false}){
 const text=normalize(memory), quote=normalize(evidence), original=normalize(source), name=normalize(playerName), key=String(factKey||'');
 if(!name||!text.startsWith(name)||!quote||!original.includes(quote))return false;
 if(coreFact)return true; // server validated named third-party relation/history; not a player attribute.
 if(!ownKeys.test(key))return true; // existing shared/session event evidence rules remain in force.
 if(allowShort&&/^(?:好|嗯|對|对|是|行|yes|okay|ok)$/iu.test(quote))return false; // no personal ownership from bare assent.
 // Do not allow the extractor to clip a subject out of its source clause.
 // Check the full enclosing clause for each occurrence, not only a chosen noun.
 const clauses=original.split(/[。！？!?；;\n，,（）()]/u).map(s=>s.trim()).filter(Boolean);
 const matches=clauses.filter(c=>c.includes(quote)||quote.includes(c)&&c.length>=2);
 if(!matches.length)return false;
 // First-person personal facts are conservative; unknown languages retain the
 // existing evidence validation, but explicit Chinese/English other-person facts do not.
 const applicable=(/[\u3400-\u9fff]/u.test(original)&&!/[\u3040-\u30ff\uac00-\ud7af]/u.test(original))||/\b(?:I|my|me|you|your|he|she|his|her|they|their)\b/iu.test(original);
 if(!applicable)return true;
 return matches.some(clause=>{
   const own=selfStart.test(clause)||clause.startsWith(name);
   if(!own||selfPlural.test(clause)||reporting.test(clause))return false;
   if(bodyFact.test(text+' '+quote)){
     const nameRest=clause.startsWith(name)?clause.slice(name.length):'';
     if((!ownBody.test(clause)&&!ownBody.test('我'+nameRest))||otherBody.test(clause))return false;
   }
   if(/^preference\./u.test(key)&&!directPreference.test(clause)&&!(clause.startsWith(name)&&directPreference.test('我'+clause.slice(name.length))))return false;
   // A player's stated preference may legitimately involve another person
   // (e.g. 我喜歡你做的蛋糕); possessive/body facts are treated more strictly above.
   return true;
 });
}
const directive='【記憶人物歸屬】每一項事實都寫明真正主語（玩家、具名角色、NPC 或共同當事人）及完整述語；禁止只有物品名或省略主語。說話者不等於事實擁有者：角色的刺青、傷疤、偏好、身世不可轉移給玩家，反之亦然。第一、二人稱須按當時發言者解析；無法確認主語則不採用該事實，不得補造。既有記憶若主語不明或與最新明確設定衝突，勿將其當作任何人的個人特徵。';
function readableAutoRecord(record){
 if(record?.source!=='auto'||record.lockedByUser===true||record.editedByUser===true||record.isEdited===true||record.storyCore)return true;
 const key=String(record.factKey||'');
 if(!ownKeys.test(key)||!record.evidence||!record.sourceMessage||!record.playerNameSnapshot)return true;
 // Limit legacy suppression to explicit misattributed personal body facts.
 // No bulk rewrite/deletion or guessing based on incomplete old provenance.
 if(!bodyFact.test(String(record.text||record.content||'')+' '+record.evidence)||!normalize(record.sourceMessage).includes(normalize(record.evidence)))return true;
 // Require the old source to explicitly point to somebody else, not merely
 // an unfamiliar writing style or truncated evidence.
 if(!otherBody.test(record.sourceMessage)&&!/(?:我的(?:朋友|伴侶|哥哥|妹妹|姐姐|弟弟|男朋友|女朋友)|我(?:看到|看見|發現|知道))/u.test(record.sourceMessage))return true;
 return validatePlayerSubject({memory:record.text||record.content,evidence:record.evidence,source:record.sourceMessage,playerName:record.playerNameSnapshot,factKey:key});
}
module.exports={validatePlayerSubject,readableAutoRecord,directive};
