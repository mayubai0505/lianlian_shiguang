import 'dart:convert';
import 'dart:js_interop';
import 'dart:typed_data';
import 'package:web/web.dart' as web;

Future<void> downloadMemoryDiagnosticsJson(String filename, String json) async {
  final bytes = Uint8List.fromList(utf8.encode(json));
  final blob = web.Blob(
    <JSAny>[bytes.toJS].toJS,
    web.BlobPropertyBag(type: 'application/json;charset=utf-8'),
  );
  final url = web.URL.createObjectURL(blob);
  final anchor = web.HTMLAnchorElement()..href = url..download = filename;
  try {
    final body = web.document.body;
    if (body == null) throw StateError('Browser document body unavailable');
    body.appendChild(anchor);
    anchor.click();
  } finally {
    anchor.remove();
    // Give the browser time to consume the object URL before cleanup.
    Future<void>.delayed(const Duration(seconds: 10), () {
      web.URL.revokeObjectURL(url);
    });
  }
}
