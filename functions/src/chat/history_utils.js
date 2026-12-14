'use strict';
// Preserve both scene setup and the latest consequence of a long committed
// message, within the caller's existing UTF-16 character budget. No inference.
function clipStoryHistory(value, maxLength) {
    const text = String(value ?? '');
    const max = Math.max(0, Math.floor(Number(maxLength) || 0));
    if (text.length <= max) return text;
    if (max < 8) return text.slice(0, max).replace(/[\uD800-\uDBFF]$/u, '');
    const marker = '\n……\n';
    const headLimit = Math.floor((max - marker.length) / 2);
    const tailLimit = max - marker.length - headLimit;
    // Do not split a supplementary character at either cut boundary.
    const head = text.slice(0, headLimit).replace(/[\uD800-\uDBFF]$/u, '').trimEnd();
    const tail = text.slice(-tailLimit).replace(/^[\uDC00-\uDFFF]/u, '').trimStart();
    return head + marker + tail;
}
const STORY_STATE_DIRECTIVE = '【劇情狀態延續】區分已完成、尚未完成、假設及歷史回憶。人物位置、物品持有人／位置、服裝、傷勢、承諾與其他可變狀態，以同一世界線最新明確且有效的事件為準。物品已帶走、交付、消耗或丟失，不得無新事件又出現在原處；舊摘要只是歷史，不可覆蓋後續變動。省略標記表示前文不完整，不表示狀態回復；無法確認時避開未確認細節，不代替玩家決定，也不讓角色知道未曾得知的事。';
// Chat message / history formatting helpers. Extracted without changing the existing logic.
function createHistoryUtils({fixMojibake}) {
function limitPromptText(
                              text,
                              maxLength,
                              preserveTail = false,
                              balancedStory = false
                          ) {
                              if (!text || typeof text !== "string") return "";

                              const cleaned = fixMojibake(text)
                                  .replace(/�/g, "")
                                  .trim();

                              if (cleaned.length <= maxLength) {
                                  return cleaned;
                              }

                              if (balancedStory) return clipStoryHistory(cleaned, maxLength);

                              // 劇情／沉浸的 AI 歷史：
                              // 保留前段正文，也保留尾端狀態欄。
                              if (preserveTail) {
                                  const tailLength = Math.min(
                                      350,
                                      Math.floor(maxLength * 0.6)
                                  );

                                  const headLength =
                                      maxLength - tailLength - 4;

                                  const head = cleaned
                                      .slice(0, headLength)
                                      .trim();

                                  const tail = cleaned
                                      .slice(-tailLength)
                                      .trim();

                                  return `${head}\n……\n${tail}`;
                              }

                              const suffix = "……";

                              return cleaned
                                  .slice(0, maxLength - suffix.length)
                                  .trim() + suffix;
                          }
function normalizeDailyAssistantHistory(content) {
                                      let text = String(content || "").trim();

                                      text = text.replace(
                                          /（([^（）]+)）\s*([^「\n][^\n]*)/g,
                                          (match, action, dialogue) => {
                                              const cleanDialogue = String(dialogue || "").trim();

                                              if (!cleanDialogue) {
                                                  return `（${action}）`;
                                              }

                                              return `（${action}）\n\n「${cleanDialogue}」`;
                                          }
                                      );

                                      return text;
                                  }
function duplicateReplyFingerprint(value) {
                                      return String(value || "")
                                          .replace(
                                              /^\s*時間\s*[：:][^\r\n]*\r?\n\s*地點\s*[：:][^\r\n]*\r?\n?/i,
                                              ""
                                          )
                                          .replace(/\s+/g, "")
                                          .trim()
                                          .slice(0, 360);
                                  }
return {limitPromptText, normalizeDailyAssistantHistory, duplicateReplyFingerprint};
}
module.exports = {createHistoryUtils, clipStoryHistory, STORY_STATE_DIRECTIVE};
