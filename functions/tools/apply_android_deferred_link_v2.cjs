'use strict';
// Android Play deferred work links. Incremental, checked anchors, backup on apply.
const fs=require('node:fs'),path=require('node:path'),vm=require('node:vm');
const {patch:patchCta}=require('./apply_android_share_cta_v1.cjs');
const JS='functions/src/sharing/public_work_share.js',DART='lib/services/shared_work_links.dart',PUB='pubspec.yaml';
const MARK='ANDROID_DEFERRED_WORK_LINK_V2';
function replace(s,a,b){if(s.split(a).length!==2)throw new Error('Anchor mismatch: '+a.slice(0,120));return s.replace(a,()=>b);}
function patchShare(original){
 const crlf=original.includes('\r\n');let s=original.replace(/\r\n/g,'\n');
 if(s.includes(MARK)){if(!s.includes('androidWorkInstallUrl(type,id)')||!s.includes('shareId='))throw new Error('Incomplete deferred share patch');return original;}
 if(!s.includes('ANDROID_SHARE_CTA_V1'))s=patchCta(s);
 s=replace(s,'function androidWorkIntent(type,id){',`// ${MARK}: use Play install referrer to carry only the public work identifier.
function androidWorkInstallUrl(type,id){
  if(!['character','world'].includes(type)||!/^[A-Za-z0-9_-]{1,160}$/.test(id))throw new Error('Invalid work target');
  const referrer=new URLSearchParams({ll_work:'1',shareType:type,shareId:id}).toString();
  return ANDROID_PLAY_STORE+'&referrer='+encodeURIComponent(referrer);
}
function androidWorkIntent(type,id){`);
 s=replace(s,'encodeURIComponent(ANDROID_PLAY_STORE)};end','encodeURIComponent(androidWorkInstallUrl(type,id))};end');
 s=replace(s,"esc(android?ANDROID_PLAY_STORE:'/download/')","esc(android?androidWorkInstallUrl(type,id):'/download/')");
 new vm.Script(s,{filename:JS});return crlf?s.replace(/\n/g,'\r\n'):s;
}
const fields=`  // ${MARK}: one durable public-work target, independent of login state.
  static const _installWorkKey = 'shared_work_install_referrer_v2';
  static const _installWorkDone = 'done';
  static bool _directWorkSeen = false;
  static SharedPreferences? _installPrefs;
  static String? _installWorkUri;

  static void _consumeInstallWork() {
    final prefs = _installPrefs;
    if (prefs == null || _installWorkUri == null) return;
    _installWorkUri = null;
    unawaited(prefs.setString(_installWorkKey, _installWorkDone).then<void>((_) {}, onError: (Object _) {
      debugPrint('Deferred work consumption not persisted');
    }));
  }

  static SharedWorkTarget? _parseInstallWork(String? raw) {
    if (raw == null || raw.isEmpty || raw.length > 2048) return null;
    try {
      final params = Uri.splitQueryString(raw);
      if (params['ll_work'] != '1') return null;
      final type = params['shareType'];
      final id = params['shareId'];
      if ((type != 'character' && type != 'world') || id == null ||
          !RegExp(r'^[A-Za-z0-9_-]{1,160}$').hasMatch(id)) return null;
      return SharedWorkTarget.parse(Uri.https(sharedWorkHost, '/$type/$id'));
    } catch (_) { return null; }
  }

  static Future<void> _restoreInstallWork() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _installPrefs = prefs;
      final saved = prefs.getString(_installWorkKey);
      if (saved == _installWorkDone) return;
      // A direct work link always wins over a first-install referral.
      if (_directWorkSeen) {
        await prefs.setString(_installWorkKey, _installWorkDone);
        return;
      }
      SharedWorkTarget? target;
      if (saved != null) {
        final uri = Uri.tryParse(saved);
        if (uri != null) target = SharedWorkTarget.parse(uri);
      } else {
        // Native plugin is invoked on Android only; timeout never blocks app startup.
        final details = await AndroidPlayInstallReferrer.installReferrer
            .timeout(const Duration(seconds: 8));
        target = _parseInstallWork(details.installReferrer);
      }
      if (target == null || _directWorkSeen || pending.value != null) {
        await prefs.setString(_installWorkKey, _installWorkDone);
        return;
      }
      final uri = target.uri.toString();
      // Persist before presenting so a restart during sign-in retains the work.
      await prefs.setString(_installWorkKey, uri);
      _installWorkUri = uri;
      if (_directWorkSeen || pending.value != null) {
        _consumeInstallWork();
        return;
      }
      pending.value = target;
      debugPrint('Deferred public work ready');
    } catch (_) {
      // Play Store unavailable / transient failure: normal app launch remains usable.
      // No completion marker for a failed read; retry at a later cold launch.
      debugPrint('Deferred work unavailable; normal startup');
    }
  }
`;
function patchDart(original){const crlf=original.includes('\r\n');let s=original.replace(/\r\n/g,'\n');
 if(s.includes(MARK)){if(!s.includes('_restoreInstallWork()')||!s.includes('_consumeInstallWork();')||!s.includes('AndroidPlayInstallReferrer.installReferrer'))throw new Error('Incomplete Dart deferred patch');return original;}
 s=replace(s,"import 'package:app_links/app_links.dart';","import 'package:app_links/app_links.dart';\nimport 'package:android_play_install_referrer/android_play_install_referrer.dart';\n"+(s.includes("import 'package:shared_preferences/shared_preferences.dart';")?'':"import 'package:shared_preferences/shared_preferences.dart';"));
 s=replace(s,'  static bool _initialized = false;','  static bool _initialized = false;\n'+fields);
 s=replace(s,'          if (target != null) pending.value = target;',`          if (target != null) {
            _directWorkSeen = true;
            _consumeInstallWork();
            pending.value = target;
          }`);
 s=replace(s,"      } catch (e) { debugPrint('Shared work links unavailable: $e'); }",`      } catch (e) { debugPrint('Shared work links unavailable: $e'); }
      if (defaultTargetPlatform == TargetPlatform.android) {
        unawaited(_restoreInstallWork());
      }`);
 s=replace(s,'      pending.value = null;\n      if (kIsWeb)',`      if (_installWorkUri == target.uri.toString()) _consumeInstallWork();
      pending.value = null;
      if (kIsWeb)`);
 return crlf?s.replace(/\n/g,'\r\n'):s;
}
function patchPub(original){if(/^\s{2}android_play_install_referrer\s*:/m.test(original))return original;
 const eol=original.includes('\r\n')?'\r\n':'\n';return replace(original,eol+'dependencies:'+eol,eol+'dependencies:'+eol+'  android_play_install_referrer: 0.4.0'+eol);}
