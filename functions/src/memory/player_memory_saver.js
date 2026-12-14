'use strict';
const rollback=require('./story_rollback');
const {isDefaultProfile} = require('./default_character');
const {hasBoundUserEvidence} = require('./session_isolation');
const {indexPayload} = require('./search_index');
const {validateStoryCoreFact, STORY_MODES} = require('./story_core_facts');
const subjectGuard = require('./subject_guard');
const semantic = require('./semantic_rewrite');
// V83: original savePlayerMemoryIfNeeded body retained; dependencies are injected.
function createPlayerMemorySaver({extractPlayerMemory, canonicalizeMemoryFactKey, repairMemoryScope, APP_ID, resolveEffectivePlayerProfileId, db, normalizeMemoryFactValue, FieldValue}) {
async function savePlayerMemoryIfNeeded({
  chatMode = "",
  appId,
  userId,
  characterId,
  playerProfileId,
  sessionId,
  userMessage,
  playerName,
  playerLanguage = "",
  recentHistory = [],
  personContext = {},
  assistantMessage = "",
  sourceMessageId = "",
  userMessageId = "",
  sourceTimestamp = null,
  sourceHashes = {},
  storyRollbackRevision=0,
  onScopeSkip,
  abortController,
}) {
  if (!userId || !characterId) {
    console.warn("⚠️ 缺少 userId 或 characterId，略過記憶提取");
    return null;
  }

  // V5.15: Resolve the profile BEFORE extraction. Never let the model or an
  // account nickname replace the selected custom-profile identity.
  const safeAppId = String(appId || APP_ID).trim() || APP_ID;
  const safeSessionId = String(sessionId || '').trim();
  // Unbound legacy requests must not create a memory that cannot be invalidated on deletion.
  if (safeAppId !== APP_ID || !safeSessionId || !hasBoundUserEvidence({userMessageId,sourceHashes,userMessage})) return null;
  const ownerSnapshot = await db.collection('users').doc(userId).get();
  if (!ownerSnapshot.exists) return null;
  const ownerData = ownerSnapshot.data() || {};
  const safeProfileId = await resolveEffectivePlayerProfileId({
    appId: safeAppId, userId, characterId, sessionId: safeSessionId,
    requestedProfileId: playerProfileId, userData: ownerData, requireStableBinding: true,
  });
  // LLSG_PROFILE_BINDING_CONSISTENCY_V1: preserve null return contract for other callers.
  if (!safeProfileId) {
    if (typeof onScopeSkip === 'function') onScopeSkip('MEMORY_PROFILE_BINDING_UNRESOLVED');
    return null;
  }
  const knownProfiles = Array.isArray(ownerData.profiles) ? ownerData.profiles : [];
  const boundProfile = knownProfiles.find(item => item &&
    String(item.id || '').trim() === String(safeProfileId || '').trim());
  const boundName = String(boundProfile?.name || '').trim();
  const isDefault = isDefaultProfile(safeProfileId);
  const canonicalPlayerName = isDefault
    ? String(ownerData.nickname || ownerData.displayName || ownerData.name || '你').trim()
    : boundName;
  if (!canonicalPlayerName || (!isDefault && !boundProfile)) {
    console.warn('MEMORY_PROFILE_NAME_UNRESOLVED_SKIP', {
      profileId: safeProfileId, sessionId: safeSessionId,
      defaultProfile: isDefault,
    });
    return null; // Never write a memory under an unverified custom-profile name.
  }

  const contextRoom = db.collection("artifacts").doc(safeAppId).collection("chat_sessions").doc(safeSessionId);
  let liveContext={history:[],refs:[]};
  try {
    const userSource=await contextRoom.collection("messages").doc(userMessageId).get();
    if(!userSource.exists)return null;
    liveContext=await semantic.readContext({room:contextRoom,before:userSource.data()?.timestamp,kind:"regular"});
  } catch(error) { console.warn("MEMORY_CONTEXT_READ_DEFERRED",error?.code||error?.name); }
  recentHistory=liveContext.history;
  const extracted = await extractPlayerMemory({
    userMessage,
    playerName: canonicalPlayerName,
    playerLanguage,
    chatMode,
    recentHistory, assistantMessage, personContext,
    abortController,
  });

  const items = Array.isArray(extracted.memories) ? extracted.memories.slice(0, 4) : [extracted];
  // A narrow, deterministic fallback for a plainly stated drink preference.
  // It never reads assistantMessage or infers a preference from character dialogue.
  const message = String(userMessage || '').trim();
  const drinkMatch = message.match(/(?:^|[\s（(，。！!\n])我(?:很|非常|超級|超|最)?喜歡喝(?:的)?[：: ]*([^，。！!？?；;\n）)\r]{1,32})/u);
  if (drinkMatch && !items.some(item => item && item.shouldRemember === true &&
      String(item.factKey || '').startsWith('preference.drink.'))) {
    const drink = drinkMatch[1].trim().replace(/(?:喔|啦|呀|啊|欸)$/u, '').trim();
    if (drink && !/^(?:什麼|什么|這個|那个|那個|飲料|饮料)$/u.test(drink)) {
      const evidence = drinkMatch[0].trim().replace(/^[（(，。！!\s]+/u, '');
      items.push({
        shouldRemember: true, memory: `${canonicalPlayerName}喜歡喝${drink}`,
        scope: 'profile', category: 'preference',
        factKey: 'preference.drink.' +
          require('crypto').createHash('sha256').update(drink).digest('hex').slice(0, 12),
        factValue: `喜歡喝${drink}`, confidence: 0.99,
        sourceRole: 'user', evidence,
      });
      console.log('MEMORY_EXPLICIT_DRINK_PREFERENCE_FALLBACK', {
        sessionId: safeSessionId, profileId: safeProfileId,
      });
    }
  }
  const results = [];
  for (const item of (items.length > 4 ? [...items.slice(0, 3), items[items.length - 1]] : items)) {
    const result = await persistMemory(item);
    if (result) results.push(result);
  }
  return results.length ? {
    ...results[0],
    ids: results.map(item => item.id),
    savedCount: results.length,
    scopes: results.map(item => item.scope),
    paths: results.map(item => item.path),
    resolvedProfileId: results[0].resolvedProfileId,
  } : null;

  async function persistMemory(extracted) {
  // Player-facing memory must be anchored in this user's own message.
  if (extracted.sourceRole === 'assistant') return null;
  const sourceRole = 'user';
  const evidenceText = String(extracted.evidence || '').trim();
  const evidenceSource = String(userMessage || '');
  // Old callers retain single-player extraction compatibility; contextual records require quoted evidence.
  const shortConfirmation = sourceRole === 'user' && /^(好|嗯|對|是|行)$/.test(evidenceText) && recentHistory.length > 0;
  if ((assistantMessage || recentHistory.length) &&
      ((!shortConfirmation && evidenceText.length < 2) || !evidenceSource.includes(evidenceText))) return null;
  const confidence = Number(extracted.confidence || 0);
  let memoryText = String(extracted.memory || "").trim();
  let memoryScope = String(extracted.scope || "none").trim().toLowerCase();
  const requestedCore = Boolean(extracted.storyCore) || String(extracted.factKey || '').startsWith('worldline.core');
  const coreFact = requestedCore && STORY_MODES.has(chatMode) && extracted.factKey === 'worldline.core' ? validateStoryCoreFact(extracted, evidenceSource) : null;
  // The legacy HTTP path has no authoritative message ID/hash. Never accept new core facts from it.
  if (requestedCore && (!coreFact || !userMessageId || !sourceHashes.user)) return null;
  const factKey = coreFact?.factKey || canonicalizeMemoryFactKey(extracted.factKey, {
    userMessage: evidenceText || userMessage,
    category: extracted.category,
  });
  const factValue = coreFact?.factValue || String(extracted.factValue || "").trim().slice(0, 240);
  if (!coreFact && !semantic.validRewrite({memory:memoryText,evidence:evidenceText,playerName:canonicalPlayerName,personContext})) return null;
  if (coreFact) memoryText = `${canonicalPlayerName}：${coreFact.evidence}`;

  if (!subjectGuard.validatePlayerSubject({memory:memoryText,evidence:evidenceText,source:evidenceSource,playerName:canonicalPlayerName,factKey,coreFact:Boolean(coreFact),allowShort:shortConfirmation})) {
    console.warn('MEMORY_SUBJECT_EVIDENCE_REJECTED',{factKey});
    return null;
  }

  memoryScope = repairMemoryScope({
    scope: memoryScope,
    shouldRemember: extracted.shouldRemember,
    factKey,
    userMessage: String(userMessage || evidenceText || ""),
  });
  if (["profile", "character", "session"].includes(memoryScope) || /^(relationship\.|worldline\.|important_event\.)/.test(factKey)) memoryScope = "session";

  // Require the resolved profile name as the subject; never prepend it to
  // unchecked model text, which can hide a fabricated third-person subject.
  if (!memoryText.startsWith(canonicalPlayerName)) {
    console.warn('MEMORY_SUBJECT_MISMATCH_REJECTED', {
      profileId: safeProfileId, factKey,
    });
    return null;
  }

  if (!["profile", "character", "session"].includes(memoryScope)) {
    memoryScope = "none";
  }

  // 第一版先採較保守門檻，避免亂存
  if (
    extracted.shouldRemember !== true ||
    confidence < (["immersive", "resonance"].includes(chatMode) ? 0.68 : 0.75) ||
    memoryText.length < 4 ||
    memoryScope === "none" ||
    !factKey
  ) {
    console.log("🧠 本輪沒有需要保存的玩家記憶", {
      shouldRemember: extracted.shouldRemember,
      scope: memoryScope,
      factKey: factKey || null,
      confidence,
    });

    return null;
  }


  const memoriesRef = db.collection("artifacts").doc(safeAppId)
      .collection("chat_sessions").doc(safeSessionId).collection("memories");

  try {
    const crypto = require('crypto');
    let nowSource = sourceTimestamp || FieldValue.serverTimestamp();
    const chosenMessageId = sourceRole === 'user' ? userMessageId : sourceMessageId;
    const evidenceFields = {
      sourceRole, evidence: evidenceText,
      subjectType: coreFact ? 'story_core' : /^(?:relationship\.|important_event\.|worldline\.event\.)/.test(factKey) ? 'session_event' : 'player',
      subjectSchemaVersion: 1,
      sourceMessageId: String(chosenMessageId || ''),
      sourceSessionId: safeSessionId,
      sourceAppId: safeAppId,
      sourceHash: String(sourceHashes[sourceRole] || ''),
      sourceTimestamp: nowSource,
      memoryContextRefs: semantic.depsFor(evidenceSource,liveContext.refs),
      memoryRewriteVersion: 5,
    };
    const storageKey = memoryScope === 'session' ? JSON.stringify([safeProfileId, factKey]) : factKey;
    const primaryRef = memoriesRef.doc('fact_' + crypto.createHash('sha256').update(storageKey).digest('hex').slice(0, 40));
    const millis = value => typeof value?.toMillis === 'function' ? value.toMillis() :
      value instanceof Date ? value.getTime() : typeof value === 'number' ? value : 0;
    return await db.runTransaction(async transaction => {
      const roomRef = db.collection('artifacts').doc(safeAppId).collection('chat_sessions').doc(safeSessionId);
      const [roomNow, ownerNow] = await Promise.all([transaction.get(roomRef), transaction.get(ownerSnapshot.ref)]);
      const room = roomNow.data() || {}, owner = ownerNow.data() || {};
      const mirror = String(room.playerProfileId || '').trim();
      const selected = String(owner.roomProfiles?.[safeSessionId] || '').trim();
      const nowName = isDefault ? String(owner.nickname || owner.displayName || owner.name || '你').trim() :
        String((Array.isArray(owner.profiles) ? owner.profiles : []).find(x => String(x?.id || '').trim() === safeProfileId)?.name || '').trim();
      if (!roomNow.exists || !ownerNow.exists || rollback.revision(room)!==storyRollbackRevision || room.userId !== userId || String(room.characterId || '') !== characterId ||
          !(mirror || selected) || (mirror && mirror !== safeProfileId) || (selected && selected !== safeProfileId) || nowName !== canonicalPlayerName) return null;
      if(userMessageId&&sourceHashes.user){
        const original=await transaction.get(roomRef.collection('messages').doc(userMessageId));
        const raw=original.data()||{};
        if(!original.exists||!(raw.sender==='user'||raw.role==='user')||raw.sender==='ai'||raw.role==='assistant'||String(raw.text||'').trim()!==evidenceSource.trim()||crypto.createHash('sha256').update(String(raw.text||'')).digest('hex')!==sourceHashes.user)return null;
      }
      if(sourceMessageId&&sourceHashes.assistant){
        const original=await transaction.get(roomRef.collection('messages').doc(sourceMessageId));
        if(!original.exists||crypto.createHash('sha256').update(String(original.data()?.text||'')).digest('hex')!==sourceHashes.assistant)return null;
      }
      if (coreFact) {
        const original = await transaction.get(roomRef.collection('messages').doc(userMessageId));
        const raw = original.data() || {};
        const text = String(raw.text || '');
        if (!original.exists || !(raw.sender === 'user' || raw.role === 'user') || raw.sender === 'ai' || raw.role === 'assistant' ||
            crypto.createHash('sha256').update(text).digest('hex') !== sourceHashes.user ||
            text.trim() !== evidenceSource.trim() || !validateStoryCoreFact(extracted,text) || !millis(raw.timestamp)) return null;
        nowSource = raw.timestamp;
        evidenceFields.sourceTimestamp = nowSource;
      }
      if(!await semantic.verifyContext(transaction,roomRef,evidenceFields.memoryContextRefs))return null;
      const exact = await transaction.get(memoriesRef.where('factKey', '==', factKey).limit(100));
      // Compatibility: include older free-key aliases in a recent bounded window.
      const recent = await transaction.get(memoriesRef.orderBy('timestamp', 'desc').limit(60));
      const primarySnapshot = await transaction.get(primaryRef);
      // Do not resurrect a player-deleted fact from a delayed memory job.
      if (primarySnapshot.exists && primarySnapshot.data()?.deletedByUser === true) {
        const deletedAt = millis(primarySnapshot.data().updatedAt || primarySnapshot.data().sourceTimestamp);
        if (!millis(nowSource) || !deletedAt || millis(nowSource) <= deletedAt) return null;
      }
      if (coreFact && primarySnapshot.exists) {
        const previous = primarySnapshot.data() || {};
        // A background replay must not restore a user-deleted or user-edited memory.
        if (previous.deletedByUser === true || (previous.storyCore && previous.text !== `${previous.playerNameSnapshot}：${previous.evidence}`)) {
          if (!millis(nowSource) || millis(nowSource) <= millis(previous.updatedAt || previous.sourceTimestamp)) return null;
        }
        if (millis(previous.sourceTimestamp) > millis(nowSource)) return null;
      }
      const byId = new Map([...exact.docs, ...recent.docs].map(doc => [doc.id, doc]));
      if (primarySnapshot.exists) byId.set(primarySnapshot.id, primarySnapshot);
      const conflicts = [...byId.values()].filter(doc => doc.data()?.active !== false &&
         (memoryScope !== 'session' || String(doc.data()?.playerProfileId || '') === safeProfileId) &&
        canonicalizeMemoryFactKey(doc.data()?.factKey, {category: doc.data()?.category}) === factKey);
      const latest = conflicts.sort((a,b) => millis(b.data()?.sourceTimestamp || b.data()?.timestamp) - millis(a.data()?.sourceTimestamp || a.data()?.timestamp))[0];
      if (latest && millis(nowSource) && millis(latest.data()?.sourceTimestamp || latest.data()?.timestamp) > millis(nowSource)) return null;
      const old = latest?.data() || {};
      const same = latest && normalizeMemoryFactValue(old.factValue) === normalizeMemoryFactValue(factValue);
      transaction.set(primaryRef, {
        text: memoryText.slice(0, 900), scope: memoryScope,
        playerProfileId: safeProfileId, playerNameSnapshot: canonicalPlayerName, characterId, sessionId: safeSessionId || null,
        category: extracted.category || 'personal', factKey, factValue: factValue || null,
        ...(coreFact ? {storyCore:coreFact.storyCore,coreFactProfile:safeProfileId} : {}),
        confidence, source: 'auto', sourceMessage: String(userMessage || '').slice(0, 500),
        isFavorite: old.isFavorite === true, important: /^(relationship\.|worldline\.|important_event\.)/.test(factKey),
        active: true, ...evidenceFields,
        ...indexPayload({text:memoryText.slice(0,900), factKey, factValue, evidence:evidenceText, active:true}),
        supersedes: conflicts.filter(doc => doc.id !== primaryRef.id).map(doc => doc.id),
        timestamp: FieldValue.serverTimestamp(), updatedAt: FieldValue.serverTimestamp(),
      });
      for (const doc of conflicts) if(doc.id !== primaryRef.id) transaction.set(doc.ref, {
        active: false, retrievalTerms: [], searchIndexVersion: 1,
        supersededBy: primaryRef.id, supersededAt: FieldValue.serverTimestamp(),
      }, {merge:true});
      return {
        id: primaryRef.id, ...extracted, scope: memoryScope,
        resolvedProfileId: safeProfileId,
        path: primaryRef.path,
        refreshed: Boolean(same),
      };
    });

  } catch (error) {
    console.error("⚠️ 儲存玩家記憶失敗：", error);
    throw error;
  }
  }
}
return savePlayerMemoryIfNeeded;
}
module.exports = {createPlayerMemorySaver};
