import 'dart:convert';
import 'dart:html' as html;

/// Downloads [content] as a file named [fileName] in the browser.
void downloadTextFile(
  String fileName,
  String content, {
  String mimeType = 'text/plain',
}) {
  final bytes = utf8.encode(content);
  final blob = html.Blob([bytes], mimeType);
  final url = html.Url.createObjectUrlFromBlob(blob);
  html.AnchorElement(href: url)
    ..setAttribute('download', fileName)
    ..click();
  html.Url.revokeObjectUrl(url);
}
