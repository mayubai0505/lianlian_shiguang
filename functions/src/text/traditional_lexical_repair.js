'use strict';
// Conservative whole phrases only. Do not replace 麵 globally or round-trip
// all traditional text through simplified Chinese (which loses distinctions).
const surfaceWords=['負面','表面','場面','局面','畫面','頁面','界面','版面','封面','書面','字面','層面','面容','面孔','面貌','面頰','面試','面談','面積','面具','面紗'];
const repairs=new Map(surfaceWords.map(word=>[word.replaceAll('面','麵'),word]));
const pattern=new RegExp('(?:' + [...repairs.keys()].sort((a,b)=>b.length-a.length).join('|') + ')(?!包|條|粉|團|糊|皮|餅|線|食|館|攤)','gu');
// LLSG_TRADITIONAL_ACTION_TYPO_V1: action contexts only; never replace 颱 globally.
function repairTraditionalLexemes(text) {
  const value = String(text??'').replace(pattern,word=>repairs.get(word));
  if (value === '颱手') return '抬手';
  return value
    .replace(/(?<![防抗避備迎禦御躲])颱手(?=輕輕|緩緩|慢慢|迅速|小心|摸|撫|拍|握|抓|揉|捏|碰|指向|遮住|擦去|拭去|接過|推開|拉住|按住|攔住)/gu,'抬手')
    .replace(/(他|她|我|你|妳|您|便|就|才|又|再|輕輕|緩緩|慢慢|下意識地)颱手(?=$|[，。！？；：、）\s])/gu,'$1抬手');
}
module.exports={repairTraditionalLexemes};
