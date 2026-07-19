enum TvdbEntityKind { series, movie }

class TvdbUrlRef {
  const TvdbUrlRef({
    required this.kind,
    this.id,
    this.slug,
  });

  final TvdbEntityKind kind;
  final int? id;
  final String? slug;
}

class TvdbUrlParser {
  /// Parses common TheTVDB website / API-style URLs into a series or movie ref.
  ///
  /// Supported examples:
  /// - https://www.thetvdb.com/series/game-of-thrones
  /// - https://www.thetvdb.com/movies/the-matrix
  /// - https://thetvdb.com/dereferrer/series/121361
  /// - https://thetvdb.com/?tab=series&id=121361
  /// - numeric id alone with implied kind from path
  TvdbUrlRef parse(String raw) {
    final input = raw.trim();
    if (input.isEmpty) {
      throw FormatException('TVDB URL is empty');
    }

    final uri = Uri.tryParse(input.contains('://') ? input : 'https://$input');
    if (uri == null) {
      throw FormatException('Invalid TVDB URL', input);
    }

    final host = uri.host.toLowerCase();
    if (host.isNotEmpty &&
        !host.contains('thetvdb.com') &&
        host != 'localhost') {
      throw FormatException('URL host is not thetvdb.com', input);
    }

    final segments = uri.pathSegments
        .where((s) => s.isNotEmpty)
        .map((s) => s.toLowerCase())
        .toList();

    // /dereferrer/series/123 or /dereferrer/movie/123
    if (segments.length >= 3 && segments[0] == 'dereferrer') {
      final kind = _kindFromSegment(segments[1]);
      final id = int.tryParse(segments[2]);
      if (kind != null && id != null) {
        return TvdbUrlRef(kind: kind, id: id);
      }
    }

    // /series/<slug-or-id> or /movies/<slug-or-id>
    if (segments.length >= 2) {
      final kind = _kindFromSegment(segments[0]);
      if (kind != null) {
        final token = uri.pathSegments
            .where((s) => s.isNotEmpty)
            .skip(1)
            .first;
        final id = int.tryParse(token);
        if (id != null) {
          return TvdbUrlRef(kind: kind, id: id);
        }
        return TvdbUrlRef(kind: kind, slug: token);
      }
    }

    // Legacy query: ?tab=series&id=123
    final tab = (uri.queryParameters['tab'] ?? '').toLowerCase();
    final idParam = uri.queryParameters['id'];
    final id = idParam == null ? null : int.tryParse(idParam);
    if (id != null) {
      if (tab.contains('series') || tab == 'tv') {
        return TvdbUrlRef(kind: TvdbEntityKind.series, id: id);
      }
      if (tab.contains('movie')) {
        return TvdbUrlRef(kind: TvdbEntityKind.movie, id: id);
      }
    }

    throw FormatException(
      'Unrecognized TVDB URL. Expected a /series/... or /movies/... link.',
      input,
    );
  }

  TvdbEntityKind? _kindFromSegment(String segment) {
    switch (segment) {
      case 'series':
      case 'show':
      case 'tv':
        return TvdbEntityKind.series;
      case 'movies':
      case 'movie':
        return TvdbEntityKind.movie;
      default:
        return null;
    }
  }
}
