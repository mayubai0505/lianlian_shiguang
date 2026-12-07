'use strict';
const http2 = require('http2');
const crypto = require('crypto');
const HOSTS = {sandbox:'https://api.sandbox.push.apple.com',production:'https://api.push.apple.com'};
let cached = {jwt:null,at:0,identity:null};
function jwtToken(teamId,keyId,privateKey) {
  const now = Math.floor(Date.now()/1000);
  const identity = crypto.createHash('sha256').update(teamId+'\0'+keyId+'\0'+privateKey).digest('hex');
  if(cached.jwt && cached.identity===identity && now-cached.at<3000) return cached.jwt;
  const enc = o => Buffer.from(JSON.stringify(o)).toString('base64url');
  const body = enc({alg:'ES256',kid:keyId})+'.'+enc({iss:teamId,iat:now});
  const sig = crypto.sign('sha256',Buffer.from(body),{key:privateKey,dsaEncoding:'ieee-p1363'}).toString('base64url');
  cached = {jwt:body+'.'+sig,at:now,identity};
  return cached.jwt;
}
function environmentOrder(known, preferSandbox=false) {
  const first = Object.hasOwn(HOSTS,known) ? known : preferSandbox?'sandbox':'production';
  return [first,first==='sandbox'?'production':'sandbox'];
}
function reasonOf(result) {
  try { const reason=JSON.parse(result.body||'{}').reason; return typeof reason==='string' && /^[A-Za-z0-9_]{1,80}$/.test(reason)?reason:'unknown'; }
  catch (_) { return 'unknown'; }
}
async function deliverToken({token,knownEnvironment,preferSandbox=false,sendRequest}) {
  const order=environmentOrder(knownEnvironment,preferSandbox);
  const first=await sendRequest(order[0],token);
  if(first.status===200) return {ok:true,environment:order[0],attempts:[{environment:order[0],status:200,reason:'accepted'}]};
  const attempts=[{environment:order[0],status:first.status,reason:reasonOf(first)}];
  // Only a definitive rejection may be retried at the other endpoint. Never
  // retry a timeout, ambiguous transport failure, auth failure, or accepted push.
  // A token that was already known to work in one environment is not probed.
  if (!Object.hasOwn(HOSTS,knownEnvironment) && first.status===400 && reasonOf(first)==='BadDeviceToken') {
    const second=await sendRequest(order[1],token);
    attempts.push({environment:order[1],status:second.status,reason:second.status===200?'accepted':reasonOf(second)});
    if(second.status===200) return {ok:true,environment:order[1],attempts};
  }
  return {ok:false,attempts};
}
function createTransport({bundleId,bearer,payload}) {
  const clients=new Map();
  const content=JSON.stringify({aps:{},...payload});
  function sendRequest(environment,token) {
    return new Promise(resolve=>{
      let req, timer, status=0, body='', settled=false;
      const finish=(result)=>{if(settled)return;settled=true;clearTimeout(timer);resolve(result);};
      try {
        let client=clients.get(environment);
        if(!client || client.closed || client.destroyed){
          client=http2.connect(HOSTS[environment]);
          client.on('error',()=>{}); // individual stream reports the failure; never log token/headers
          clients.set(environment,client);
        }
        req=client.request({':method':'POST',':path':`/3/device/${token}`,
          'apns-topic':`${bundleId}.voip`,'apns-push-type':'voip','apns-priority':'10',
          'apns-expiration':`${Math.floor(Date.now()/1000)+30}`,
          authorization:`bearer ${bearer}`,'content-type':'application/json'});
        timer=setTimeout(()=>{finish({status:0,body:'{"reason":"TransportTimeout"}'});try{req.close(http2.constants.NGHTTP2_CANCEL);}catch(_){}},8000);
        req.on('response',headers=>{status=Number(headers[':status']||0);});
        req.on('data',chunk=>{if(body.length<2048)body+=chunk;});
        req.on('end',()=>finish({status,body}));
        req.on('error',()=>finish({status:0,body:'{"reason":"TransportError"}'}));
        req.on('close',()=>finish({status:0,body:'{"reason":"StreamClosed"}'}));
        req.end(content);
      } catch (_) {finish({status:0,body:'{"reason":"TransportError"}'});}
    });
  }
  return {sendRequest,close(){for(const client of clients.values()){try{client.destroy();}catch(_){}}}};
}
async function sendVoipToUser({db,userId,payload,logger}) {
  const names=['APPLE_VOIP_APNS_PRIVATE_KEY','APPLE_VOIP_TEAM_ID','APPLE_VOIP_KEY_ID','APPLE_VOIP_BUNDLE_ID'];
  const missing=names.filter(n=>!String(process.env[n]||'').trim());
  if(missing.length){logger.warn('ROLE_AGREEMENT_IOS_CONFIG_MISSING',{missing});return {successCount:0,configured:false};}
  const privateKey=process.env.APPLE_VOIP_APNS_PRIVATE_KEY.replace(/\\n/g,'\n');
  const teamId=process.env.APPLE_VOIP_TEAM_ID.trim(),keyId=process.env.APPLE_VOIP_KEY_ID.trim(),bundleId=process.env.APPLE_VOIP_BUNDLE_ID.trim();
  const tokens=await db.collection('role_voip_tokens').doc(userId).collection('devices').limit(20).get();
  const docs=tokens.docs.filter(d=>/^[a-f0-9]{64,256}$/.test(d.data()?.token||''));
  if(!docs.length){logger.info('ROLE_AGREEMENT_IOS_NO_TOKEN',{tokenCount:0});return {successCount:0,configured:true};}
  let bearer;
  try {bearer=jwtToken(teamId,keyId,privateKey);} catch(_){logger.warn('ROLE_AGREEMENT_IOS_SIGN_FAILED');return {successCount:0,configured:true};}
  const transport=createTransport({bundleId,bearer,payload});
  let successCount=0;
  try {
    // Bound parallelism and keep the original maximum of 20 registered devices.
    for(let i=0;i<docs.length;i+=5) await Promise.all(docs.slice(i,i+5).map(async doc=>{
      const data=doc.data();
      const outcome=await deliverToken({token:data.token,knownEnvironment:data.apnsEnvironment,
        preferSandbox:process.env.APPLE_VOIP_APNS_SANDBOX==='true',sendRequest:transport.sendRequest});
      for(const attempt of outcome.attempts){
        if(attempt.status===200) logger.info('ROLE_AGREEMENT_IOS_APNS_ACCEPTED',attempt);
        else logger.warn('VoIP APNs delivery rejected',attempt);
      }
      if(outcome.ok){
        successCount++;
        if(data.apnsEnvironment!==outcome.environment){
          // update, not set: never resurrect a token removed in the meantime.
          try{await doc.ref.update({apnsEnvironment:outcome.environment});}
          catch(_){logger.warn('ROLE_AGREEMENT_IOS_ENV_CACHE_FAILED');}
        }
      }
      // Do not delete any token on a push rejection. In particular, environment
      // mismatch or topic configuration errors must never erase valid devices.
    }));
  } finally {transport.close();}
  logger.info('ROLE_AGREEMENT_IOS_APNS_RESULT',{tokenCount:docs.length,successCount});
  return {successCount,configured:true};
}
module.exports={sendVoipToUser,environmentOrder,deliverToken};