function run(check){
 const main=fs.readFileSync('lib/main.dart','utf8'),home=fs.readFileSync('lib/screens/main_page.dart','utf8');
 if(!main.includes('SharedWorkLinks.init()')||!home.includes('SharedWorkLinks.take()')||!home.includes('SharedWorkLinks.open('))throw new Error('Existing shared-work startup/navigation not found; apply shared work V2 first.');
 const manifest=fs.readFileSync('android/app/src/main/AndroidManifest.xml','utf8');
 for(const type of ['character','world'])if(!manifest.includes(`android:pathPrefix="/${type}/"`))throw new Error('Missing Android HTTPS path '+type);
 const changes=[];for(const [file,fn] of [[JS,patchShare],[DART,patchDart],[PUB,patchPub]]){const orig=fs.readFileSync(file,'utf8'),next=fn(orig);if(orig!==next)changes.push({file,orig,next});}
 if(check){console.log('PATCH CHECK OK: '+changes.length+' files ready; no writes');return;}
 if(!changes.length){console.log('PATCH OK: already applied');return;}
 const backup=path.join('patch_backups','android_deferred_v2_'+Date.now());
 for(const c of changes){const p=path.join(backup,c.file);fs.mkdirSync(path.dirname(p),{recursive:true});fs.writeFileSync(p,c.orig);}
 const written=[];try{for(const c of changes){written.push(c);fs.writeFileSync(c.file,c.next);}}catch(e){for(const c of written)fs.writeFileSync(c.file,c.orig);throw e;}
 console.log('PATCH OK: '+changes.length+' files; backup '+backup+'; run flutter pub get and analyze.');
}
if(require.main===module){try{run(process.argv.includes('--check'));}catch(e){console.error('PATCH STOP: '+e.message);process.exitCode=1;}}
module.exports={patchShare,patchDart,patchPub};
