/// Downloads [content] as a file named [fileName].
///
/// Non-web platforms are not supported yet.
void downloadTextFile(
  String fileName,
  String content, {
  String mimeType = 'text/plain',
}) {
  throw UnsupportedError('File download is only supported on web');
}
