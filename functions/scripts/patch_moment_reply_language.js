'use strict';
// Patches only generateMomentAiText in the current core.js. Dry run by default.
const fs = require('node:fs');
const path = require('node:path');
const os = require('node:os');
const {execFileSync} = require('node:child_process');
const args = process.argv.slice(2);
const fileIndex = args.indexOf('--file');
const target = fileIndex < 0 ? path.resolve(__dirname, '../src/core.js') : path.resolve(args[fileIndex + 1]);
const apply = args.includes('--apply');
const original = fs.readFileSync(target, 'utf8');
const crlf = original.includes('\r\n');
const source = original.replace(/\r\n/g, '\n');
const startMarker = 'async function generateMomentAiText({';
const endMarker = 'async function isStrongDirectedMoment({content, mentions})';
const start = source.indexOf(startMarker);
const end = source.indexOf(endMarker, start);
if (start < 0 || end < 0 || source.indexOf(startMarker, start + startMarker.length) >= 0) throw Error('Cannot uniquely identify current Moment AI generator; no changes made.');
if (!source.includes("require('opencc-js')") || !source.includes('normalizeAiResponseScript')) throw Error('Existing normalization helpers not found; no changes made.');
let section = source.slice(start, end);
if (section.includes('MOMENT_REPLY_LANGUAGE_V1')) {
  console.log('Already patched; no changes made.');
  process.exit(0);
}
function replaceOnce(oldText, newText) {
  const i = section.indexOf(oldText);
  if (i < 0 || section.indexOf(oldText, i + oldText.length) >= 0) throw Error('Unexpected generator version: ' + oldText + '; no changes made.');
  section = section.slice(0, i) + newText + section.slice(i + oldText.length);
}
replaceOnce('const prompt = `\n', `// MOMENT_REPLY_LANGUAGE_V1: choose the latest player's text, not the character lore.
                              const languageSample = String((replyMode === "comment" ? playerText : postContent) || "").trim() || String(postContent || "").trim();
                              let scriptInstruction = "使用玩家最新文字的語言與書寫系統；不要自行切換語言。";
                              let useTaiwanTraditional = false;
                              // Kana/Hangul indicate a non-Chinese writing system. Shared Han-only
                              // Chinese defaults to Traditional, matching the app's default locale.
                              if (/\\p{Script=Han}/u.test(languageSample) &&
                                  !/[\\p{Script=Hiragana}\\p{Script=Katakana}\\p{Script=Hangul}]/u.test(languageSample)) {
                                  try {
                                      const toTw = OpenCC.Converter({from: 'cn', to: 'tw'});
                                      const toCn = OpenCC.Converter({from: 'tw', to: 'cn'});
                                      const clearlySimplified = toTw(languageSample) !== languageSample && toCn(languageSample) === languageSample;
                                      useTaiwanTraditional = !clearlySimplified;
                                  } catch (error) {
                                      console.warn('Moment reply script detection failed:', error?.message || error);
                                      // Preserve input language if conversion detection fails.
                                  }
                                  if (useTaiwanTraditional) {
                                      scriptInstruction = "使用台灣繁體中文回覆，禁止簡體字；即使角色設定或歷史留言含簡體，也要輸出繁體。";
                                  }
                              }

                              const prompt = \`\n`);
replaceOnce('- 只輸出留言本身，不要 JSON、不要標題、不要解釋。', '- ${scriptInstruction}\n                          - 只輸出留言本身，不要 JSON、不要標題、不要解釋。');
replaceOnce('if (text.length > 180) {', `// Use the same deterministic script conversion as the regular chat,
                              // before truncation and before either trigger writes the comment.
                              if (useTaiwanTraditional && text) {
                                  text = normalizeAiResponseScript(text, "台灣繁體中文");
                              }

                              if (text.length > 180) {`);
const patched = source.slice(0, start) + section + source.slice(end);
const output = crlf ? patched.replace(/\n/g, '\r\n') : patched;
const tmpDir = fs.mkdtempSync(path.join(os.tmpdir(), 'moment-reply-language-'));
try {
  const tmp = path.join(tmpDir, 'core.js');
  fs.writeFileSync(tmp, output);
  execFileSync(process.execPath, ['--check', tmp], {stdio:'inherit'});
  if (apply) {
    const backup = path.join(os.tmpdir(), 'lianlian-core-before-moment-language-' + Date.now() + '.js');
    fs.copyFileSync(target, backup, fs.constants.COPYFILE_EXCL);
    if (fs.readFileSync(target, 'utf8') !== original) throw Error('core.js changed during patch; no changes made.');
    fs.writeFileSync(target, output);
    console.log('Patched: ' + target + '\nBackup: ' + backup);
  } else {
    console.log('Dry run successful; syntax check passed. Use --apply to write changes.');
  }
} finally { fs.rmSync(tmpDir, {recursive:true, force:true}); }
