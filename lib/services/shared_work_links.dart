import 'dart:async';
import 'dart:convert';
import 'package:app_links/app_links.dart';
import 'package:android_play_install_referrer/android_play_install_referrer.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import '../screens/character_model.dart';
import '../screens/character_profile_page.dart';
import '../screens/world_discovery_page.dart';
import 'app_constants.dart';
import '../l10n/generated/app_localizations.dart';
import 'toast_utils.dart';
import 'shared_work_url_stub.dart' if (dart.library.js_interop) 'shared_work_url_web.dart' as browser;

const sharedWorkHost = 'lianlianshiguang.web.app';
const _iosWorkHost = 'lianlianshiguang.firebaseapp.com';
class SharedWorkTarget {
  const SharedWorkTarget(this.type, this.id, {this.start = false});
  final String type, id;
  final bool start;
  Uri get uri => Uri.https(sharedWorkHost, '/$type/$id');
  static SharedWorkTarget? parse(Uri uri, {bool webEntry = false}) {
    if (uri.scheme != 'https' && !(webEntry && kDebugMode && uri.scheme == 'http')) return null;
    // iOS CTA uses a different host to leave Safari via Universal Links.
    if (!webEntry && uri.scheme == 'https' && uri.host == _iosWorkHost &&
        uri.userInfo.isEmpty && uri.port == 443) {
      final parts = uri.pathSegments;
      if (parts.length != 3 || parts[0] != 'open' ||
          (parts[1] != 'character' && parts[1] != 'world') ||
          !RegExp(r'^[A-Za-z0-9_-]{1,160}$').hasMatch(parts[2])) return null;
      return SharedWorkTarget(parts[1], parts[2]);
    }
    if (uri.host != sharedWorkHost && !(webEntry && kDebugMode && (uri.host == 'localhost' || uri.host == '127.0.0.1'))) return null;
    final segments = uri.pathSegments.where((s) => s.isNotEmpty).toList();
    final type = webEntry && segments.isEmpty ? uri.queryParameters['shareType'] : (segments.length == 2 ? segments[0] : null);
    final id = webEntry && segments.isEmpty ? uri.queryParameters['shareId'] : (segments.length == 2 ? segments[1] : null);
    if ((type != 'character' && type != 'world') || id == null || !RegExp(r'^[A-Za-z0-9_-]{1,160}$').hasMatch(id)) return null;
    return SharedWorkTarget(type!, id, start: webEntry && segments.isEmpty && uri.queryParameters['shareStart'] == '1');
  }
}
class SharedWorkLinks {
  static final pending = ValueNotifier<SharedWorkTarget?>(null);
  static StreamSubscription<Uri>? _subscription;
  static bool _initialized = false;
  // ANDROID_DEFERRED_WORK_LINK_V2: one durable public-work target, independent of login state.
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

