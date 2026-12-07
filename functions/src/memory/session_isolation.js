'use strict';
// Stage 1: automatic story memories are never shared across room or persona.
const clean = v => String(v ?? '').trim();
function sessionRecordAllowed(data, {appId, sessionId, profileId, characterId} = {}) {
  if (!data || !clean(appId) || !clean(sessionId) || !clean(profileId) || !clean(characterId) || clean(profileId) === '__unresolved__') return false;
  if (data.active === false || data.deletedByUser === true || clean(data.playerProfileId) !== clean(profileId)) return false;
  if (data.sessionId && clean(data.sessionId) !== clean(sessionId)) return false;
  if (data.characterId && clean(data.characterId) !== clean(characterId)) return false;
  if (data.sourceSessionId && clean(data.sourceSessionId) !== clean(sessionId)) return false;
  if (data.sourceAppId && clean(data.sourceAppId) !== clean(appId)) return false;
  if (data.sourceMessageId && (!data.sourceSessionId || !data.sourceAppId)) return false;
  return true;
}
function hasBoundUserEvidence({userMessageId, sourceHashes, userMessage}) {
  if (!clean(userMessageId) || !/^[a-f0-9]{64}$/.test(clean(sourceHashes?.user)) || !clean(userMessage)) return false;
  return true;
}
module.exports={sessionRecordAllowed,hasBoundUserEvidence};
