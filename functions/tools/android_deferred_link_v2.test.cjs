'use strict';
// Run against the actual project after applying V2. No network or billing calls.
const {test}=require('node:test');
const assert=require('node:assert/strict'),fs=require('node:fs'),vm=require('node:vm');
const patch=require('./apply_android_deferred_link_v2.cjs');
const share=fs.readFileSync('functions/src/sharing/public_work_share.js','utf8');
const dart=fs.readFileSync('lib/services/shared_work_links.dart','utf8');
const pub=fs.readFileSync('pubspec.yaml','utf8');
const ctx=vm.createContext({URLSearchParams,encodeURIComponent});
vm.runInContext(share.slice(share.indexOf('const ANDROID_PLAY_STORE='),share.indexOf('function render(')),ctx);
for(const type of ['character','world']){
 test(type+' install referrer round trip',()=>{
  const id='Example_123-xyz';const url=vm.runInContext(`androidWorkInstallUrl('${type}','${id}')`,ctx);const u=new URL(url);
  assert.equal(u.origin,'https://play.google.com');assert.equal(u.searchParams.get('id'),'com.yubaimo.lianlian_shiguang');
  const r=new URLSearchParams(u.searchParams.get('referrer'));assert.equal(r.get('ll_work'),'1');assert.equal(r.get('shareType'),type);assert.equal(r.get('shareId'),id);assert.equal([...r].length,3);
 });
 test(type+' intent fallback retains work',()=>{
  const id='Example_123-xyz';const intent=vm.runInContext(`androidWorkIntent('${type}','${id}')`,ctx);
  assert.ok(intent.startsWith(`intent://lianlianshiguang.web.app/${type}/${id}#Intent;`));assert.equal(decodeURIComponent(intent.split('S.browser_fallback_url=')[1].split(';end')[0]),vm.runInContext(`androidWorkInstallUrl('${type}','${id}')`,ctx));
 });
}
test('invalid type and id rejected',()=>{assert.throws(()=>vm.runInContext(`androidWorkInstallUrl('private','a')`,ctx));assert.throws(()=>vm.runInContext(`androidWorkInstallUrl('character','../bad')`,ctx));});
test('patches idempotent',()=>{assert.equal(patch.patchShare(share),share);assert.equal(patch.patchDart(dart),dart);assert.equal(patch.patchPub(pub),pub);});
test('Dart static integration anchors',()=>{assert.ok(dart.includes('if (defaultTargetPlatform == TargetPlatform.android)'));assert.ok(dart.includes('AndroidPlayInstallReferrer.installReferrer'));assert.ok(dart.includes('if (_directWorkSeen || pending.value != null)'));assert.ok(dart.includes('if (_installWorkUri == target.uri.toString()) _consumeInstallWork();'));});
