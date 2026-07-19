/// Builds a safe `.nfo` download filename from an optional path and title.
String nfoFileName({
  String? nfoPath,
  required String title,
  String fallback = 'media',
}) {
  final fromPath = nfoPath?.trim();
  if (fromPath != null && fromPath.isNotEmpty) {
    final slash = fromPath.replaceAll('\\', '/').lastIndexOf('/');
    return slash >= 0 ? fromPath.substring(slash + 1) : fromPath;
  }
  final safe = title
      .replaceAll(RegExp(r'[^\w\s\-]+'), '')
      .trim()
      .replaceAll(RegExp(r'\s+'), '_');
  return '${safe.isEmpty ? fallback : safe}.nfo';
}