  static void init() {
    if (_initialized) return;
    _initialized = true;
    if (kIsWeb) {
      pending.value = SharedWorkTarget.parse(Uri.base, webEntry: true);
    } else {
      try {
        _subscription = AppLinks().uriLinkStream.listen((uri) {
          final target = SharedWorkTarget.parse(uri);
          if (target != null) {
            _directWorkSeen = true;
            _consumeInstallWork();
            pending.value = target;
          }
        }, onError: (Object error) { debugPrint('Shared work link unavailable: $error'); });
      } catch (e) { debugPrint('Shared work links unavailable: $e'); }
      if (defaultTargetPlatform == TargetPlatform.android) {
        unawaited(_restoreInstallWork());
      }
    }
  }
  static SharedWorkTarget? take() {
    final target = pending.value;
    if (target != null) {
      if (_installWorkUri == target.uri.toString()) _consumeInstallWork();
      pending.value = null;
      if (kIsWeb) browser.clearSharedWorkUrl();
    }
    return target;
  }
  static void requestStart(SharedWorkTarget t) => pending.value = SharedWorkTarget(t.type,t.id,start:true);
  static Future<void> open(BuildContext context, SharedWorkTarget t) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;
    bool current() => context.mounted && FirebaseAuth.instance.currentUser?.uid == uid;
    try {
      final ref = FirebaseFirestore.instance.collection('artifacts').doc(AppConfig.appId).collection(t.type == 'world' ? 'public_worlds' : 'public_characters').doc(t.id);
      final snap = await ref.get(const GetOptions(source: Source.server));
      final d = snap.data();
      if (!current()) return;
      final available = d != null && d['isPublic'] == true && d['isDraft'] != true && (t.type == 'world' ? d['status'] == 'public' && d['publicPlayable'] == true : (d['status'] == null || d['status'] == '' || d['status'] == 'published') && d['isCompleted'] != false);
      if (!available) throw StateError('unavailable');
      if (t.type == 'world') {
        Navigator.of(context, rootNavigator: true).push(MaterialPageRoute(builder: (_) => WorldDiscoveryPage(worldId: t.id, startSharedStory: t.start)));
      } else {
        final character = await Character.fromFirestoreAsync(snap);
        if (!current()) return;
        Navigator.of(context, rootNavigator: true).push(MaterialPageRoute(builder: (_) => CharacterProfilePage(character: character, characterId: t.id, analyticsSource: 'shared_link', startSharedStory: t.start)));
      }
    } catch (e) {
      if (!current()) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(AppLocalizations.of(context)!.sharedWorkUnavailable)));
    }
  }
}
bool sharedWorkZh(BuildContext c) => Localizations.localeOf(c).languageCode == 'zh';
String sharedWorkUrl(String type, String id) => Uri.https(sharedWorkHost,'/$type/$id').toString();
// SHARED_WORK_COPY_LINK_ONLY
Widget sharedWorkShareActions(BuildContext context, String url, String message) {
  final l10n = AppLocalizations.of(context)!;
  return Wrap(alignment: WrapAlignment.center, spacing: 10, children: [
    TextButton.icon(style: TextButton.styleFrom(foregroundColor: Colors.white), icon: const Icon(Icons.copy), label: Text(l10n.sharedWorkCopyLink), onPressed: () async {
      try { await Clipboard.setData(ClipboardData(text:url)); if(context.mounted) ToastUtils.showCenterToast(context, l10n.sharedWorkCopied); } catch (_) { if(context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text(l10n.sharedWorkCopyFailed))); }
    }),
  ]);
}
class SharedWorkGuestPage extends StatefulWidget {
  const SharedWorkGuestPage({super.key, required this.target});
  final SharedWorkTarget target;
  @override State<SharedWorkGuestPage> createState()=>_SharedWorkGuestPageState();
}
// PUBLIC_CHARACTER_DETAIL_V3
class _SharedWorkGuestPageState extends State<SharedWorkGuestPage> {
  List<Widget> _details(BuildContext context, Map<String,dynamic> d, AppLocalizations l10n) {
    String value(String key) => (d[key] ?? '').toString().trim();
    if (widget.target.type != 'character') return [Text(value('description'))];
    final story = value('initialStory');
    final first = value('firstLine');
    final summary = value('description');
    final intro = value('introduction').isNotEmpty ? value('introduction') : (summary != story && summary != first ? summary : '');
    final sections = <MapEntry<String,String>>[
      MapEntry(l10n.characterProfileCharacterIntro, intro),
      MapEntry(l10n.field_initial_story, story),
      MapEntry(l10n.first_line_label, first),
    ];
    final theme = Theme.of(context);
    return [for(final section in sections) if(section.value.isNotEmpty) ...[
      const SizedBox(height: 20), const Divider(),
      Text(section.key, style: theme.textTheme.titleMedium?.copyWith(color: theme.colorScheme.primary, fontWeight: FontWeight.w600)),
      const SizedBox(height: 8),
      SelectableText(section.value, style: theme.textTheme.bodyMedium?.copyWith(height: 1.8)),
    ]];
  }
  late Future<Map<String,dynamic>> _data;
  Future<Map<String,dynamic>> _fetch() async {
    final response=await http.get(widget.target.uri.replace(queryParameters:{'format':'json'})).timeout(const Duration(seconds:15));
    if(response.statusCode!=200) throw StateError('unavailable');
    return Map<String,dynamic>.from(jsonDecode(utf8.decode(response.bodyBytes)) as Map);
  }
  @override void initState(){super.initState();_data=_fetch();}
  @override Widget build(BuildContext context){final l10n=AppLocalizations.of(context)!;return Scaffold(appBar:AppBar(title:Text(l10n.app_name),leading:IconButton(icon:const Icon(Icons.close),onPressed:(){SharedWorkLinks.take();})),body:FutureBuilder<Map<String,dynamic>>(future:_data,builder:(context,s){if(s.connectionState!=ConnectionState.done)return const Center(child:CircularProgressIndicator());if(!s.hasData)return Center(child:Column(mainAxisSize:MainAxisSize.min,children:[Text(l10n.sharedWorkUnavailable),TextButton(onPressed:()=>setState(()=>_data=_fetch()),child:Text(l10n.world_timeline_retry1))]));final d=s.data!;return Center(child:ConstrainedBox(constraints:const BoxConstraints(maxWidth:680),child:ListView(padding:const EdgeInsets.all(20),children:[if((d['image']??'').toString().isNotEmpty)ClipRRect(borderRadius:BorderRadius.circular(20),child:Image.network(d['image'].toString(),height:280,fit:BoxFit.contain,errorBuilder:(_,__,___)=>const SizedBox.shrink())),const SizedBox(height:20),Text((d['name']??'').toString(),style:Theme.of(context).textTheme.headlineMedium),if((d['creatorName']??'').toString().isNotEmpty)Text((d['creatorName']).toString()),if(d['tags'] is List)Wrap(spacing:6,children:[for(final tag in d['tags']) Chip(label:Text(tag.toString()))]),const SizedBox(height:12),..._details(context,d,l10n),const SizedBox(height:24),Text(l10n.sharedWorkSignIn),FilledButton(onPressed:()=>SharedWorkLinks.requestStart(widget.target),child:Text(widget.target.type=='world'?l10n.sharedWorkEnterWorld:l10n.start_story_btn))]))); }));}
}
