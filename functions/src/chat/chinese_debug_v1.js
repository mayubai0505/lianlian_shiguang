// LLSG_CHINESE_DEBUG_V1 -- diagnostics only; never changes a reply.
'use strict';
const names={
 'WORLD CREATOR STATUS COMPLETENESS':'創作者欄位完整性', 'WORLD CREATOR STATUS AUDIT':'狀態欄輸出檢查', 'WORLD STATUS FINAL DELIVERY':'最終狀態欄交付',
 'WORLD STATUS VALUE VALIDATION':'欄位值驗證','WORLD CREATOR CONDITIONAL STATUS GUARD':'條件式欄位保護','WORLD CREATOR STATUS CONTINUITY GUARD':'欄位延續檢查','WORLD CREATOR RULE AUDIT V3':'創作者規則檢查','WORLD CREATOR STATUS BOUNDARY DEDUPED':'狀態欄去重','WORLD FINAL PUBLIC STATUS FALLBACK':'公開欄位備援',
 'WORLD_CLOCK_FINAL_V3':'最終故事時鐘','world story clock diagnostic':'故事時鐘檢查','WORLD AI TURN COST':'生成階段成本','WORLD AI COST':'單次模型成本','WORLD CHAT BILLING SUCCESS':'成功儲存與扣花','WORLD_DIAG_FINAL_COST_V1':'提交後已觀測成本','WORLD_DIAG_PARSED_V1':'模型解析後輸出統計','WORLD_DIAG_FINAL_V1':'提交前可見欄位統計','WORLD_DIAG_PUBLIC_FIELDS_V1':'固定公開欄位檢查',
 'REGULAR_CLOCK_READ_V2':'讀取故事時間','REGULAR_CLOCK_WRITE_V2':'預計寫入故事時間','REGULAR_CLOCK_AUTHORITY':'故事時間推進依據','REGULAR FINAL STATUS PRESENCE':'狀態欄存在檢查','REGULAR HTTP STATUS PRESENCE':'回傳狀態欄檢查','V5.11 CREATOR OUTPUT AUDIT':'創作者輸出檢查','REGULAR CREATOR STATUS COMPLETENESS':'缺失欄位降級交付','REGULAR STATUS VALUE VALIDATION':'欄位值驗證','REGULAR STATUS BAR COMPLETENESS':'狀態欄完整性','🧩 V5.7.15 STATUS REPAIR MERGED':'修復欄位合併','REGULAR_DIAG_COMMITTED_V1':'已成功提交','💰 AI ROUND COST TOTAL:':'本輪已觀測成本'};
