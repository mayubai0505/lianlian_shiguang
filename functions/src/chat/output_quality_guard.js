'use strict';

// Regular character-chat final-output guard. No model calls, no Firestore writes.
// Conservative by design: real English names, dialogue, and creator status are preserved.
function inspectAndCleanRegularReply(text, language) {
  let output = String(text ?? '');
  const stats = {removedRepeatedParagraphs:0, collapsedLatinStutters:0, suspiciousLatinRuns:0};
  const isTw = /(?:台灣繁體|臺灣繁體|繁體中文|zh[_-]hant|zh[_-]tw)/iu.test(String(language || '')) &&
    !/(?:簡體|zh[_-]hans|zh[_-]cn)/iu.test(String(language || ''));
  if (!isTw || output.length === 0) return {text:output, stats};

  // Only remove word-for-word repeated *long* standalone narrative paragraphs.
  // Never deduplicate short quotations, song-like refrains, headings, or emoji status rows.
  const blocks = output.split(/(\r?\n\s*\r?\n)/u);
  const seen = new Set();
  for (let i=0;i<blocks.length;i+=2) {
    const part = blocks[i];
    const value = part.trim().replace(/\s+/gu,' ');
    const han = (value.match(/\p{Script=Han}/gu)||[]).length;
    const isFooter = /^(?:[\p{Extended_Pictographic}\uFE0F]|(?:時間|地點|日期|狀態)\s*[：:])/u.test(value);
    if (han >= 85 && value.length >= 110 && !isFooter && seen.has(value)) {
      blocks[i] = '';
      if (i > 0 && /^\s*$/.test(blocks[i-1])) blocks[i-1] = '';
      stats.removedRepeatedParagraphs++;
    } else if (han >= 85 && value.length >= 110 && !isFooter) {
      seen.add(value);
    }
  }
  output = blocks.join('').replace(/\n{3,}/gu,'\n\n');

  // A 3+ repetition of the same 4+-letter ASCII word is a high-confidence
  // generation stutter; do not modify ordinary 2-word repetition ('no no'),
  // English names, technical strings or other locales. Leave a single token.
  output = output.replace(/(?<![A-Za-z0-9_])([A-Za-z]{4,})(?:[ \t]+\1){2,}(?![A-Za-z0-9_])/giu,
    (match, word) => { stats.collapsedLatinStutters++; return word; });

  // Observation only: counts English runs interleaved with Han characters.
  // Do not guess which words are mistakes; this needs a real player example.
  const interleaved = output.match(/[\p{Script=Han}][ \t]*[A-Za-z]{3,}(?:[ \t]+[A-Za-z]{3,}){0,3}[ \t]*[\p{Script=Han}]/gu) || [];
  stats.suspiciousLatinRuns = Math.min(interleaved.length, 99);
  return {text:output,stats};
}
const {intentionalRepeat, meaningful, casualKey} = require('./reply_duplicates');
// Exact adjacent duplicates only. Preserve punctuation, quotes and ordinary
// short repetition. Never delete a historical phrase from a new reply.
function cleanCasualRepeatedSentences(value, message = '') {
  let text = String(value ?? '');
  let removed = 0;
  if (intentionalRepeat(message)) return {text, removed};
  // Identical standalone lines (including fully quoted dialogue/action lines).
  const lines = text.split('\n');
  let last = '';
  const kept = [];
  for (const line of lines) {
    const trimmed = line.trim();
    if (!trimmed) { kept.push(line); continue; }
    const key = casualKey(trimmed);
    if (!/^(?:時間|地點|日期|狀態)\s*[：:]/u.test(trimmed) && meaningful(key) && trimmed === last) {
      removed++; continue;
    }
    kept.push(line); last = trimmed;
  }
  text = kept.join('\n');
  // Same sentence directly repeated in one line; exclude quotation/action
  // delimiters from the captured sentence so surrounding formatting survives.
  text = text.replace(/([^\n。！？!?；;「」『』（）()]{10,160}[。！？!?；;])(?:[ \t]*\1)+/gu,
    (match, sentence) => {
      if (!meaningful(casualKey(sentence))) return match;
      removed++; return sentence;
    });
  return {text:removed ? text.replace(/\n{3,}/gu,'\n\n').trim() : text, removed};
}
// Only repair unmistakable English adverbs attached to the Chinese particle 地.
// Unknown tokens, direct dialogue, creator footers and explicitly requested
// bilingual output must remain intact. No provider request is made here.
const NARRATIVE_ADVERBS = Object.freeze({
  gently:'輕柔', softly:'輕輕', slowly:'緩慢', quietly:'輕聲',
  carefully:'小心', silently:'默默', slightly:'微微', suddenly:'突然',
  quickly:'迅速', reluctantly:'不情願', awkwardly:'尷尬', hesitantly:'猶豫',
  tenderly:'溫柔', calmly:'平靜', nervously:'緊張', firmly:'堅定',
  naturally:'自然', instinctively:'本能', unconsciously:'下意識',
});
const EXPLICIT_FOREIGN_LANGUAGE = /(?:英文|英語|英语|英日|中英|雙語|双语|外語|外语|翻譯|翻译|日文|日語|韓文|韓語|English|bilingual|translate|Japanese|Korean)/iu;
function repairRegularLanguage(text, language, options = {}) {
  const original = String(text ?? '');
  const stats = {repairedAdverbs:0, englishNarrativeLines:0};
  const isTw = /(?:台灣繁體|臺灣繁體|繁體中文|zh[_-]hant|zh[_-]tw)/iu.test(String(language || '')) &&
    !/(?:簡體|zh[_-]hans|zh[_-]cn)/iu.test(String(language || ''));
  if (!isTw || options.preserveEnglish || EXPLICIT_FOREIGN_LANGUAGE.test(String(options.intent || ''))) return {text:original, stats};
  const body = options.body == null ? original : String(options.body);
  // bodyOnly() must identify an exact prefix. On ambiguous layouts, do nothing.
  if (!original.startsWith(body) || !body.trim()) return {text:original, stats};
  const protectedWords = new Set((String(options.protectedText || '').match(/[A-Za-z]+/gu) || []).map(w => w.toLowerCase()));
  let inFence = false;
  // Track multi-line quoted dialogue. Preserve any unclosed quote to the end.
  let quoteEnd = '';
  const quotes = {'「':'」','『':'』','“':'”','"':'"','‘':'’'};
  const pattern = /([\p{Script=Han}（(，、；：。！？])[ \t]*([a-z]+)[ \t]*地(?=[ \t]*\p{Script=Han})/gu;
  const repair = segment => segment.replace(pattern, (all, lead, word) => {
    if (!Object.hasOwn(NARRATIVE_ADVERBS, word) || protectedWords.has(word)) return all;
    stats.repairedAdverbs++;
    return lead + NARRATIVE_ADVERBS[word] + '地';
  });
  const lines = body.split(/(\r?\n)/u).map(line => {
    if (/^\s*(?:```|~~~)/u.test(line)) { inFence = !inFence; return line; }
    if (inFence || /^\s*(?:[-*]\s+)?(?:[\p{Extended_Pictographic}\uFE0F]|[\p{Script=Han}A-Za-z][\p{Script=Han}A-Za-z\s]{0,18}\s*[:：])/u.test(line) || /`|https?:\/\//iu.test(line)) return line;
    // A wholly English-looking narration line is diagnostic only: translating
    // arbitrary prose locally is unsafe, and may change character intent.
    const wasInQuote = !!quoteEnd;
    let segment = '', output = '';
    let sawQuote = wasInQuote;
    for (const ch of line) {
      if (quoteEnd) {
        output += ch;
        if (ch === quoteEnd) quoteEnd = '';
      } else if (Object.hasOwn(quotes,ch)) {
        output += repair(segment) + ch;
        segment = ''; quoteEnd = quotes[ch]; sawQuote = true;
      } else segment += ch;
    }
    output += repair(segment);
    if (!sawQuote && !/\p{Script=Han}/u.test(line) && (line.match(/\b[A-Za-z]{2,}\b/gu)||[]).length >= 8) stats.englishNarrativeLines++;
    return output;
  });
  return {text:lines.join('') + original.slice(body.length), stats};
}
module.exports = {inspectAndCleanRegularReply, cleanCasualRepeatedSentences, repairRegularLanguage};
