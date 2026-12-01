import 'package:web/web.dart' as web;
void clearSharedWorkUrl() {
  try { web.window.history.replaceState(null, '', '/'); } catch (_) {}
}
