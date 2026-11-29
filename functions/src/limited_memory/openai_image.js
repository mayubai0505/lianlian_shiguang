'use strict';
const {detectMime}=require('./gemini_image');
const MODELS=Object.freeze(['gpt-image-2.6-flare','gpt-image-2.6-sunburst']);
const QUALITIES=Object.freeze(['medium','high','xhigh','max']);
const SIZE='1152x2048';
function safeUsage(v){
 if(!v || typeof v!=='object')return null;
 const out={};
 for(const k of ['input_tokens','output_tokens','total_tokens','text_tokens','image_tokens','cached_tokens','cached_text_tokens','cached_image_tokens','promptTokenCount','candidatesTokenCount','totalTokenCount','thoughtsTokenCount'])if(Number.isSafeInteger(v[k])&&v[k]>=0)out[k]=v[k];
 for(const k of ['input_tokens_details','output_tokens_details'])if(v[k]&&typeof v[k]==='object')out[k]=safeUsage(v[k]);
 return out;
}
async function generateOpenAIImage({apiKey,input,prompt,model,quality='high',fetchImpl=fetch}){
 if(!MODELS.includes(model)||!QUALITIES.includes(quality))throw Error('Invalid OpenAI model or quality');
 if(typeof apiKey!=='string'||!apiKey.trim())throw Error('Missing OpenAI API key');
 if(!Buffer.isBuffer(input)||!input.length||input.length>5*1024*1024)throw Error('Invalid reference size');
 const mime=detectMime(input), ext={'image/png':'png','image/jpeg':'jpg','image/webp':'webp'}[mime];
 const form=new FormData();
 for(const [k,v] of Object.entries({model,prompt,quality,size:SIZE,n:'1',complexity:'high',output_format:'png'}))form.append(k,v);
 form.append('image',new Blob([input],{type:mime}),`reference.${ext}`);
 const started=Date.now();
 const response=await fetchImpl('https://api.openai.com/v1/images/edits',{method:'POST',headers:{Authorization:`Bearer ${apiKey.trim()}`},body:form,signal:AbortSignal.timeout(300000)});
 let data;try{data=await response.json();}catch(_){throw Error(`OpenAI HTTP ${response.status}: non-JSON`);}
 if(!response.ok){
  const err=data?.error||{};
  const known=['invalid_api_key','insufficient_quota','rate_limit_exceeded','model_not_found','content_policy_violation','invalid_value','unsupported_value','invalid_request_error','billing_hard_limit_reached','organization_verification_required','image_generation_user_error','moderation_blocked'];
  const code=known.includes(err.code)?err.code:known.includes(err.type)?err.type:'unknown';
  const param=['model','quality','size','image','prompt','complexity','output_format'].includes(err.param)?err.param:null;
  console.warn('[LM_OPENAI_HTTP]',{httpStatus:response.status,code,param,model,quality,size:SIZE,inputMime:mime,inputBytes:input.length,promptLength:prompt.length});
  throw Error(`OpenAI HTTP ${response.status}: ${code}${param?' ('+param+')':''}`);
 }
 const encoded=data?.data?.[0]?.b64_json;
 if(typeof encoded!=='string'||!encoded.length||encoded.length>16*1024*1024)throw Error('Missing or oversized OpenAI output');
 const bytes=Buffer.from(encoded,'base64');if(!bytes.length||bytes.length>12*1024*1024)throw Error('Unexpected output size');
 return {bytes,mimeType:detectMime(bytes),elapsedMs:Date.now()-started,usage:safeUsage(data.usage),model,quality,size:SIZE};
}
module.exports={generateOpenAIImage,MODELS,QUALITIES,SIZE,safeUsage};
