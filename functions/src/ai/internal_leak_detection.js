'use strict';
// High-confidence numbered planning outlines, not ordinary prose or a single
// creator-authored status label. Only inspect actual visible AI text.
function isChinesePlanningOutlineLeak(value) {
    const text = String(value || '').normalize('NFKC');
    const kinds = new Set();
    const headings = /^\s*(?:#{1,6}\s*)?(?:\*\*)?\s*(\d{1,2})[.、)]\s*(?:\*\*)?([^\n:：]{2,45})[:：]/gmu;
    const numbers = new Set();
    for (const match of text.matchAll(headings)) {
        const label = match[2].replace(/\*\*/g, '').trim();
        let kind = '';
        if (/^(?:沉[浸浸]式(?:[電影电影感]+)?(?:描[寫写]|[敘叙]事)|(?:電影|电影)感描[寫写])$/u.test(label)) kind = 'narrative';
        else if (/^(?:[嚴严]格(?:[執执]行|遵守)|[檢检]查|遵循)(?:[創创]作者(?:自[訂订定])?)?[狀状][態态][欄栏](?:格式|[規规][則则])$/u.test(label)) kind = 'status';
        else if (/^(?:[嚴严]格(?:[執执]行|遵守)|[檢检]查|遵循)(?:角色[設定设定]+|(?:[輸输]出|回覆|回复)格式|(?:[系統系统]+|[內内]部)指令)$/u.test(label)) kind = 'instruction';
        if (kind) { kinds.add(kind); numbers.add(match[1]); }
    }
    return kinds.size >= 2 && numbers.size >= 2;
}

// Original roleplay internal analysis leak guard, plus planning outlines.
function isRoleplayInternalLeak(value) {
    const text = String(value || "");
    return isChinesePlanningOutlineLeak(text) || /["「]?userRequestSummary["」]?\s*[:：]/i.test(text) ||
        /["「]?reasoning_content["」]?\s*[:：]/i.test(text) ||
        /["「]?於封禁狀態["」]?\s*[:：]/.test(text) ||
        /["「]?用戶性別未設定["」]?\s*[,，}]/.test(text) ||
        (/(回顧系統提示|檢查之前的系統提示|上一輪的系統提示|現在開始正式寫作)/.test(text) &&
         /(我需要|我注意到|系統提示|AI系統|我決定)/.test(text));
}

// English analysis leak detection for regular final prose only. Do not apply
// to arbitrary history, status templates or world-chat output. A heading or
// English sentence alone is not sufficient evidence.
function isRegularEnglishInternalLeak(value) {
    const text = String(value || '');
    const blocks = text.split(/\r?\n\s*\r?\n/u);
    let inCode = false;
    for (const block of blocks) {
        const fences = (block.match(/^\s*(?:```|~~~)/gmu) || []).length;
        if (inCode || fences) { if (fences % 2) inCode = !inCode; continue; }
        const t = block.trim();
        if (/^[「『“"‘]/u.test(t)) continue;
        const structured = /^(?:<think(?:ing)?>|<analysis>|(?:\*\*|#{1,4}\s*)?(?:internal (?:analysis|reasoning)|chain of thought|reasoning|analysis)(?:\*\*)?\s*[:：])/iu.test(t);
        const meta = [
            /\b(?:system|developer)\s+(?:prompt|instructions?)\b/iu,
            /\b(?:user(?:'s)?\s+(?:request|message)|userRequestSummary)\b/iu,
            /\b(?:stay in character|roleplay response|character response|final response|respond in|output (?:format|language|JSON))\b/iu,
            /\b(?:I (?:need|must|should|will|have to)|let me)\b/iu,
        ].filter(re => re.test(t)).length;
        if ((structured && meta >= 2) || (meta >= 3 && /^(?:I (?:need|must|should|will|have to)|Let me|The user (?:wants|asks|requested))/iu.test(t))) return true;
    }
    return false;
}
module.exports = {isRoleplayInternalLeak, isRegularEnglishInternalLeak, isChinesePlanningOutlineLeak};
