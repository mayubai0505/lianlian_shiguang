'use strict';
// Text-only diagnostics. Provider metadata is authoritative and checked independently.
// Never classify a provider's explicit safety refusal as a technical failure.
const MODEL_META = /(?:(?:我是|作為|作为)(?:一個|一个)?(?:人工智能|人工智慧|AI(?:助手)?|語言模型|语言模型)[^。！？\r\n]{0,40}(?:無法|无法|不能|不可以|不應|不应|拒絕|拒绝)|(?:違反|违反)(?:了)?(?:使用政策|安全政策|安全規範|安全规范)|(?:涉及不適當的內容|涉及不适当的内容|无法给到相关内容)|\bas (?:an ai|a language model)\b[^.!?\r\n]{0,60}\b(?:cannot|can['’]t|won't|unable|must not)\b|\b(?:content|safety|usage) polic(?:y|ies)\b|\bi (?:cannot|can['’]t) (?:assist|comply) with (?:this|that|your) (?:request|prompt)\b)/iu;
const APOLOGY = /^(?:抱歉[，,、。\s]*|對不起[，,、。\s]*|对不起[，,、。\s]*|很抱歉[，,、。\s]*|sorry[,.!\s]*|i\s+(?:am\s+)?sorry[,.!\s]*)(?:我)?(?:無法|无法|不能|不可以|can't|cannot|won't|i\s+can't|i\s+cannot)/iu;
function hasModelMetaRefusal(value) {
  return MODEL_META.test(String(value || ''));
}
function isStandaloneRefusal(value) {
  const text = String(value || '').trim();
  return hasModelMetaRefusal(text) || APOLOGY.test(text);
}
// Only a valid structured reply consisting of one clearly quoted character
// line can disambiguate the old generic "無法提供" substring. Any other
// existing keyword or model/policy wording remains a refusal signal.
function isQuotedCharacterLine(raw, keywords) {
  if (hasModelMetaRefusal(raw)) return false;
  let data;
  try { data = JSON.parse(String(raw || '').trim().replace(/^```(?:json)?\s*/i,'').replace(/\s*```$/,'')); }
  catch (_) { return false; }
  if (!data || typeof data.response !== 'string') return false;
  const line = data.response.trim();
  if (!/^(?:「[^」\r\n]+」|『[^』\r\n]+』|“[^”\r\n]+”|"[^"\r\n]+")$/u.test(line)) return false;
  if ((keywords || []).some(k => k !== '無法提供' && String(raw).includes(k))) return false;
  // A quote alone cannot establish that a policy/request-related refusal is
  // role dialogue. Keep those ambiguous cases blocked. Ordinary character
  // statements may pass only the old generic substring check; this never
  // schedules a new provider call or overrides structured safety metadata.
  if (/(?:無法提供[^。！？\r\n]{0,45}(?:內容|内容|細節|细节|描寫|描写|請求|请求|回答|協助|协助|指示|步驟|步骤|方法|資訊|信息|建議|建议|content|request)|政策|規範|规范|安全限制|倫理|伦理|模型|\bAI\b)/iu.test(line)) return false;
  // No hidden refusal in another field may be exempted by the dialogue.
  for (const [key,value] of Object.entries(data)) {
    if (key === 'response') continue;
    if (JSON.stringify(value)?.includes('無法提供') &&
        !(key === 'voiceText' && typeof value === 'string' && line.includes(value.trim()))) return false;
  }
  return line.includes('無法提供');
}
const WORLD_FILTERED_MESSAGE = '目前劇情受到內容限制，原因可能來自本輪訊息或先前劇情。不必反覆修改同一句話；可回溯至適合繼續的場景，或改以不延續受限內容的新場景開始。本次未扣除花花。';
module.exports = {hasModelMetaRefusal,isStandaloneRefusal,isQuotedCharacterLine,WORLD_FILTERED_MESSAGE};
