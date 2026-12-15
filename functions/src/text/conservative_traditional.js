'use strict';
const OpenCC=require('opencc-js');
const convert=OpenCC.Converter({from:'cn',to:'tw'});
// Big5 is a conservative positive signal, not a complete Traditional lexicon.
// Ambiguous glyphs should not be normalized merely because OpenCC has a variant.
let traditionalSet;
function knownTraditional(){
 if(traditionalSet)return traditionalSet;
 const set=new Set();
 let decoder;
 try{decoder=new TextDecoder('big5',{fatal:true});}catch(_){return null;}
 for(let hi=0x81;hi<=0xfe;hi++)for(let lo=0x40;lo<=0xfe;lo++){
  if(lo>0x7e&&lo<0xa1)continue;
  try{const ch=decoder.decode(Uint8Array.of(hi,lo));if([...ch].length===1&&/\p{Script=Han}/u.test(ch))set.add(ch);}catch(_){}
 }
 traditionalSet=set;return set;
}
const singleCache=new Map();
function single(ch){if(!singleCache.has(ch)){if(singleCache.size>=4096)singleCache.clear();singleCache.set(ch,convert(ch));}return singleCache.get(ch);}
function conservativeTraditional(text){
 const original=String(text??'');
 // Do not touch URLs, code spans or non-Han characters. Keep phrase context
 // within Chinese runs. A length-changing conversion has no reliable alignment.
 return original.replace(/https?:\/\/[^\s<>]+|`[^`]*`|\p{Script=Han}+/gu,run=>{
  if(!/^\p{Script=Han}+$/u.test(run))return run;
  const proposed=convert(run);if(proposed===run)return run;
  const src=[...run],dst=[...proposed];if(src.length!==dst.length)return run;
  const known=knownTraditional();if(!known)return run;
  const strong=src.map((ch,i)=>ch!==dst[i]&&!known.has(ch));
  return src.map((ch,i)=>{
   if(ch===dst[i]||strong[i])return dst[i];
   // A contextual phrase can disambiguate a shared glyph when nearby text
   // actually contains a simplified-only conversion. Otherwise preserve it.
   const near=strong.slice(Math.max(0,i-2),i+3).some(Boolean);
   return near&&dst[i]!==single(ch)?dst[i]:ch;
  }).join('');
 });
}
const NATURAL_LANGUAGE_DIRECTIVE='【自然語言品質】使用符合角色身分、時代、地區和情境的自然語句，優先採用常用而精確的搭配；聲響、觸感、動作和物理現象須符合實際情境，不硬造陌生詞、不為華麗而堆疊詞藻。保留正確的既有字形、角色口吻、專名、創作者格式和必要外語。不要用異體字機械改寫本來正確的文字；除非角色設定或玩家明確要求，不混用簡繁。';
module.exports={conservativeTraditional,NATURAL_LANGUAGE_DIRECTIVE};
