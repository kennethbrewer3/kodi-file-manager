import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:kodi_file_manager_server/src/generated/protocol.dart';

import 'tvdb_url_parser.dart';

class TvdbClient {
  TvdbClient({http.Client? httpClient})
      : _http = httpClient ?? http.Client();

  static const _base = 'https://api4.thetvdb.com/v4';

  final http.Client _http;
  String? _token;
  DateTime? _tokenExpiresAt;

  String get _apiKey {
    final key = Platform.environment['TVDB_API_KEY']?.trim() ?? '';
    if (key.isEmpty) {
      throw AppException(
        message: 'TVDB_API_KEY is not configured',
        details:
            'Set TVDB_API_KEY (and optional TVDB_PIN) in the server environment.',
      );
    }
    return key;
  }

  String? get _pin {
    final pin = Platform.environment['TVDB_PIN']?.trim();
    return (pin == null || pin.isEmpty) ? null : pin;
  }

  Future<String> _ensureToken() async {
    final expires = _tokenExpiresAt;
    final token = _token;
    if (token != null &&
        expires != null &&
        DateTime.now().toUtc().isBefore(expires)) {
      return token;
    }

    final body = <String, dynamic>{'apikey': _apiKey};
    final pin = _pin;
    if (pin != null) {
      body['pin'] = pin;
    }

    final response = await _http.post(
      Uri.parse('$_base/login'),
      headers: const {'Content-Type': 'application/json', 'Accept': 'application/json'},
      body: jsonEncode(body),
    );
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw AppException(
        message: 'TVDB login failed',
        details: '${response.statusCode}: ${response.body}',
      );
    }

    final json = jsonDecode(response.body) as Map<String, dynamic>;
    final data = json['data'] as Map<String, dynamic>?;
    final nextToken = data?['token'] as String?;
    if (nextToken == null || nextToken.isEmpty) {
      throw AppException(
        message: 'TVDB login returned no token',
        details: response.body,
      );
    }

    _token = nextToken;
    // Tokens last ~1 month; refresh a day early.
    _tokenExpiresAt = DateTime.now().toUtc().add(const Duration(days: 27));
    return nextToken;
  }

  Future<Map<String, dynamic>> _get(String path) async {
    final token = await _ensureToken();
    final response = await _http.get(
      Uri.parse('$_base$path'),
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );
    if (response.statusCode == 404) {
      throw AppException(
        message: 'TVDB record not found',
        details: path,
      );
    }
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw AppException(
        message: 'TVDB request failed',
        details: '${response.statusCode} $path: ${response.body}',
      );
    }
    final json = jsonDecode(response.body) as Map<String, dynamic>;
    final data = json['data'];
    if (data is Map<String, dynamic>) return data;
    throw AppException(
      message: 'Unexpected TVDB response',
      details: path,
    );
  }

  Future<Map<String, dynamic>> resolveBase(TvdbUrlRef ref) async {
    switch (ref.kind) {
      case TvdbEntityKind.series:
        if (ref.id != null) {
          return _get('/series/${ref.id}');
        }
        return _get('/series/slug/${Uri.encodeComponent(ref.slug!)}');
      case TvdbEntityKind.movie:
        if (ref.id != null) {
          return _get('/movies/${ref.id}');
        }
        return _get('/movies/slug/${Uri.encodeComponent(ref.slug!)}');
    }
  }

  Future<Map<String, dynamic>> getSeriesExtended(int id) {
    return _get('/series/$id/extended?meta=translations');
  }

  Future<Map<String, dynamic>> getMovieExtended(int id) {
    return _get('/movies/$id/extended?meta=translations');
  }

  /// Pages through official-order episodes for a series.
  Future<List<Map<String, dynamic>>> getAllSeriesEpisodes(int seriesId) async {
    final episodes = <Map<String, dynamic>>[];
    var page = 0;
    while (page <= 200) {
      final token = await _ensureToken();
      final response = await _http.get(
        Uri.parse('$_base/series/$seriesId/episodes/official?page=$page'),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw AppException(
          message: 'TVDB episodes request failed',
          details: '${response.statusCode}: ${response.body}',
        );
      }
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      final data = json['data'] as Map<String, dynamic>?;
      final pageEpisodes = (data?['episodes'] as List?) ?? const [];
      if (pageEpisodes.isEmpty) break;
      for (final item in pageEpisodes) {
        if (item is Map<String, dynamic>) {
          episodes.add(item);
        }
      }

      final links = json['links'] as Map<String, dynamic>?;
      final next = links?['next'];
      if (next == null) break;
      page += 1;
    }
    return episodes;
  }
}
