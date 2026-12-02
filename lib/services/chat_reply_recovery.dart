import 'dart:async';
import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

/// Shared read-only reconciliation. No retry in this class ever calls a writer.
/// Local storage contains request IDs and timestamps only, never chat contents.
class PendingChatReply {
  const PendingChatReply(this.id, this.startedAt);
  final String id;
  final int startedAt;
}

class ChatReplyRecovery {
  static final _uri = Uri.parse('https://asia-east1-lianlianshiguang.cloudfunctions.net/getAiResponse');
  static const _waitMs = 390000;
  static final Map<String, PendingChatReply> _local = {};
  static final Map<String, Future<void>> _writes = {};
  static String _key(String uid, String kind, String sid) => 'chat_reply_pending_v1_${jsonEncode([uid, kind, sid])}';
  static Future<void> _write(String key, Future<void> Function() work) async {
    final previous = _writes[key] ?? Future<void>.value();
    final next = previous.then((_) => work()).catchError((Object _) {});
    _writes[key] = next;
    await next;
    if (identical(_writes[key], next)) _writes.remove(key);
  }
  static Future<PendingChatReply?> pending(String uid, String kind, String sid) async {
    final key = _key(uid,kind,sid);
    if (_local.containsKey(key)) return _local[key];
    try {
      final queued=_writes[key];
      if(queued!=null)await queued;
      final prefs = await SharedPreferences.getInstance();
      if (_local.containsKey(key)) return _local[key];
      final raw = prefs.getString(key);
      if (raw == null) return null;
      final data = jsonDecode(raw);
      if (data is! Map || data['id'] is! String || data['startedAt'] is! int) return null;
      final p = PendingChatReply(data['id'] as String, data['startedAt'] as int);
      _local[key] = p;
      return p;
    } catch (_) { return null; }
  }
  static Future<PendingChatReply> remember(String uid,String kind,String sid,String id) async {
    final key = _key(uid,kind,sid);
    final old = await pending(uid,kind,sid);
    final p = old?.id == id ? old! : PendingChatReply(id, DateTime.now().millisecondsSinceEpoch);
    _local[key] = p;
    await _write(key, () async {
      final prefs = await SharedPreferences.getInstance();
      if (_local[key]?.id == id) await prefs.setString(key,jsonEncode({'id':id,'startedAt':p.startedAt}));
    });
    return p;
  }
  static Future<void> clear(String uid,String kind,String sid,String id) async {
    final key = _key(uid,kind,sid);
    if ((await pending(uid,kind,sid))?.id != id) return;
    _local.remove(key);
    await _write(key, () async {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(key);
      if (raw != null && (jsonDecode(raw) as Map)['id'] == id && _local[key] == null) await prefs.remove(key);
    });
  }
  static bool isTerminal(Map<String,dynamic>? result) => const ['success','failed','cancelled'].contains(result?['status']);
  static Future<Map<String,dynamic>?> probe(String uid,String kind,String sid,String id) async {
    if (FirebaseAuth.instance.currentUser?.uid != uid) return null;
    try {
      final token = await FirebaseAuth.instance.currentUser!.getIdToken().timeout(const Duration(seconds:5));
      if (token == null || FirebaseAuth.instance.currentUser?.uid != uid) return null;
      final r = await http.post(_uri,headers:{'Content-Type':'application/json','Authorization':'Bearer $token'},body:jsonEncode({'action':'replyStatus','kind':kind,'sessionId':sid,'requestId':id})).timeout(const Duration(seconds:8));
      if (r.statusCode != 200 || FirebaseAuth.instance.currentUser?.uid != uid) return null;
      final raw = jsonDecode(utf8.decode(r.bodyBytes));
      if (raw is! Map || raw['requestId'] != id || raw['sessionId'] != sid || raw['kind'] != kind) return null;
      return Map<String,dynamic>.from(raw);
    } catch (_) { return null; }
  }
  static Future<Map<String,dynamic>?> wait(String uid,String kind,String sid,PendingChatReply p,{required bool Function() keepWaiting,Future<Map<String,dynamic>?> Function()? localCommit}) async {
    // Probe once even for an old request. A cold restart may discover its receipt.
    do {
      if (!keepWaiting() || FirebaseAuth.instance.currentUser?.uid != uid) return null;
      final result = await probe(uid,kind,sid,p.id);
      if (isTerminal(result)) return result;
      if (localCommit != null) {
        final found = await localCommit();
        if (found != null) return found;
      }
      if (DateTime.now().millisecondsSinceEpoch - p.startedAt >= _waitMs) return null;
      await Future<void>.delayed(const Duration(seconds:3));
    } while (keepWaiting());
    return null;
  }
  static Future<http.Response?> regularExchange({required String uid,required String sid,required String id,required Future<http.Response> Function() send,required bool Function() keepWaiting,bool Function()? allowPolling,Future<Map<String,dynamic>?> Function()? localCommit}) async {
    final p = await remember(uid,'regular',sid,id);
    if (!keepWaiting()) return null;
    http.Response? response;
    try { response = await send(); } catch (_) { /* uncertain transport, not failed */ }
    if (!keepWaiting()) return null;
    if (response != null) {
      Map? data;
      try { final raw=jsonDecode(utf8.decode(response.bodyBytes)); if(raw is Map)data=raw; } catch (_) {}
      if (response.statusCode == 200 && ((data?['status']=='success' && (data?['response']??'').toString().trim().isNotEmpty) || data?['status']=='already_generated' || data?['status']=='cancelled')) {
        await clear(uid,'regular',sid,id);
        return response;
      }
      // These explicit server preflight responses happen before charging. Preserve
      // existing free-quota consent, insufficient funds and active-room handling.
      if (const [400,401,402,403,404,409,429].contains(response.statusCode) && data != null) {
        final receipt = await probe(uid,'regular',sid,id);
        if (receipt?['status']=='success') {
          await clear(uid,'regular',sid,id);
          return _successResponse(receipt!);
        }
        if (receipt?['status']!='processing') {
          await clear(uid,'regular',sid,id);
          return response;
        }
      }
    }
    if(allowPolling!=null&&!allowPolling())return null;
    final found=await wait(uid,'regular',sid,p,keepWaiting:()=>keepWaiting()&&(allowPolling?.call()??true),localCommit:localCommit);
    if (!isTerminal(found)) return null; // never call this a failed generation
    await clear(uid,'regular',sid,id);
    final terminal=found!;
    if (terminal['status']=='success') return _successResponse(terminal);
    if (terminal['status']=='cancelled') return http.Response(jsonEncode({'status':'cancelled','charged':false}),200);
    // Only a durable server failure reaches the existing failure UI.
    // PROVIDER_FAILURE_DETAILS_V1_2
    if (terminal['errorCode']=='AI_CONTENT_FILTERED') return http.Response.bytes(utf8.encode(jsonEncode({'status':'error','charged':false,'error':'CENSORED','errorCode':'AI_CONTENT_FILTERED'})),400,headers:{'content-type':'application/json; charset=utf-8'});
    return http.Response(jsonEncode({'status':'error','charged':false,'errorCode':terminal['errorCode']??'REPLY_CONFIRMED_FAILED'}),200);
  }
  static http.Response _successResponse(Map<String,dynamic> data) {
    final result=Map<String,dynamic>.from(data);
    if ((result['response']??'').toString().trim().isEmpty) result['status']='already_generated';
    return http.Response.bytes(utf8.encode(jsonEncode(result)),200,headers:{'content-type':'application/json; charset=utf-8'});
  }
}
