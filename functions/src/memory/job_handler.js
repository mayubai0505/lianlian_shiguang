'use strict';
const rollback=require('./story_rollback');
// Background memory_jobs handler. Preserve the legacy processing and error semantics.
function createMemoryJobHandler({FieldValue, db, savePlayerMemoryIfNeeded}) {
  return async (event) => {
        const snapshot = event.data;

        if (!snapshot) {
            console.warn(
                "⚠️ processMemoryJob 沒有收到文件資料"
            );
            return;
        }

        const jobRef = snapshot.ref;
        const currentSnapshot = typeof jobRef.get === 'function' ? await jobRef.get() : snapshot;
        const jobData = currentSnapshot.data() || {};
        if (jobData.status === 'completed' || jobData.status === 'skipped' || Number(jobData.attempts || 0) >= 3) return;

        const appId =
            event.params.appId;

        const jobId =
            event.params.jobId;

        // LLSG_MEMORY_FILTER_TERMINAL_V1: provider safety refusals are terminal.
        async function skipFilteredMemoryJob() {
            await jobRef.set({
                status: 'skipped',
                errorCode: 'AI_CONTENT_FILTERED',
                errorMessage: '模型內容安全審查未通過，本輪略過記憶提取。',
                memoryCreated: false,
                memoryId: null,
                memoryIds: [],
                savedCount: 0,
                failedAt: FieldValue.delete(),
                completedAt: FieldValue.serverTimestamp(),
            }, {merge: true});
            console.warn('🛡️ 小戀記憶除錯V1｜內容安全審查拒絕，略過本輪記憶，不再重試', {
                jobId, errorCode: 'AI_CONTENT_FILTERED', retry: false,
            });
        }

        // A redelivered pre-patch failure need not call the model again.
        if (jobData.status === 'error' &&
            (jobData.errorCode === 'AI_CONTENT_FILTERED' ||
             (jobData.errorCode === 'MEMORY_PROCESS_FAILED' && jobData.errorMessage === 'AI_CONTENT_FILTERED'))) {
            await skipFilteredMemoryJob();
            return;
        }

        const userId =
            String(jobData.userId || "").trim();

        const characterId =
            String(
                jobData.characterId || ""
            ).trim();

        const playerName =
            String(
                jobData.playerName || "對方"
            ).trim() || "對方";

        const playerProfileId =
            String(jobData.playerProfileId || "").trim();

        const sessionId =
            String(jobData.sessionId || "").trim();

        const userMessage =
            String(
                jobData.userMessage || ""
            ).trim();
        const chatMode = String(jobData.chatMode || "");

        const memoryScopeVersion =
            Number(jobData.memoryScopeVersion || 0);

        console.log(
            "🧠 開始處理長期記憶背景工作：",
            {
                appId,
                jobId,
                userId,
                characterId,
                messageLength:
                    userMessage.length,
            }
        );

        // ==========================================
        // 0. 三層記憶版本 gate
        // ==========================================
        if (memoryScopeVersion < 1) {
            console.log(
                "🧠 memoryScopeVersion < 1：略過新版三層記憶背景工作。",
                { jobId, memoryScopeVersion }
            );

            await jobRef.set(
                {
                    status: "skipped",
                    errorCode: "MEMORY_SCOPE_VERSION_DISABLED",
                    errorMessage: "舊版 App 未啟用新版三層記憶。",
                    completedAt: FieldValue.serverTimestamp(),
                },
                { merge: true }
            );

            return;
        }

        // ==========================================
        // 1. 基本資料防禦
        // ==========================================
        if (
            !userId ||
            !characterId || !sessionId || !playerProfileId ||
            (!userMessage && !String(jobData.assistantMessage || '').trim())
        ) {
            console.warn(
                "🛑 長期記憶工作資料不完整，停止處理：",
                {
                    jobId,
                    userId,
                    characterId,
                    hasMessage:
                        Boolean(userMessage),
                }
            );

            await jobRef.set(
                {
                    status: "skipped",
                    errorCode:
                        "INVALID_MEMORY_JOB",

                    errorMessage:
                        "缺少玩家、角色、聊天室、拾光檔案或訊息。",

                    completedAt:
                        FieldValue.serverTimestamp(),
                },
                {
                    merge: true,
                }
            );

            return;
        }

        // ==========================================
        // 2. 標記處理中
        // ==========================================
        await jobRef.set(
            {
                status: "processing",

                attempts:
                    FieldValue.increment(1),

                startedAt:
                    FieldValue.serverTimestamp(),
            },
            {
                merge: true,
            }
        );

        try {
            // 背景函式不依賴玩家 HTTP 連線，
            // 因此不傳 getAiResponse 的 abortController。
            let assistantMessage = String(jobData.assistantMessage || '');
            const sourceMessageId = String(jobData.sourceMessageId || '');
            const userMessageId = String(jobData.userMessageId || '');
            let sourceTimestamp = jobData.createdAt || null;
            const sourceHashes = {};
            if (db && sessionId && sourceMessageId) {
                const sessionRef = db.collection('artifacts').doc(appId).collection('chat_sessions').doc(sessionId);
                const room = await sessionRef.get();
                const roomData = room.data() || {};
                if (!room.exists || roomData.userId !== userId || String(roomData.characterId || '') !== characterId) {
                    throw new Error('MEMORY_SESSION_SCOPE_MISMATCH');
                }
                if(rollback.revision(roomData)!==rollback.revision(jobData)){await jobRef.set({status:'skipped',errorCode:'STORY_ROLLED_BACK',completedAt:FieldValue.serverTimestamp()},{merge:true});return;}
                const source = await sessionRef.collection('messages').doc(sourceMessageId).get();
                if (!source.exists) {
                    await jobRef.set({status:'skipped', errorCode:'SOURCE_REMOVED',completedAt:FieldValue.serverTimestamp()},{merge:true});
                    return;
                }
                const data = source.data() || {};
                assistantMessage = String(data.text || '');
                let pairEdited=Boolean(data.editedAt);
                sourceTimestamp = data.timestamp || sourceTimestamp;
                sourceHashes.assistant = require('crypto').createHash('sha256').update(assistantMessage).digest('hex');
                // Keep the source hash of the full stored reply, but do not treat a display-only carried footer as new story evidence.
                assistantMessage = require('../chat/status_presence_recovery').memoryBodyWithoutCarriedStatus(data);
                if (userMessageId) {
                    const userSource = await sessionRef.collection('messages').doc(userMessageId).get();
                    if (!userSource.exists) {
                        await jobRef.set({status:'skipped',errorCode:'USER_SOURCE_REMOVED',completedAt:FieldValue.serverTimestamp()},{merge:true});
                        return;
                    }
                    const liveUserText=String(userSource.data()?.text||'');
                    if(userSource.data()?.editedAt)pairEdited=true;
                    sourceHashes.user = require('crypto').createHash('sha256').update(liveUserText).digest('hex');
                }
                if(pairEdited){
                    await jobRef.set({status:'skipped',errorCode:'SOURCE_EDITED',completedAt:FieldValue.serverTimestamp()},{merge:true});
                    return;
                }
            }
            // LLSG_PROFILE_BINDING_CONSISTENCY_V1: record a pre-extraction scope skip.
            let scopeSkipCode = null;
            const savedMemory =
                await savePlayerMemoryIfNeeded({
                    appId,
                    userId,
                    characterId,
                    playerProfileId,
                    sessionId,
                    userMessage,
                    playerName,
                    playerLanguage: String(jobData.playerLanguage || ""),
                    chatMode,
                    assistantMessage,
                    recentHistory: jobData.recentHistory || [],
                    personContext: jobData.personContext || {},
                    sourceMessageId, userMessageId, sourceTimestamp, sourceHashes, storyRollbackRevision:rollback.revision(jobData),
                    onScopeSkip: code => { scopeSkipCode = code; },
                    abortController: null,
                });

            // ======================================
            // 3. 完成
            // ======================================
            if (savedMemory == null && scopeSkipCode === 'MEMORY_PROFILE_BINDING_UNRESOLVED') {
                await jobRef.set({
                    status: 'skipped', errorCode: scopeSkipCode,
                    errorMessage: 'Profile binding could not be verified before extraction.',
                    memoryCreated: false, memoryId: null, memoryIds: [], savedCount: 0,
                    failedAt: FieldValue.delete(), completedAt: FieldValue.serverTimestamp(),
                }, {merge: true});
                return;
            }

            await jobRef.set(
                {
                    status: "completed",

                    memoryCreated:
                        savedMemory != null,

                    memoryId:
                        savedMemory?.id || null,
                    memoryIds: savedMemory?.ids || [],
                    savedCount: savedMemory?.savedCount || 0,

                    completedAt:
                        FieldValue.serverTimestamp(),

                    errorCode:
                        FieldValue.delete(),

                    errorMessage:
                        FieldValue.delete(),
                },
                {
                    merge: true,
                }
            );

            console.log(
                savedMemory
                    ? "✅ 長期記憶背景工作完成，已保存記憶："
                    : "✅ 長期記憶背景工作完成，本輪無需保存：",
                {
                    jobId,
                    memoryId:
                        savedMemory?.id || null,
                    userId,
                    characterId,
                }
            );
        } catch (error) {
            if (error?.code === 'AI_CONTENT_FILTERED') {
                await skipFilteredMemoryJob();
                return;
            }
            console.error(
                "❌ 長期記憶背景工作失敗：",
                {
                    jobId,
                    userId,
                    characterId,
                    message:
                        error?.message,
                    stack:
                        error?.stack,
                }
            );

            await jobRef.set(
                {
                    status: "error",

                    errorCode:
                        "MEMORY_PROCESS_FAILED",

                    errorMessage:
                        String(
                            error?.message ||
                            "未知錯誤"
                        ).slice(0, 1000),

                    failedAt:
                        FieldValue.serverTimestamp(),
                },
                {
                    merge: true,
                }
            );
            throw error;
        }
    };
}
module.exports = {createMemoryJobHandler};
