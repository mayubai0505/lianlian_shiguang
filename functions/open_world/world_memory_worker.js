'use strict';
const rollback=require('../src/memory/story_rollback');

// World-only memory jobs. No changes to the existing single-character RAG collections.
const {createMemoryScopeTools} = require('../src/memory/scope');
const backfill = require('../src/memory/summary_backfill');
const subjectGuard = require('../src/memory/subject_guard');
const semantic = require('../src/memory/semantic_rewrite');
const {indexPayload}=require('../src/memory/search_index');
const {resolveWorldPlayerIdentity}=require('./world_player_identity');
const summaryPolicy=require('../src/memory/summary_runtime_policy');
const {mayFallbackProvider}=require('../src/ai/provider_failure_policy');
const editGuard=require('../src/memory/summary_edit_guard');
const {sourceFingerprint}=require('./memory_continuity');
const {worldProfileRevision, worldProfileAllowsSource}=require('./profile_memory_guard');

const EMBEDDING_MODEL = 'gemini-embedding-001';
const EMBEDDING_VERSION = 'gemini-embedding-001:768:v1';
const EMBEDDING_DIMS = 768;
const TOPICS = /(?:喜歡|最愛|討厭|不喜歡|不吃|不喝|每天|習慣|固定|我是|我的生日|我怕|我有養|我的職業|叫我|不要叫我|我們結婚|我們分手|我懷孕|我住在)/u;

