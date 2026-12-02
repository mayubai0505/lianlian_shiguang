'use strict';
// Incremental patch for existing Public Work Links V2 / character details V3.
// Run from the project root. No changes to chat, billing, or database rules.
const fs = require('node:fs');
const path = require('node:path');
const file = 'functions/src/sharing/public_work_share.js';
const marker = 'ANDROID_SHARE_CTA_V1';
const pkg = 'com.yubaimo.lianlian_shiguang';
const host = 'lianlianshiguang.web.app';
const edits = [
  ['function render(type,id,d,zh){', `// ${marker}: package-targeted Android Intent, invoked only by a direct user click.\nconst ANDROID_PLAY_STORE='https://play.google.com/store/apps/details?id=${pkg}';\nfunction androidWorkIntent(type,id){\n  if(!['character','world'].includes(type)||!/^[A-Za-z0-9_-]{1,160}$/.test(id))throw new Error('Invalid work target');\n  return \`intent://${host}/\${type}/\${encodeURIComponent(id)}#Intent;scheme=https;package=${pkg};S.browser_fallback_url=\${encodeURIComponent(ANDROID_PLAY_STORE)};end\`;\n}\nfunction render(type,id,d,zh,android=false){`],
  ['const start=`/?shareType=${type}&shareId=${encodeURIComponent(id)}&shareStart=1`;', 'const start=android?androidWorkIntent(type,id):`/?shareType=${type}&shareId=${encodeURIComponent(id)}&shareStart=1`;'],
  ["${zh?'登入即可開啟故事！':'Sign in to begin your story!'}", "${android?(zh?'已安裝 App 將開啟作品介紹；尚未安裝請前往 Google Play。':'Open the work in the app, or install it from Google Play.'):(zh?'登入即可開啟故事！':'Sign in to begin your story!')}"],
  ["${zh?(type==='world'?'踏入世界':'開啟劇情'):(type==='world'?'Enter world':'Start story')}", "${android?(zh?'開啟戀戀拾光 App':'Open LianLian app'):(zh?(type==='world'?'踏入世界':'開啟劇情'):(type==='world'?'Enter world':'Start story'))}"],
  ['<a class="secondary" href="/download/">${zh?\'下載戀戀拾光 App\':\'Download the app\'}</a>', '<a class="secondary" href="${esc(android?ANDROID_PLAY_STORE:\'/download/\')}">${android?(zh?\'前往 Google Play\':\'Open Google Play\'):(zh?\'下載戀戀拾光 App\':\'Download the app\')}</a>'],
  ["return res.type('html').send(render(type,id,result,zh));", "const android=/\\bAndroid\\b/i.test(req.get('user-agent')||'');return res.type('html').send(render(type,id,result,zh,android));"],
];
function patch(original){
  const crlf=original.includes('\r\n');let code=original.replace(/\r\n/g,'\n');
  if(code.includes(marker)){
    if(!edits.every(([,next])=>code.includes(next)))throw new Error('Incomplete or changed V1 patch; inspect before retry');
    return original;
  }
  for(const [old,next] of edits){if(code.split(old).length!==2)throw new Error('Anchor mismatch: '+old.slice(0,100));code=code.replace(old,()=>next);}
  return crlf?code.replace(/\n/g,'\r\n'):code;
}
function preflight(){
  const manifest=fs.readFileSync('android/app/src/main/AndroidManifest.xml','utf8');
  const main=manifest.match(/<activity\b[^>]*\bandroid:name="\.MainActivity"[^>]*>[\s\S]*?<\/activity>/);
  if(!main||!main[0].includes('android:exported="true"'))throw new Error('MainActivity not exported');
  for(const type of ['character','world']){
    const filters=[...main[0].matchAll(/<intent-filter\b[^>]*>[\s\S]*?<\/intent-filter>/g)].map(m=>m[0]);
    if(!filters.some(f=>f.includes('android.intent.action.VIEW')&&f.includes('android.intent.category.BROWSABLE')&&f.includes('android.intent.category.DEFAULT')&&f.includes('android:scheme="https"')&&f.includes(`android:host="${host}"`)&&f.includes(`android:pathPrefix="/${type}/"`)))throw new Error('Missing MainActivity '+type+' HTTPS intent filter. Apply Android App Links patch first.');
  }
  const dart=fs.readFileSync('lib/services/shared_work_links.dart','utf8');
  if(!dart.includes(host)||!dart.includes('uriLinkStream')||!dart.includes('SharedWorkTarget.parse'))throw new Error('Shared work native listener not found');
  console.log('Native source preflight OK (installed APK not verified).');
}
if(require.main===module){try{
  preflight();
  const original=fs.readFileSync(file,'utf8');const next=patch(original);
  // Compile without requiring firebase modules or running the handler.
  new (require('node:vm').Script)(next,{filename:file});
  if(process.argv.includes('--check')){console.log('PATCH CHECK OK: '+(next===original?'already applied':'ready'));}
  else if(next===original){console.log('PATCH OK: already applied');}
  else{const backup=path.join('patch_backups','android_share_cta_v1_'+Date.now(),file);fs.mkdirSync(path.dirname(backup),{recursive:true});fs.writeFileSync(backup,original);fs.writeFileSync(file,next);console.log('PATCH OK: '+file+'; backup: '+backup);}
}catch(e){console.error('PATCH STOP: '+e.message);process.exitCode=1;}}
module.exports={patch};