const labels={mode:'模式',chatMode:'模式',action:'操作',reason:'原因',clockReason:'時鐘依據',minutes:'推進分鐘',roomTime:'聊天室時間',latestMessageTime:'上一則訊息時間',resolvedTime:'採用時間',base:'基準時間',planned:'預計時間',end:'最終時間',explicit:'玩家指定時間',regenerate:'重新生成',displayedDates:'日期欄位數',eligibleFields:'可判定必要欄位',presentFields:'已存在欄位',missingFields:'缺失欄位數',missingCount:'缺失欄位數',missingFieldCount:'缺失欄位數',repairedFields:'補齊欄位',skippedAmbiguous:'格式不明而跳過檢查',recoveredWholeStatus:'恢復整份狀態欄',modelReturnedStatus:'模型有輸出狀態欄',recoveredPrevious:'沿用上一輪狀態欄',displayedCreatorStatus:'創作者欄位可見',recoveredTypedStatus:'已恢復類型欄位',displayOnlyStatusFallback:'使用顯示備援',creatorConfigured:'有創作者設定',playerConfigured:'有玩家設定',publicPlan:'可判定公開欄位',creatorVisible:'創作者區塊可見',delivered:'已組裝狀態欄',expected:'預期有狀態欄',displayed:'有狀態欄',complete:'已觀測項目完整',protectedCount:'保護欄位數',removedCount:'移除欄位數',removed:'移除數',restored:'恢復數',allowed:'允許數',fields:'檢查欄位數',accepted:'接受數',corrected:'校正數',rejected:'拒絕數',canonicalHour:'故事小時',canonicalMinute:'故事分鐘',hasCanonicalClock:'有權威時鐘',advanced:'時間有推進',clockType:'時鐘類型',confirmedNextDay:'確認跨日',visibleRows:'可見時間列',correctedRows:'校正時間列',persistedCorrections:'儲存校正列',observedCalls:'已觀測呼叫次數',pricedCalls:'已計價次數',unpricedCalls:'未計價次數',calls:'已計入呼叫次數',usd:'美元估算',twdApprox:'台幣估算',chargedFlowers:'扣花數',cost:'扣花數',modelId:'模型',successfulModel:'生成模型',stage:'階段',latencyMs:'耗時毫秒',elapsedMs:'耗時毫秒',bodyHan:'正文中文字數',totalChars:'總字數',requiredFields:'必要欄位數',modelPresentFields:'模型已輸出欄位數',reusedStableFields:'沿用穩定欄位數',bodyChars:'正文字數',statusChars:'狀態欄字數',statusRows:'狀態欄非空行數（非欄位數）',statusSegments:'狀態欄區塊數',segmentCount:'區塊數',playerMessageCharacters:'玩家訊息字數',replyCharacters:'回覆字數',storyTime:'已提交故事時間'};
const vals={story:'劇情',immersive:'沉浸',resonance:'共鳴',interaction:'互動',gemini:'閒聊',send:'發送',regenerate:'重新生成',continue:'繼續',player_explicit:'玩家明確指定',natural_turn:'自然互動',narrated_elapsed:'敘事經過時間',regenerate_preserve:'重新生成保留時間',fictional_clock:'架空時鐘',calendar:'曆法時鐘',fictional:'架空時鐘',unknown:'未知'};
function display(k,v){
 if(v==null)return '無'; if(typeof v==='boolean')return v?'是':'否';
 if(Array.isArray(v))return String(v.length); // no hidden labels/values in new public summaries
 if(typeof v==='number')return String(v);
 if(typeof v!=='string')return null;
 if(Object.hasOwn(vals,v))return vals[v];
 if(['roomTime','latestMessageTime','resolvedTime','base','planned','end','storyTime'].includes(k)&&/^\d{4}-\d\d-\d\dT/.test(v)){
   const d=new Date(v); if(Number.isFinite(d.getTime()))return new Date(+d+8*3600000).toISOString().slice(0,16).replace('T',' ')+' (UTC+8)';
 }
 // Only allow machine codes/amounts in the generic summary, never arbitrary text.
 return /^[A-Za-z0-9_./:+$ -]{1,100}$/.test(v)||/^NT\$\d+(\.\d+)?$/.test(v)?v:null;
}
function safeLog(...args){try{console.info(...args);}catch(_){}}
function event(write,scope,ctx,code,data){
 try{write(code,data);}catch(_){}
 try{
   const parts=[]; for(const [k,v] of Object.entries(data||{})){if(!Object.hasOwn(labels,k))continue; const s=display(k,v);if(s!==null)parts.push(labels[k]+'：'+s);}
   const rid=String(ctx?.requestId||''); const sid=String(ctx?.sessionId||'');
   safeLog(`【小戀除錯V1｜${scope}｜${names[code]||code}】 ${parts.join('；')||'請展開原始事件'}；請求：${rid||'無'}；聊天室：${sid||'無'}；事件：${code}`);
 }catch(_){}
}
function allowed(uid,sid,env=process.env,now=Date.now()){
 // Fail closed: authenticated UID + exact session + explicit UTC deadline.
 const u=env.LLSG_DEBUG_UID||'',s=env.LLSG_DEBUG_SESSION_ID||'',e=env.LLSG_DEBUG_UNTIL_UTC||'';
 if(!u||!s||!uid||!sid||u!==uid||s!==sid||!/^\d{4}-\d\d-\d\dT\d\d:\d\d:\d\dZ$/.test(e))return false;
 const expires=Date.parse(e);return Number.isFinite(expires)&&expires>now&&expires-now<=2*3600000;
}
function text(value){return typeof value==='string'?value:'';}
function privateValue(uid,sid,value,limit=24000){
 if(!allowed(uid,sid))return '[內容除錯未啟用]';
 const s=text(value); const out=s.slice(0,limit);return out+(out.length<s.length?' [內容已截斷，原字數 '+s.length+']':'');
}
function content(scope,ctx,phase,value){
 try{if(!allowed(ctx.uid,ctx.sessionId))return; const s=privateValue(ctx.uid,ctx.sessionId,value);
 safeLog(`【小戀內容除錯V1｜${scope}｜${phase}】 請求：${ctx.requestId||'無'}；聊天室：${ctx.sessionId}`,JSON.stringify({內容:s}));}catch(_){}
}
function stat(body,status){const s=text(status);return {bodyChars:text(body).length,statusChars:s.length,statusRows:s.split(/\r?\n/).filter(x=>x.trim()).length};}
function segmentStats(segments){const a=Array.isArray(segments)?segments:[]; const body=a.filter(x=>!x?.isStatusBar).map(x=>text(x?.text)).join('\n'); const status=a.filter(x=>x?.isStatusBar).map(x=>text(x?.text)).join('\n');return {...stat(body,status),segmentCount:a.length,statusSegments:a.filter(x=>x?.isStatusBar).length};}
function publicAudit(ctx,phase,plan,value){
 try{if(!plan||!Array.isArray(plan.fields)||!plan.guard||typeof value!=='string')return;
 const allowedLabels=new Set(plan.fields.map(f=>f.label));
 const missing=plan.guard.missing(text(value)).filter(x=>allowedLabels.has(x));
 event(console.info.bind(console),'開放世界',ctx,'WORLD_DIAG_PUBLIC_FIELDS_V1',{stage:phase,requiredFields:allowedLabels.size,missingCount:missing.length});
 if(allowed(ctx.uid,ctx.sessionId))content('開放世界',ctx,phase==='parsed'?'模型解析後缺失的固定公開欄位':'最終缺失的固定公開欄位',missing.join('、')||'無');
 }catch(_){}
}
module.exports={event,allowed,privateValue,content,stat,segmentStats,publicAudit};
