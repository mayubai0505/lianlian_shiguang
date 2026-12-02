'use strict';
const fs=require('node:fs'),path=require('node:path'),cp=require('node:child_process');
const root=path.resolve(__dirname,'../..');
const marker='PROVIDER_FAILURE_DETAILS_V1_2';
const changes=[];
function edit(rel, transform){const p=path.join(root,rel);const old=fs.readFileSync(p,'utf8');if(old.includes(marker)){console.log('Already applied:',rel);return;}const crlf=old.includes('\r\n');const n=transform(old.replace(/\r\n/g,'\n'));if(n===old)throw Error('No change: '+rel);changes.push({p,rel,old,n:crlf?n.replace(/\n/g,'\r\n'):n});}
function replace(s,a,b){if(s.split(a).length!==2)throw Error('Anchor missing or ambiguous: '+a.slice(0,120));return s.replace(a,b);}
edit('functions/src/ai/provider_failure_policy.js',s=>{
  s=replace(s,'function mayFallbackProvider(error, signal) {','function mayFallbackProvider(error, signal) {\n  // '+marker+'\n  const {explicitRefusal,explicitOperational403}=require(\'./provider_failure_details\');\n  if (!error || signal?.aborted || isCancelled(error,signal) || [\'PLAYER_CANCELLED\',\'PLAYER_DISCONNECTED\'].includes(error.code) || [\'PLAYER_CANCELLED\',\'PLAYER_DISCONNECTED\'].includes(error.message) || isSafetyFailure(error) || explicitRefusal(error)) return false;\n  if (explicitOperational403(error)) return true;');
  return s;
});
edit('functions/src/core.js',s=>{
  s=replace(s,"let terminalReplyStatus='failed';","let terminalReplyStatus='failed';\n        let terminalReplyErrorCode=''; // "+marker);
  s=replace(s,'replyReceipts.finish(replyReceiptRef,aiLockId,terminalReplyStatus)','replyReceipts.finish(replyReceiptRef,aiLockId,terminalReplyStatus,terminalReplyErrorCode)');
  s=replace(s,'const isFiltered =\n                                           /(?:AI_CONTENT_FILTERED|CONTENT_FILTERED)/i.test(rawCode) ||','const isFiltered =\n                                           require(\'./ai/provider_failure_policy\').isSafetyFailure(error) ||\n                                           require(\'./ai/provider_failure_details\').explicitRefusal(error) ||\n                                           /(?:AI_CONTENT_FILTERED|CONTENT_FILTERED)/i.test(rawCode) ||');
  s=replace(s,"const failureCode = isTimeout ? 'AI_TIMEOUT' :\n                                           isFiltered ? 'AI_CONTENT_FILTERED' :","const failureCode = isFiltered ? 'AI_CONTENT_FILTERED' :\n                                           isTimeout ? 'AI_TIMEOUT' :");
  s=replace(s,"const safeMessage = failureCode === 'AI_TIMEOUT'","terminalReplyErrorCode = failureCode;\n                                       const safeMessage = failureCode === 'AI_TIMEOUT'");
  s=replace(s,"return await respond(500,{\n                                               status: 'error',\n                                               errorCode: failureCode,\n                                               errorMessage: safeMessage,\n                                           });","// Existing older clients support the 400 CENSORED channel.\n                                           if (failureCode === 'AI_CONTENT_FILTERED') return await respond(400,{status:'error',error:'CENSORED',errorCode:failureCode,message:'本次無法生成合適的回覆，請調整訊息後再試。本次未扣除花花。',charged:false,cost:0});\n                                           return await respond(500,{\n                                               status: 'error',\n                                               errorCode: failureCode,\n                                               errorMessage: safeMessage,\n                                               charged:false,cost:0,\n                                           });");return s;
});
edit('functions/src/chat/reply_receipts.js',s=>{
 s=replace(s,"async function finish(r,owner,status='failed') {","async function finish(r,owner,status='failed',errorCode='') { // "+marker);
 s=replace(s,"tx.update(r,{status,charged:false,cost:0,updatedAt:FieldValue.serverTimestamp()});","tx.update(r,{status,charged:false,cost:0,errorCode:status==='failed'&&['AI_CONTENT_FILTERED','AI_TIMEOUT','AI_PROVIDER_402','AI_PROVIDER_403','AI_INTERNAL_ERROR'].includes(errorCode)?errorCode:'',updatedAt:FieldValue.serverTimestamp()});");
 s=replace(s,"if(d.status==='success' && kind==='regular'", "if(d.status==='failed' && ['AI_CONTENT_FILTERED','AI_TIMEOUT','AI_PROVIDER_402','AI_PROVIDER_403','AI_INTERNAL_ERROR'].includes(d.errorCode))out.errorCode=d.errorCode;\n    if(d.status==='success' && kind==='regular'");return s;
});
edit('lib/services/chat_reply_recovery.dart',s=>replace(s,"return http.Response(jsonEncode({'status':'error','charged':false,'errorCode':'REPLY_CONFIRMED_FAILED'}),200);","// "+marker+"\n    if (terminal['errorCode']=='AI_CONTENT_FILTERED') return http.Response.bytes(utf8.encode(jsonEncode({'status':'error','charged':false,'error':'CENSORED','errorCode':'AI_CONTENT_FILTERED'})),400,headers:{'content-type':'application/json; charset=utf-8'});\n    return http.Response(jsonEncode({'status':'error','charged':false,'errorCode':terminal['errorCode']??'REPLY_CONFIRMED_FAILED'}),200);"));
edit('lib/screens/chat_page.dart',s=>{
 s=replace(s,"_handleGenerationError(\n          l10n.error_msg_send_failed,\n        );\n\n        return false;","// "+marker+"\n        String failureMessage=l10n.error_msg_send_failed;\n        if (response.statusCode==400) {\n          try {\n            final failure=jsonDecode(utf8.decode(response.bodyBytes));\n            if (failure is Map && failure['error']=='CENSORED') failureMessage=l10n.chatAiResponseBlocked;\n          } catch (_) {}\n        }\n        _handleGenerationError(failureMessage);\n\n        return false;");return s;
});
// Validate every anchor before any write. Syntax-check JS using temporary sibling copies.
for(const c of changes.filter(c=>c.p.endsWith('.js'))){const temp=c.p+'.v12-check.js';try{fs.writeFileSync(temp,c.n);cp.execFileSync(process.execPath,['--check',temp],{stdio:'inherit'});}finally{fs.rmSync(temp,{force:true});}}
if(process.argv.includes('--check')){console.log('Check only:',changes.map(c=>c.rel));process.exit(0);}
const written=[];try{for(const c of changes){fs.writeFileSync(c.p,c.n);written.push(c);}}catch(e){for(const c of written)fs.writeFileSync(c.p,c.old);throw e;}
console.log('Applied:',changes.map(c=>c.rel));
