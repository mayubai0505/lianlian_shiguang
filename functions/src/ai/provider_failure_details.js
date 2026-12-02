'use strict';
// Only structured/provider-issued errors, never the player prompt, enter here.
function details(e) {
  const r=e?.result;
  const roots=[e,r,Array.isArray(r)?r[0]:null,e?.response?.data].filter(Boolean);
  const fields=[];
  for(const x of roots){
    if(typeof x==='string'){fields.push(x);continue;}
    for(const v of [x.code,x.type,x.message,x.status,x.error]){
      if(typeof v==='string')fields.push(v);
      else if(v&&typeof v==='object')for(const k of ['code','type','message','status','error'])if(typeof v[k]==='string')fields.push(v[k]);
    }
  }
  return fields;
}
function explicitRefusal(e) {
  const r=e?.result;
  if(r?.promptFeedback?.blockReason && r.promptFeedback.blockReason!=='BLOCK_REASON_UNSPECIFIED')return true;
  if(Array.isArray(r?.choices)&&r.choices.some(c=>c?.message?.refusal || /content[_ -]?filter|safety|refusal/i.test(String(c?.finish_reason||''))))return true;
  return [...details(e),...(Array.isArray(e?.finishReasons)?e.finishReasons:[])].some(v=>/AI_CONTENT_FILTERED|content[_ -]?filter|prohibited[_ -]?content|\bsafety\b|policy[_ -]?violation|moderation|blocked[_ -]?content|blocklist|\brefusal\b|cannot (?:help|assist|comply)|can['’]t (?:help|assist|comply)/i.test(String(v)));
}
function explicitOperational403(e) {
  if(Number(e?.statusCode||e?.status||e?.response?.status||0)!==403||explicitRefusal(e))return false;
  return details(e).some(v=>/^(?:insufficient_quota|insufficient_credits|billing_hard_limit_reached|api_key_scope_insufficient|model_access_denied|organization_not_authorized)$/i.test(v.trim()) || /(?:\bapi key (?:does not have|lacks) (?:the )?(?:required )?permission to access (?:this|the requested) model\b|\byour (?:organization|project) does not have access to (?:this|the requested) model\b|\bused all available credits\b|\bmonthly spending limit\b|\bprepayment credits are depleted\b|\binsufficient (?:credits|balance)\b)/i.test(v));
}
module.exports={explicitRefusal,explicitOperational403};