function createWorldMemoryTools({db, APP_ID, crypto, FieldValue, logger, callAiWithRetry, normalizeAiResponseScript, geminiApiKey, HttpsError}) {
  const {canonicalizeMemoryFactKey, repairMemoryScope} = createMemoryScopeTools({db, APP_ID});

  async function embedding(text, taskType) {
    const value = String(text || '').trim().slice(0,1500);
    if (!value || !geminiApiKey.value()) return null;
    const abort = new AbortController();
    const timer = setTimeout(() => abort.abort(), 8500);
    try {
      const response = await fetch(`https://generativelanguage.googleapis.com/v1beta/models/${EMBEDDING_MODEL}:embedContent`, {
        method:'POST', signal:abort.signal,
        headers:{'Content-Type':'application/json', 'x-goog-api-key':geminiApiKey.value()},
        body:JSON.stringify({model:`models/${EMBEDDING_MODEL}`,content:{parts:[{text:value}]},taskType,outputDimensionality:EMBEDDING_DIMS}),
      });
      if (!response.ok) return null;
      const values = (await response.json())?.embedding?.values;
      if (!Array.isArray(values) || values.length !== EMBEDDING_DIMS || !values.every(Number.isFinite)) return null;
      const length = Math.hypot(...values);
      return length > 0 ? values.map(x => Number((x/length).toFixed(6))) : null;
    } catch (_) {return null;}
    finally {clearTimeout(timer);}
  }

  // World-only extractor. Never modifies the general-character memory extractor.
  // A compact prompt and larger output budget avoid the prior 400-token JSON truncation.
  async function extractWorldMemory({userMessage,playerName,personContext={},recentHistory=[]}) {
    const prompt = [
      '你是《戀戀拾光》世界觀聊天室的玩家長期記憶提取器。只輸出一個合法 JSON object，不要 Markdown。',
      '只提取玩家本人最新一句話支持的事實或明確重要意願；人物設定與前文僅供解析本輪已出現的指涉。NPC 台詞、旁白、內心猜測不得當成玩家的個人事實。',
      subjectGuard.directive,
      semantic.directive,
      'evidence 必須逐字引用最新玩家訊息，包含事實主語和述語；不可將第二人稱或 NPC 特徵存為玩家屬性。',
      '明確、可持續的玩家偏好、禁忌、習慣、稱呼、身份、人物關係或世界線重大事件，應該記住。',
      '【世界線具體互動】玩家明確敘述自己已經完成、且對往後情節有可辨識影響的行動，也屬值得記住的世界線事件。例如玩家曾親自教大廚「甕中藏冰」的方法、將獨特配方交給某人、與某 NPC 私下約定重要事情；即使只發生一次，也不要因為不是長期習慣就一律排除。',
      '但「我想教他」「也許可以製冰」「假裝已教過」不是已完成事件；一般吃飯、走路、說笑、短暫情緒或沒有後續意義的日常操作，仍不必記住。只有最新玩家訊息本身明確支持的事才能入選，不可從 NPC 回覆或先前背景補出缺失的事實；V5 允許以已確認的設定及前文解析本輪已存在的稱謂指涉。',
      '【人物與知情界線】若記錄玩家與特定 NPC 的私下教學、交談或約定，記憶文字要寫明實際當事人及「私下」性質（僅原文明確表示時）；絕不可寫成其他未在場 NPC 已知曉、已參與或已獲轉告。世界記憶是玩家故事紀錄，不等於所有 NPC 的共同知識。',
      '例如「我一直很喜歡吃巧克力蛋糕」應該記住；「這塊巧克力很好吃」若僅指眼前食物則不記住。',
      '角色扮演情境中的事實只適用本世界聊天室；不要當成玩家在真實生活中的全域資訊。',
      '臨時動作、當下想法、推測、玩笑、單次感受及普通劇情台詞不記住；V5 明確且具有持續劇情意義的意願不受此排除，但不得寫成既成事實；但明確完成且有持續劇情意義的單次事件不適用這項排除。',
      '記憶要用提供的玩家名稱作主詞，不能擅自推斷。最多一項。若有多個可記事件，優先選擇對後續劇情影響最大、人物與行為最明確的事件。',
      '【已入選記憶的細節保真】不改變上述是否值得記住的判斷；只有 shouldRemember=true 時，memory 才須保留玩家原文明確說出的事件主體、當時地點、當時時間及關鍵物品／行為（若有）。例如「我在育幼院吃草莓蛋糕」若判定值得記住，應記「玩家名稱曾在育幼院吃草莓蛋糕」，不得省略「育幼院」或改成「教室」。',
      '原文未提到的地點、時間、同行者不得補造；當前場景地點不可倒填進過去事件。玩家的心聲、推測不得改寫為已對 NPC 說出口的話；仍僅記玩家本人明確提供且達到原本門檻的事實。',
      '世界觀記憶一律 scope=session；無記憶則 scope=none。',
      '若 shouldRemember=true，memory、factKey、factValue、confidence 必須齊全。',
      'factKey 用語意鍵：preference.food.<英文slug>、preference.drink.<英文slug>、preference.other.<英文slug>、habit.<英文slug>、trait.<英文slug>、identity.occupation、identity.birthday、identity.pet、interaction.preferred_address、relationship.status、important_event.<英文slug>、worldline.event.<英文slug>。',
      '同一主題正反偏好用相同 factKey；不同事件不可只用相同的籠統 slug（如 important_event.teaching），應以事件具體行為與對象區分（如 worldline.event.taught_chef_ice_preservation）。英文 slug 限小寫與底線。confidence 是 0～1 數值，反映原文證據的確定程度，不要因事件值得記住就虛增。',
      '固定 JSON 欄位：shouldRemember(boolean),memory(string),scope(string),category(string),factKey(string),factValue(string),confidence(number),evidence(string)。',
      '不應記住時全部回傳：{"shouldRemember":false,"memory":"","scope":"none","category":"none","factKey":"","factValue":"","confidence":0}',
    ].join('\n');
    const messages=[{role:'system',content:prompt},{role:'user',content:`玩家名稱：${playerName}\n【人物設定，僅供指涉】${semantic.contextBlock(personContext)}\n【前文，只供指涉】${recentHistory.map(m=>`${m.role==='user'?'玩家':'故事角色'}：${m.content}`).join('\n')}\n【本輪玩家原文，唯一記憶證據】${userMessage}`}];
    function parse(result) {
      let raw=result?.choices?.[0]?.message?.content || '';
      if (Array.isArray(raw)) raw=raw.map(x=>x.text||'').join('');
      const text=String(raw).replace(/```(?:json)?/gi,'').trim();
      const start=text.indexOf('{'), end=text.lastIndexOf('}');
      if(start<0 || end<=start) throw new Error('INVALID_WORLD_MEMORY_JSON');
      const obj=JSON.parse(text.slice(start,end+1));
      // A well-formed but ambiguous candidate is not an API failure: skip it
      // without a second model call, and keep the original evidence untouched.
      const accepted=obj.shouldRemember===true&&semantic.validRewrite({memory:obj.memory,evidence:obj.evidence,playerName,personContext});
      return {
        shouldRemember:accepted,
        memory:String(obj.memory||'').trim(),
        scope:String(obj.scope||'none').toLowerCase(),
        category:String(obj.category||'none'),
        factKey:String(obj.factKey||'').trim(),
        factValue:String(obj.factValue||'').trim(),
        confidence:Number(obj.confidence||0),
        evidence:String(obj.evidence||'').trim(),
      };
    }
    const requestBody={messages,temperature:0,max_tokens:900,response_format:{type:'json_object'}};
    try {
      try {
        const primary=await callAiWithRetry({modelId:'google/gemini-2.5-flash-lite',
          purpose:'world_memory',retryPrimary:false,timeoutMs:20000,requestBody});
        try{return parse(primary);}catch(error){error.code='AI_INVALID_RESPONSE';throw error;}
      } catch(primaryError) {
        logger.warn('world memory primary extractor failed',{code:String(primaryError?.code||'error').slice(0,60)});
        if(!mayFallbackProvider(primaryError)||!summaryPolicy.fromError(primaryError).retryable)throw primaryError;
        return parse(await callAiWithRetry({modelId:'deepseek/deepseek-v4-flash',
          purpose:'world_memory',retryPrimary:false,timeoutMs:20000,requestBody}));
      }
    } catch(error) {
      logger.warn('world memory extractor failed',{code:String(error?.code||'error').slice(0,60)});
      return {shouldRemember:false,memory:'',scope:'none',category:'none',factKey:'',factValue:'',confidence:0};
    }
  }

  async function rememberPlayerMessage({room, uid, worldId, sessionId, rawMessage, mode, requestId, messageAt}) {
    // Cheap filter for empty, non-linguistic, or very brief chat only.
    // Do not use a preference-keyword whitelist: allergies, dates, identity and
    // stable habits can be stated without any of the words in TOPICS.
    // The extractor still decides whether a fact is stable (confidence >= .75).
    const message = String(rawMessage || '').trim().slice(0,2500);
    const withoutDecorations = message.replace(/[\p{P}\p{S}\p{Z}\p{C}]/gu, '');
    const meaningfulLength = [...withoutDecorations].length;
    const obviousSmallTalk = /^(?:早安|午安|晚安|你好|哈囉|嗨|謝謝|感謝|好|好的|嗯|喔|哦|哈哈+|呵呵+|掰掰|再見|ok|okay|yes|no|hi|hello|bye)[!！。~～\s]*$/iu.test(message);
    const looksLikeInjectedSystemText = /^(?:【|\[玩家傳來)/u.test(message);
    if (!message || !withoutDecorations || obviousSmallTalk || looksLikeInjectedSystemText ||
        (!TOPICS.test(message) && meaningfulLength < 7)) {
      logger.info('world memory extractor prefilter', {
        reason:!message || !withoutDecorations ? 'empty_or_nonlinguistic'
          : obviousSmallTalk ? 'brief_smalltalk'
          : looksLikeInjectedSystemText ? 'system_like'
          : 'too_brief_without_signal',
      });
      return {skipped:'no_stable_fact_signal'};
    }
    const snapshot = await room.get();
    if (!snapshot.exists || snapshot.data()?.userId !== uid || snapshot.data()?.worldId !== worldId) return {skipped:'room_mismatch'};
    const originalRoom = snapshot.data() || {};
    const playerWorldProfile = originalRoom.playerWorldProfile || {};
    const ownerRef = db.collection('users').doc(uid);
    const ownerSnapshot = await ownerRef.get();
    const account = ownerSnapshot.data() || {};
    if (!ownerSnapshot.exists || !worldProfileAllowsSource(originalRoom, account, messageAt))
      return {skipped:'profile_changed'};
    const originalProfileRevision = worldProfileRevision(originalRoom);
    const playerName = String(resolveWorldPlayerIdentity(playerWorldProfile,account).nickname || '玩家')
      .replace(/[\r\n\t\u0000-\u001f]/gu,' ').slice(0,40).trim() || '玩家';
    let liveContext={history:[],refs:[]}, personContext={};
    try {
      liveContext=await semantic.readContext({room,before:messageAt,kind:"world",hash:sourceFingerprint});
    } catch(error){logger.warn("WORLD_MEMORY_CONTEXT_READ_DEFERRED",{code:error?.code||error?.name});}
    try {
      const world=(await db.collection("artifacts").doc(APP_ID).collection("worlds").doc(worldId).get()).data()||{};
      personContext=semantic.roster({characters:Array.isArray(world.npcCharacters)?world.npcCharacters:[],background:world.worldSetting||world.worldLore});
    } catch(error){logger.warn("WORLD_MEMORY_ROSTER_READ_DEFERRED",{code:error?.code||error?.name});}
    const extracted = await extractWorldMemory({userMessage:message,playerName,personContext,recentHistory:liveContext.history});
    const factKey = canonicalizeMemoryFactKey(extracted.factKey,{userMessage:message,category:extracted.category});
    const scope = repairMemoryScope({scope:extracted.scope,shouldRemember:extracted.shouldRemember,factKey,userMessage:message});
    const content = String(extracted.memory || '').trim().slice(0,500);
    // Report only decision metadata, never the player's raw message or memory text.
    // Keep the existing threshold and storage behavior unchanged.
    const decision = {
      shouldRemember:extracted.shouldRemember === true,
      confidence:Number.isFinite(Number(extracted.confidence)) ? Number(extracted.confidence) : 0,
      hasFactKey:Boolean(factKey),
      hasContent:Boolean(content),
      scope,
      category:String(extracted.category || 'none').slice(0,40),
    };
    logger.info('world memory extractor decision', decision);
    if (!decision.shouldRemember) return {skipped:'extractor_rejected'};
    if (decision.confidence < 0.75) return {skipped:'confidence_below_075'};
    if (!decision.hasFactKey) return {skipped:'missing_fact_key'};
    if (!decision.hasContent) return {skipped:'empty_memory_content'};
    if (scope === 'none') return {skipped:'scope_none'};
    if (!semantic.validRewrite({memory:content,evidence:extracted.evidence,playerName,personContext})) return {skipped:"rewrite_invalid"};
    const contextRefs=semantic.depsFor(message,liveContext.refs);
    if (!subjectGuard.validatePlayerSubject({memory:content,evidence:extracted.evidence,source:message,playerName,factKey})) return {skipped:'subject_evidence_mismatch'};
    // World memory remains world-room scoped, even for profile-type facts.
    // This avoids leaking role-play claims to the user's other characters/worlds.
    const ref = db.collection('users').doc(uid).collection('worlds').doc(worldId)
      .collection('sessions').doc(sessionId).collection('memories')
      .doc(`auto_${crypto.createHash('sha256').update(factKey).digest('hex').slice(0,32)}`);
    // Build embedding before transaction, and never retry a deleted or manually edited fact.
    const vector = await embedding(content,'RETRIEVAL_DOCUMENT');
    const result = await db.runTransaction(async tx => {
      const [old,currentRoom,source,ownerNow]=await Promise.all([tx.get(ref),tx.get(room),tx.get(room.collection('messages').doc(requestId)),tx.get(ownerRef)]);
      const original=source.data()||{};
      if (!ownerNow.exists || worldProfileRevision(currentRoom.data()) !== originalProfileRevision ||
          !worldProfileAllowsSource(currentRoom.data(), ownerNow.data(), original.timestamp)) return 'profile_changed';
      if(!currentRoom.exists||currentRoom.data()?.userId!==uid||currentRoom.data()?.worldId!==worldId||String(currentRoom.data()?.activeRequestId||'').startsWith('reset_')||!source.exists||original.sender!=='user'||String(original.text||'')!==String(rawMessage||'')||original.editedAt|| (messageAt && original.timestamp?.toMillis?.()!==messageAt.toMillis?.())) return 'source_changed';
      if(!await semantic.verifyContext(tx,room,contextRefs,sourceFingerprint))return 'source_changed';
      if(String(resolveWorldPlayerIdentity(currentRoom.data()?.playerWorldProfile||{},ownerNow.data()||{}).nickname||'玩家').replace(/[\r\n\t\u0000-\u001f]/gu,' ').slice(0,40).trim()!==playerName)return 'profile_changed';
      const data = old.data() || {};
      if (data.deletedByUser || data.lockedByUser || (data.active === false&&!data.invalidatedByRollback)) return 'user_override';
      if(rollback.revision(currentRoom.data())!==rollback.revision(originalRoom))return 'source_changed';
      if(data.invalidatedByRollback && (messageAt?.toMillis?.()||0)<=(data.updatedAt?.toMillis?.()||0))return 'source_changed';
      // Eventarc delivery is at-least-once and may be out of order.
      const oldTime=data.sourceMessageAt?.toMillis?.() || 0;
      const newTime=messageAt?.toMillis?.() || 0;
      if (oldTime && newTime && oldTime > newTime) return 'stale_event';
      // Refresh provenance even if the same fact is confirmed again.
      if (old.exists && data.active !== false && String(data.text || '') === content && data.sourceRequestId===requestId) return 'unchanged';
      tx.set(ref, {
        text:content, subjectSchemaVersion:1, subjectType:/^(?:relationship\.|important_event\.|worldline\.event\.)/.test(factKey)?'session_event':'player', evidence:extracted.evidence.slice(0,500), factKey, factValue:String(extracted.factValue || '').slice(0,240),
        source:'auto', memoryRewriteVersion:5, memoryContextRefs:contextRefs,
        ...indexPayload({text:content,factKey,factValue:extracted.factValue,evidence:extracted.evidence,active:true}), scope, category:String(extracted.category || 'personal').slice(0,40),
        confidence:Number(extracted.confidence || 0), active:true, invalidatedByRollback:FieldValue.delete(),
        userId:uid, worldId, sessionId, sourceRequestId:requestId,sourceUserHash:sourceFingerprint(original),
        ...(messageAt ? {sourceMessageAt:messageAt} : {}),
        ...(vector ? {embedding:vector,embeddingVersion:EMBEDDING_VERSION,embeddingContent:content} : {embedding:FieldValue.delete(),embeddingVersion:FieldValue.delete(),embeddingContent:FieldValue.delete()}),
        timestamp:old.exists ? (data.timestamp || FieldValue.serverTimestamp()) : FieldValue.serverTimestamp(),
        updatedAt:FieldValue.serverTimestamp(),
      }, {merge:true});
      return old.exists ? 'updated' : 'created';
    });
    return {result,scope,hasEmbedding:Boolean(vector)};
  }

  // Only normalize AI-generated Markdown decoration in world story summaries.
  // Preserve narrative punctuation, ordinary star characters and full-width symbols.
  function plainWorldSummary(value) {
    return String(value || '').replace(/\r\n?/g, '\n').split('\n').map(line => {
      let s = line.replace(/^\s{0,3}#{1,6}\s+(?=\S)/u, '');
      s = s.replace(/^\s{0,3}(?:\*|-|\+)\s+(?=\S)/u, '・');
      s = s.replace(/\*\*([^\n*]+?)\*\*/gu, '$1');
      return s;
    }).join('\n');
  }

  async function summarizeRoom({room,uid,worldId,sessionId,worldName,minimumNewMessages=12}) {
    const roomSnap = await room.get();
    if (!roomSnap.exists || roomSnap.data()?.userId !== uid || roomSnap.data()?.worldId !== worldId)
      return {skipped:true,reason:'room_mismatch'};
    if (String(roomSnap.data()?.activeRequestId||'').startsWith('reset_')) return {skipped:true,reason:'room_resetting'};
    const total = Number(roomSnap.data()?.messageCount || 0);
    const memoryRef = room.collection('world_memory').doc('story');
    const oldSnap = await memoryRef.get();
    const baseline=oldSnap.data()||{};
    const sourceMessages=room.collection('messages');
    const editScan=await editGuard.readEdits(sourceMessages,[baseline]);
    const rebuilding=editGuard.stale(baseline,editScan);
    const old=rebuilding?{manualRevision:baseline.manualRevision||0,backfillPending:true,
      editRebuildEpoch:crypto.randomUUID(),editRebuildUntil:Math.max(Number(baseline.editRebuildUntil||0),Number(baseline.messageCount||0))}:baseline;
    const checkpoint = Number(old.messageCount || 0);
    const oldSummary = String(old.summary || '');
    let legacyEntry;
    if (!rebuilding && !old.editRebuildEpoch && !backfill.validCursor(old.sourceCursor) && !checkpoint && !oldSummary) {
      legacyEntry=(await room.collection('story_summary_entries').orderBy('createdAt','desc').limit(1).get()).docs[0];
    }
    const legacyCoverageUnknown = !backfill.validCursor(old.sourceCursor) && Boolean(checkpoint || oldSummary || legacyEntry);
    // A legacy counter is not a position in a mutable collection. Use the known
    // summary write time conservatively rather than duplicating old chapters.
    const boundary = legacyCoverageUnknown ? backfill.legacyMillisBoundary((old.updatedAt || legacyEntry?.data()?.createdAt)?.toMillis?.() || 0) : null;
    if (legacyCoverageUnknown && !boundary) return {skipped:true,reason:'legacy_coverage_unknown'};
    const page = await backfill.readPage(room.collection('messages'),{cursor:old.sourceCursor,boundary});
    const batch = backfill.selectBatch(page,{maxMessages:24,maxChars:19000,render:d=>{
      const m=d.data()||{};
      if(d.id==='opening')return {text:''};
      if(m.sender==='user')return {role:'user',text:String(m.text||'').trim().slice(0,1200)};
      if(m.sender!=='ai')return {text:''};
      const text=(Array.isArray(m.segments)?m.segments:[]).filter(s=>s.isStatusBar!==true)
        .map(s=>`${s.kind==='npc'?String(s.name||'NPC'):'世界旁白'}：${String(s.text||'').slice(0,1000)}`).join('\n').slice(0,6000).trim();
      return {role:'assistant',text};
    }});
    const minimum = Math.max(4,Math.min(24,Number(minimumNewMessages)||12));
    if (!batch.items.some(x=>x.role==='assistant') || (!old.backfillPending && batch.items.length<minimum && !(batch.hasMore && batch.items.length>=2)))
      return {skipped:true,reason:'not_enough_messages',newMessageCount:Math.max(0,total-checkpoint)};
    const leaseRef = room.collection('world_memory').doc('summary_lease');
    const budgetRef=db.collection('users').doc(uid).collection('world_summary_ai_budget').doc(new Date().toISOString().slice(0,10));
    const token = await backfill.claimLease(db,leaseRef,FieldValue,{cooldownMs:60000,leaseMs:120000,budgetRef,dailyCap:24});
    if (!token) return {skipped:true,...(await summaryPolicy.readDeferred(leaseRef)||{reason:'already_processing_or_cooldown'})};
    let summaryStartedAt=0,summaryOutcome='failure',summaryReason='SUMMARY_GENERATION_FAILED';
    try {
      const fresh=(await memoryRef.get()).data()||{};
      if(Number(fresh.manualRevision||0)!==Number(old.manualRevision||0)||Number(fresh.messageCount||0)!==Number(baseline.messageCount||0)||!backfill.sameCursor(fresh.sourceCursor,baseline.sourceCursor))return {skipped:true,reason:'stale_checkpoint'};
      const history = batch.items.map(x=>x.role==='user'?`玩家發言：${x.text}`:`角色／旁白回覆：${x.text}`).join('\n');
      const nextCheckpoint=checkpoint+batch.items.length;
      const rawDigest=backfill.digestOf(batch);
      const digest=old.editRebuildEpoch?crypto.createHash('sha256').update(old.editRebuildEpoch+rawDigest).digest('hex'):rawDigest;
      const prompt = [
        '你是世界觀記憶檔案管理員。使用臺灣繁體中文，將既有摘要與本次「尚未整理的新對話」增量合併。',
        subjectGuard.directive,
        '200～500字；優先保存人物身份、長期關係、約定、關鍵事件、目前地點、已確定故事時間和未完成目標。',
        '【事件完整性】當已入選的重要事件明確包含人物、事件發生當時的地點／時間或關鍵物品時，摘要必須把這些資訊綁在同一件事上保存；例如「曾在育幼院吃草莓蛋糕」不可壓縮成「吃過草莓蛋糕」，更不能將目前教室的位置倒填成過去吃蛋糕的地點。',
        '目前所在地與過去事件發生地是不同欄位概念；若原文沒有說明事件地點／時間就不要推測，不得把 NPC 猜測或玩家心聲寫成公開對話。維持原本摘要長度優先序，不要求保存每件日常小事。',
        '以新對話中的確定事實修正過時資訊；不要將猜測、NPC 誤解或未經玩家確認的事情寫成玩家事實。',
        '每個 NPC 分開記錄；私下事件若被保留，標明誰參與、誰轉告（僅有明確文本依據時），不得因事件出現在摘要就推論其他未在場 NPC 知情；不要替玩家寫心理、行動或臺詞；不擅自推進日期。',
        '僅輸出合併後的摘要文字，勿輸出分析、標題或 JSON。',
      ].join('\n');
      summaryStartedAt=Date.now();
      const response = await callAiWithRetry({
        modelId:'google/gemini-3-flash-preview',fallbackModelId:'deepseek/deepseek-v3.2',purpose:'world_summary',
        retryPrimary:false,timeoutMs:60000,fallbackTimeoutMs:35000,
        requestBody:{messages:[{role:'system',content:prompt},{role:'user',content:
          `世界：${String(worldName || '').slice(0,120)}\n既有長期摘要：\n${oldSummary.slice(0,4000)}\n本次新對話：\n${history}`}],
          temperature:0.25,max_tokens:1100},
      });
      const choice=response?.choices?.[0];
      if(String(choice?.finish_reason||'').toLowerCase()!=='stop') throw new Error('INCOMPLETE_WORLD_SUMMARY');
      let result = choice?.message?.content || '';
      if (Array.isArray(result)) result = result.map(x=>x.text || '').join('');
      const summary = plainWorldSummary(normalizeAiResponseScript(String(result).trim(),'台灣繁體中文')).slice(0,4800).trim();
      if (!summary) throw new Error('EMPTY_WORLD_SUMMARY');
      const entriesRef = room.collection('story_summary_entries');
      const progressed = await db.runTransaction(async tx => {
        const entryRef = entriesRef.doc(`batch_${digest}`);
        const [latest,existing,currentRoom,currentLease,...sourceDocs]=await Promise.all([
          tx.get(memoryRef),tx.get(entryRef),tx.get(room),tx.get(leaseRef),...batch.docs.map(d=>tx.get(d.ref))]);
        if (existing.exists) return false;
        if (!currentRoom.exists || currentRoom.data()?.userId!==uid || currentRoom.data()?.worldId!==worldId ||
            String(currentRoom.data()?.activeRequestId||'').startsWith('reset_') || rollback.revision(currentRoom.data())!==rollback.revision(roomSnap.data()) || currentLease.data()?.token!==token ||
            Number(latest.data()?.manualRevision||0)!==Number(old.manualRevision||0) || Number(latest.data()?.messageCount||0)!==Number(baseline.messageCount||0) || !backfill.sameCursor(latest.data()?.sourceCursor,baseline.sourceCursor) ||
            !sourceDocs.every((d,i)=>backfill.sameVersion(d,batch.docs[i]))) return false;
        const currentEdits=await editGuard.readEdits(sourceMessages,[baseline],q=>tx.get(q));
        if(editGuard.signature(currentEdits)!==editGuard.signature(editScan))return false;
        // Do not create duplicate historical cards while rebuilding rolling memory.
        if(!old.editRebuildUntil||nextCheckpoint>=old.editRebuildUntil||!batch.hasMore)
          tx.create(entryRef,{userId:uid,worldId,sessionId,content:summary,createdAt:batch.cursor.at,
            generatedAt:FieldValue.serverTimestamp(),checkpoint:nextCheckpoint,sourceThrough:batch.cursor});
        tx.set(memoryRef,{userId:uid,worldId,sessionId,summary,messageCount:nextCheckpoint,sourceCursor:batch.cursor,
          backfillPending:batch.hasMore,legacyCoverageUnknown:legacyCoverageUnknown||old.legacyCoverageUnknown===true,
          ...(old.editRebuildEpoch?{editRebuildEpoch:old.editRebuildEpoch,editRebuildUntil:batch.hasMore&&nextCheckpoint<Number(old.editRebuildUntil||0)?old.editRebuildUntil:0}:{}),
          updatedAt:FieldValue.serverTimestamp()}, {merge:true});
        return true;
      });
      summaryOutcome=progressed?'success':'skipped';
      return {skipped:!progressed,reason:progressed?'':'stale_checkpoint',messageCount:progressed?nextCheckpoint:checkpoint,
        processedMessages:progressed?batch.items.length:0,hasMore:batch.hasMore,legacyCoverageUnknown:legacyCoverageUnknown||old.legacyCoverageUnknown===true};
    } catch(error) {
      const failure=summaryPolicy.fromError(error);summaryReason=failure.code;
      if(summaryStartedAt)await summaryPolicy.defer(db,leaseRef,token,FieldValue,failure);
      const safeError=new Error(failure.code);safeError.code=failure.code;throw safeError;
    } finally {
      if(summaryStartedAt)await summaryPolicy.recordOutcome({db,APP_ID,FieldValue,scope:'world',outcome:summaryOutcome,reason:summaryReason,startedAt:summaryStartedAt});
      await backfill.releaseLease(db,leaseRef,token,FieldValue);
    }
  }

  // Queue one bounded batch on an active room visit / successful chat, without
  // waiting for AI in the interactive callable. Reservations also bound spend.
  // Authenticate job payloads even if an older deployment has permissive room rules.
  function signSummaryJob(jobId,data) {
    const secret=geminiApiKey.value();
    if(!secret)return '';
    return crypto.createHmac('sha256',secret).update(JSON.stringify(['world-summary-v1',jobId,data.uid,data.worldId,data.sessionId,
      data.worldName,data.openingAt?.seconds,data.openingAt?.nanoseconds])).digest('hex');
  }
  async function enqueueWorldSummary({room,uid,worldId,sessionId,worldName}) {
    const now=Date.now(), day=new Date(now).toISOString().slice(0,10);
    const slot=Math.floor(now/300000); // at most one attempt per room per five-minute bucket
    const job=room.collection('world_summary_jobs').doc(`slot_${slot}`);
    const daily=db.collection('users').doc(uid).collection('world_summary_budget').doc(day);
    const memory=room.collection('world_memory').doc('story');
    const opening=room.collection('messages').doc('opening');
    return db.runTransaction(async tx=>{
      const [r,m,j,b,o,l]=await Promise.all([tx.get(room),tx.get(memory),tx.get(job),tx.get(daily),tx.get(opening),tx.get(room.collection('world_memory').doc('summary_lease'))]);
      if(summaryPolicy.deferredState(l.data(),now))return false;
      if(!r.exists||r.data()?.userId!==uid||r.data()?.worldId!==worldId||!o.exists||j.exists||
          String(r.data()?.activeRequestId||'').startsWith('reset_')||Number(b.data()?.count||0)>=12)return false;
      const delta=Number(r.data()?.messageCount||0)-Number(m.data()?.messageCount||0);
      if(delta<12 && !(m.data()?.backfillPending===true&&delta>0)){
        const rolling=m.data()||{};
        if(!rolling.summary||!editGuard.stale(rolling,await editGuard.readEdits(room.collection('messages'),[rolling],q=>tx.get(q))))return false;
      }
      const data={uid,worldId,sessionId,worldName:String(worldName||'').slice(0,120),openingAt:o.data()?.timestamp};
      if(!data.openingAt)return false;
      const signature=signSummaryJob(job.id,data);if(!signature)return false;
      tx.create(job,{...data,signature,status:'queued',createdAt:FieldValue.serverTimestamp()});
      tx.set(daily,{count:FieldValue.increment(1),date:day},{merge:true});return true;
    });
  }
  async function onWorldSummaryJob(event) {
    const job=event.data?.ref, {appId,sessionId}=event.params||{};
    if(!job||appId!==APP_ID)return;
    const data=event.data.data()||{};
    const room=job.parent.parent;
    if(!room||data.sessionId!==sessionId||!data.uid||!data.worldId)return;
    const signature=signSummaryJob(job.id,data);
    if(!signature || data.signature!==signature)return;
    const acquired=await db.runTransaction(async tx=>{
      const [j,r,o]=await Promise.all([tx.get(job),tx.get(room),tx.get(room.collection('messages').doc('opening'))]);
      const at=o.data()?.timestamp;
      if(!j.exists||j.data()?.status!=='queued'||j.data()?.signature!==signature||!r.exists||r.data()?.userId!==data.uid||r.data()?.worldId!==data.worldId||
        !at||at.seconds!==data.openingAt?.seconds||at.nanoseconds!==data.openingAt?.nanoseconds||
        String(r.data()?.activeRequestId||'').startsWith('reset_'))return false;
      tx.update(job,{status:'running',startedAt:FieldValue.serverTimestamp()});return true;
    });
    if(!acquired)return;
    let result;
    try{result=await summarizeRoom({room,uid:data.uid,worldId:data.worldId,sessionId,worldName:data.worldName});}
    catch(error){result={skipped:true,failed:true,reason:String(error?.code||'generation_failed').slice(0,64)};logger.warn('world summary backfill failed',{code:String(error?.code||error?.name||'unknown').slice(0,64)});}
    // update, never set: a reset/deletion must not resurrect a job.
    await job.update({status:result.failed?'failed':result.skipped?'skipped':'done',reason:result.reason||'',processedMessages:result.processedMessages||0,
      finishedAt:FieldValue.serverTimestamp()}).catch(()=>{});
  }

  // Production canary: disabled by default. Read per-message so the owner can stop
  // extraction without redeploying. No raw player content is logged.
  async function canRunWorldMemory(uid, room, messageId) {
    const configRef = db.collection('artifacts').doc(APP_ID)
      .collection('settings').doc('world_memory_rollout');
    const cfg = (await configRef.get()).data() || {};
    if (cfg.enabled !== true || !Array.isArray(cfg.allowedUserIds)
        || !cfg.allowedUserIds.includes(uid)) {
      logger.info('world memory diagnostic', {
        stage:'gate_skipped', enabled:cfg.enabled === true,
        listIsArray:Array.isArray(cfg.allowedUserIds),
        userAllowed:Array.isArray(cfg.allowedUserIds) && cfg.allowedUserIds.includes(uid),
      });
      return false;
    }
    const cap = Math.max(1, Math.min(30, Math.trunc(Number(cfg.maxDailyJobsPerRoom || 10))));
    const day = new Date().toISOString().slice(0,10).replace(/-/g,'');
    const counterRef = room.collection('world_memory_control').doc(`daily_${day}`);
    const claimRef = room.collection('world_memory_jobs').doc(messageId);
    return db.runTransaction(async tx => {
      const [claim,counter] = await Promise.all([tx.get(claimRef),tx.get(counterRef)]);
      if (claim.exists || Number(counter.data()?.count || 0)>=cap) {
        logger.info('world memory diagnostic', {
          stage:claim.exists ? 'already_claimed' : 'daily_cap_reached',
          currentCount:Number(counter.data()?.count || 0), cap,
        });
        return false;
      }
      tx.create(claimRef,{createdAt:FieldValue.serverTimestamp(),status:'claimed'});
      tx.set(counterRef,{count:FieldValue.increment(1),date:day},{merge:true});
      return true;
    });
  }

  async function onWorldMessage(event) {
    const data = event.data?.data() || {};
    const {appId,sessionId,messageId} = event.params || {};
    if (appId !== APP_ID) {
      logger.info('world memory diagnostic',{stage:'wrong_app_id',appIdMatches:false});
      return;
    }
    if (data.sender !== 'user' || data.billingType !== 'chat') return;
    logger.info('world memory diagnostic',{stage:'eligible_message_received',
      hasText:typeof data.text === 'string' && data.text.trim().length > 0});
    const room = db.collection('artifacts').doc(APP_ID).collection('world_chat_sessions').doc(sessionId);
    const snap = await room.get();
    if (!snap.exists) {
      logger.warn('world memory diagnostic',{stage:'room_missing'});
      return;
    }
    const uid = String(snap.data()?.userId || '');
    const worldId = String(snap.data()?.worldId || '');
    if (!uid || !worldId) {
      logger.warn('world memory diagnostic',{stage:'room_identifiers_missing',hasUid:!!uid,hasWorldId:!!worldId});
      return;
    }
    // Guard happens before any paid AI call. Failed config reads fail closed.
    try {
      if (!await canRunWorldMemory(uid,room,messageId)) return;
      logger.info('world memory diagnostic',{stage:'work_claimed'});
    } catch (error) {
      logger.warn('world memory canary gate failed',{code:String(error?.code || 'unknown').slice(0,40)});
      return;
    }
    try {
      const result = await rememberPlayerMessage({room,uid,worldId,sessionId,
        rawMessage:data.text,mode:data.chatMode,requestId:messageId,messageAt:data.timestamp});
      logger.info('world player fact extraction', {sessionId, status:result.result || result.skipped || 'unknown'});
    } catch (error) {
      logger.warn('world player fact extraction failed',{sessionId,code:String(error?.code || error?.name || 'unknown').slice(0,40)});
    }
    try {
      const summary = await summarizeRoom({room,uid,worldId,sessionId,worldName:String(snap.data()?.worldName || '')});
      logger.info('world incremental summary result',{sessionId, status:summary.reason || (summary.skipped?'skipped':'updated')});
    } catch (error) {
      logger.warn('world incremental summary failed',{sessionId,code:String(error?.code || error?.name || 'unknown').slice(0,40)});
    }
  }
  return {onWorldMessage,summarizeRoom,enqueueWorldSummary,onWorldSummaryJob,extractWorldMemory};
}
module.exports={createWorldMemoryTools,EMBEDDING_VERSION};
