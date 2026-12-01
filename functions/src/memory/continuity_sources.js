'use strict';
const crypto = require('crypto');
// System markers are not spoken story events, even when saved with sender=ai.
function renderStoryMessage(doc) {
  const m = doc.data() || {};
  if (m.type === 'callEnded') return {role:'', text:''};
  const role = m.sender === 'user' ? 'user' : m.sender === 'ai' ? 'assistant' : '';
  return {role, text: role ? String(m.text || '').trim().slice(0,6000) : ''};
}
// Only filter evidence in this exact room while replacing a response.
// Legacy clients lack the target ID; match an exact source hash when possible.
function withoutReplacedReplyMemories(items, {sessionId, targetId='', originalText=''}={}) {
  const room = String(sessionId || '').trim();
  const target = String(targetId || '').trim();
  const original = typeof originalText === 'string' ? originalText.trim() : '';
  const hash = original ? crypto.createHash('sha256').update(original).digest('hex') : '';
  if (!room || (!target && !hash)) return items;
  return items.filter(item => {
    if (item.sourceSessionId !== room || !item.sourceMessageId) return true;
    return target ? item.sourceMessageId !== target : item.sourceRole !== 'assistant' || !hash || item.sourceHash !== hash;
  });
}
module.exports = {renderStoryMessage, withoutReplacedReplyMemories};
