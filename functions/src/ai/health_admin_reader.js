'use strict';
// Dependency-injected existing admin health handler; permission check stays first.
function createAdminSystemHealthHandler({requireRewardCampaignAdmin,getAiHealthTaipeiDateKey,db,APP_ID}) {
const getAdminSystemHealthHandler = async (request) => {
    requireRewardCampaignAdmin(
      request
    );

    const dateKey =
      getAiHealthTaipeiDateKey();

    const snapshot = await db
      .collection("artifacts")
      .doc(APP_ID)
      .collection("ai_usage_daily")
      .doc(dateKey)
      .get();

    // Independent read: old clients and old daily data remain compatible.
    const chatSnapshot = await db.collection("artifacts").doc(APP_ID).collection("ai_chat_daily").doc(`${dateKey}_v2`).get();
    const chatHealth = chatSnapshot.exists ? {...(chatSnapshot.data() || {}), firstRecordedAt: chatSnapshot.createTime?.toDate?.()?.toISOString() || null} : null;
    // Independent summary batch outcomes; no historical backfill or change to aggregate rates.
    let summaryHealth=null;
    try{const summary=await db.collection('artifacts').doc(APP_ID).collection('ai_summary_daily').doc(dateKey).get();summaryHealth=summary.exists?summary.data():null;}catch(_){}
    if (!snapshot.exists) {
      return {
        dateKey,
        chatHealth,
        summaryHealth,
        purposeCounts:{},

        requests: 0,
        apiAttempts: 0,

        successCount: 0,
        failureCount: 0,
        cancelledCount: 0,

        fallbackCount: 0,
        contentFilterCount: 0,
        timeoutCount: 0,

        totalLatencyMs: 0,

        inputTokens: 0,
        outputTokens: 0,
        totalTokens: 0,

        successRate: 0,
        failureRate: 0,
        fallbackRate: 0,

        averageLatencyMs: 0,

        lastModelId: "",
        failureReasonCounts: {},
        failureModelCounts: {},
        lastFailureModelId: "",
        lastFailureType: "",
      };
    }

    const data =
      snapshot.data() || {};

    const requests =
      Number(
        data.requests || 0
      );

    const successCount =
      Number(
        data.successCount || 0
      );

    const failureCount =
      Number(
        data.failureCount || 0
      );

    const fallbackCount =
      Number(
        data.fallbackCount || 0
      );

    const totalLatencyMs =
      Number(
        data.totalLatencyMs || 0
      );

    // 玩家自己取消的不列入成功 / 失敗率分母
    const completedRequests =
      successCount +
      failureCount;

    const successRate =
      completedRequests > 0
        ? successCount /
          completedRequests *
          100
        : 0;

    const failureRate =
      completedRequests > 0
        ? failureCount /
          completedRequests *
          100
        : 0;

    const fallbackRate =
      requests > 0
        ? fallbackCount /
          requests *
          100
        : 0;

    const averageLatencyMs =
      requests > 0
        ? totalLatencyMs /
          requests
        : 0;

    return {
      dateKey,
      chatHealth,
      summaryHealth,
      purposeCounts:data.purposeCounts||{},

      requests,

      apiAttempts:
        Number(
          data.apiAttempts || 0
        ),

      successCount,
      failureCount,

      cancelledCount:
        Number(
          data.cancelledCount || 0
        ),

      fallbackCount,

      contentFilterCount:
        Number(
          data.contentFilterCount || 0
        ),

      timeoutCount:
        Number(
          data.timeoutCount || 0
        ),

      totalLatencyMs,

      inputTokens:
        Number(
          data.inputTokens || 0
        ),

      outputTokens:
        Number(
          data.outputTokens || 0
        ),

      totalTokens:
        Number(
          data.totalTokens || 0
        ),

      successRate,
      failureRate,
      fallbackRate,
      averageLatencyMs,

      lastModelId:
        String(
          data.lastModelId || ""
        ),
      // 新增診斷資料，不改動原有 successRate / failureRate 計算。
      failureReasonCounts: data.failureReasonCounts && typeof data.failureReasonCounts === "object"
        ? data.failureReasonCounts : {},
      failureModelCounts: data.failureModelCounts && typeof data.failureModelCounts === "object"
        ? data.failureModelCounts : {},
      lastFailureModelId: String(data.lastFailureModelId || ""),
      lastFailureType: String(data.lastFailureType || ""),
    };
  };
return getAdminSystemHealthHandler;
}
module.exports={createAdminSystemHealthHandler};
