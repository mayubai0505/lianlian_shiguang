// Native platforms can use the Copy JSON action in the admin tab.
Future<void> downloadMemoryDiagnosticsJson(String filename, String json) async {
  throw UnsupportedError('JSON download is available in the web admin; use Copy JSON on this platform.');
}
