import 'dart:async';
import 'dart:convert';
import 'package:app_links/app_links.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:share_plus/share_plus.dart';
import '../screens/character_model.dart';
import '../screens/character_profile_page.dart';
import '../screens/world_discovery_page.dart';
import 'app_constants.dart';
import 'toast_utils.dart';
import 'shared_work_url_stub.dart' if (dart.library.js_interop) 'shared_work_url_web.dart' as browser;

const sharedWorkHost = 'lianlianshiguang.web.app';
class SharedWorkTarget {
  const SharedWorkTarget(this.type, this.id, {this.start = false});
  final String type, id;
  final bool start;
  Uri get uri => Uri.https(sharedWorkHost, '/$type/$id');
  static SharedWorkTarget? parse(Uri uri, {bool webEntry = false}) {
    if (uri.scheme != 'https' && !(webEntry && kDebugMode && uri.scheme == 'http')) return null;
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
  static void init() {
    if (_initialized) return;
    _initialized = true;
    if (kIsWeb) {
      pending.value = SharedWorkTarget.parse(Uri.base, webEntry: true);
    } else {
      try {
        _subscription = AppLinks().uriLinkStream.listen((uri) {
          final target = SharedWorkTarget.parse(uri);
          if (target != null) pending.value = target;
        }, onError: (Object error) { debugPrint('Shared work link unavailable: $error'); });
      } catch (e) { debugPrint('Shared work links unavailable: $e'); }
    }
  }
  static SharedWorkTarget? take() {
    final target = pending.value;
    if (target != null) {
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
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(sharedWorkZh(context) ? '作品目前無法開啟，可能已下架或網路異常。' : 'This work is unavailable. Please try again.')));
    }
  }
}
bool sharedWorkZh(BuildContext c) => Localizations.localeOf(c).languageCode == 'zh';
String sharedWorkUrl(String type, String id) => Uri.https(sharedWorkHost,'/$type/$id').toString();
Widget sharedWorkShareActions(BuildContext context, String url, String message) {
  final zh = sharedWorkZh(context);
  return Wrap(alignment: WrapAlignment.center, spacing: 10, children: [
    TextButton.icon(style: TextButton.styleFrom(foregroundColor: Colors.white), icon: const Icon(Icons.link), label: Text(zh?'分享連結':'Share link'), onPressed: () async {
      final box = context.findRenderObject();
      final origin = box is RenderBox && box.hasSize ? box.localToGlobal(Offset.zero) & box.size : null;
      try { await SharePlus.instance.share(ShareParams(text: message,sharePositionOrigin: origin)); } catch (_) { if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(zh?'分享失敗，請複製網址':'Share failed; copy the link instead.'))); }
    }),
    TextButton.icon(style: TextButton.styleFrom(foregroundColor: Colors.white), icon: const Icon(Icons.copy), label: Text(zh?'複製網址':'Copy link'), onPressed: () async {
      try { await Clipboard.setData(ClipboardData(text:url)); if(context.mounted) ToastUtils.showCenterToast(context, zh?'已複製作品網址':'Link copied'); } catch (_) { if(context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text(zh?'無法複製網址':'Unable to copy link'))); }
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
  List<Widget> _details(BuildContext context, Map<String,dynamic> d, bool zh) {
    String value(String key) => (d[key] ?? '').toString().trim();
    if (widget.target.type != 'character') return [Text(value('description'))];
    final story = value('initialStory');
    final first = value('firstLine');
    final summary = value('description');
    final intro = value('introduction').isNotEmpty ? value('introduction') : (summary != story && summary != first ? summary : '');
    final sections = <MapEntry<String,String>>[
      MapEntry(zh?'角色簡介':'Character introduction', intro),
      MapEntry(zh?'初始故事':'Opening story', story),
      MapEntry(zh?'角色第一句話':'Character’s first line', first),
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
  @override Widget build(BuildContext context){final zh=sharedWorkZh(context);return Scaffold(appBar:AppBar(title:const Text('戀戀拾光'),leading:IconButton(icon:const Icon(Icons.close),onPressed:(){SharedWorkLinks.take();})),body:FutureBuilder<Map<String,dynamic>>(future:_data,builder:(context,s){if(s.connectionState!=ConnectionState.done)return const Center(child:CircularProgressIndicator());if(!s.hasData)return Center(child:Column(mainAxisSize:MainAxisSize.min,children:[Text(zh?'作品暫時無法開啟':'Work unavailable'),TextButton(onPressed:()=>setState(()=>_data=_fetch()),child:Text(zh?'重試':'Retry'))]));final d=s.data!;return Center(child:ConstrainedBox(constraints:const BoxConstraints(maxWidth:680),child:ListView(padding:const EdgeInsets.all(20),children:[if((d['image']??'').toString().isNotEmpty)ClipRRect(borderRadius:BorderRadius.circular(20),child:Image.network(d['image'].toString(),height:280,fit:BoxFit.contain,errorBuilder:(_,__,___)=>const SizedBox.shrink())),const SizedBox(height:20),Text((d['name']??'').toString(),style:Theme.of(context).textTheme.headlineMedium),if((d['creatorName']??'').toString().isNotEmpty)Text((d['creatorName']).toString()),if(d['tags'] is List)Wrap(spacing:6,children:[for(final tag in d['tags']) Chip(label:Text(tag.toString()))]),const SizedBox(height:12),..._details(context,d,zh),const SizedBox(height:24),Text(zh?'登入即可開啟故事！':'Sign in to begin your story!'),FilledButton(onPressed:()=>SharedWorkLinks.requestStart(widget.target),child:Text(zh?(widget.target.type=='world'?'踏入世界':'開啟劇情'):'Start story'))]))); }));}
}
