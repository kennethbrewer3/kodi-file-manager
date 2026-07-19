import 'package:xml/xml.dart';

import 'nfo_xml_utils.dart';
import 'parsed_nfo.dart';

class NfoParser {
  ParsedTvShowNfo parseTvShow(String xml) {
    final document = XmlDocument.parse(xml);
    final root = document.getElement('tvshow');
    if (root == null) {
      throw FormatException('NFO is not a tvshow document');
    }

    final episodeGuide = root.getElement('episodeguide');
    final episodeGuideUrl = episodeGuide?.getElement('url')?.innerText.trim();
    final episodeGuideCache =
        episodeGuide?.getElement('url')?.getAttribute('cache');

    return ParsedTvShowNfo(
      rawXml: xml,
      title: root.requiredTextOf('title', fallback: 'Untitled'),
      originalTitle: root.textOf('originaltitle'),
      showTitle: root.textOf('showtitle'),
      plot: root.textOf('plot'),
      outline: root.textOf('outline'),
      tagline: root.textOf('tagline'),
      mpaa: root.textOf('mpaa'),
      studio: root.textOf('studio'),
      genres: root.textsOf('genre'),
      premiered: root.dateOf('premiered'),
      year: root.intOf('year'),
      status: root.textOf('status'),
      runtime: root.intOf('runtime'),
      userrating: root.doubleOf('userrating'),
      top250: root.intOf('top250'),
      seasonCount: root.intOf('season'),
      episodeCount: root.intOf('episode'),
      displaySeason: root.intOf('displayseason'),
      displayEpisode: root.intOf('displayepisode'),
      playcount: root.intOf('playcount'),
      lastPlayed: root.dateOf('lastplayed'),
      dateAdded: root.dateOf('dateadded'),
      trailer: root.textOf('trailer'),
      code: root.textOf('code'),
      aired: root.dateOf('aired'),
      kodiId: root.textOf('id'),
      episodeGuideUrl: episodeGuideUrl?.isEmpty == true ? null : episodeGuideUrl,
      episodeGuideCache: episodeGuideCache,
      ratings: _parseRatings(root),
      externalIds: _parseExternalIds(root),
      artwork: _parseArtwork(root),
      credits: _parseCredits(root),
      namedSeasons: _parseNamedSeasons(root),
    );
  }

  ParsedEpisodeNfo parseEpisode(String xml) {
    final document = XmlDocument.parse(xml);
    final root = document.getElement('episodedetails');
    if (root == null) {
      throw FormatException('NFO is not an episodedetails document');
    }

    final season = root.intOf('season') ?? 0;
    final episodeNumber = root.intOf('episode') ?? 0;

    return ParsedEpisodeNfo(
      rawXml: xml,
      title: root.requiredTextOf('title', fallback: 'Untitled'),
      showTitle: root.textOf('showtitle'),
      plot: root.textOf('plot'),
      outline: root.textOf('outline'),
      tagline: root.textOf('tagline'),
      mpaa: root.textOf('mpaa'),
      studio: root.textOf('studio'),
      genres: root.textsOf('genre'),
      season: season,
      episodeNumber: episodeNumber,
      displaySeason: root.intOf('displayseason'),
      displayEpisode: root.intOf('displayepisode'),
      runtime: root.intOf('runtime'),
      userrating: root.doubleOf('userrating'),
      top250: root.intOf('top250'),
      playcount: root.intOf('playcount'),
      lastPlayed: root.dateOf('lastplayed'),
      dateAdded: root.dateOf('dateadded'),
      premiered: root.dateOf('premiered'),
      year: root.intOf('year'),
      status: root.textOf('status'),
      code: root.textOf('code'),
      aired: root.dateOf('aired'),
      trailer: root.textOf('trailer'),
      kodiId: root.textOf('id'),
      thumb: root.textOf('thumb'),
      streamDetails: _parseStreamDetails(root),
      ratings: _parseRatings(root),
      externalIds: _parseExternalIds(root),
      artwork: _parseArtwork(root, includeTopLevelThumb: false),
      credits: _parseCredits(root),
    );
  }

  ParsedMovieNfo parseMovie(String xml) {
    final document = XmlDocument.parse(xml);
    final root = document.getElement('movie');
    if (root == null) {
      throw FormatException('NFO is not a movie document');
    }

    return ParsedMovieNfo(
      rawXml: xml,
      title: root.requiredTextOf('title', fallback: 'Untitled'),
      originalTitle: root.textOf('originaltitle'),
      plot: root.textOf('plot'),
      outline: root.textOf('outline'),
      tagline: root.textOf('tagline'),
      mpaa: root.textOf('mpaa'),
      studio: root.textOf('studio'),
      genres: root.textsOf('genre'),
      countries: root.textsOf('country'),
      premiered: root.dateOf('premiered'),
      year: root.intOf('year'),
      status: root.textOf('status'),
      runtime: root.intOf('runtime'),
      userrating: root.doubleOf('userrating'),
      top250: root.intOf('top250'),
      playcount: root.intOf('playcount'),
      lastPlayed: root.dateOf('lastplayed'),
      dateAdded: root.dateOf('dateadded'),
      trailer: root.textOf('trailer'),
      code: root.textOf('code'),
      aired: root.dateOf('aired'),
      kodiId: root.textOf('id'),
      streamDetails: _parseStreamDetails(root),
      ratings: _parseRatings(root),
      externalIds: _parseExternalIds(root),
      artwork: _parseArtwork(root),
      credits: _parseCredits(root),
    );
  }

  String detectRootType(String xml) {
    final document = XmlDocument.parse(xml);
    if (document.getElement('tvshow') != null) return 'tvshow';
    if (document.getElement('episodedetails') != null) return 'episodedetails';
    if (document.getElement('movie') != null) return 'movie';
    throw FormatException('Unrecognized NFO root element');
  }

  List<ParsedRating> _parseRatings(XmlElement root) {
    final ratingsEl = root.getElement('ratings');
    if (ratingsEl == null) return const [];

    return ratingsEl.findElements('rating').map((rating) {
      final name = rating.getAttribute('name') ?? 'default';
      final max = double.tryParse(rating.getAttribute('max') ?? '');
      final isDefault = rating.getAttribute('default') == 'true';
      final value = rating.doubleOf('value') ?? 0;
      final votes = rating.intOf('votes');
      return ParsedRating(
        name: name,
        value: value,
        votes: votes,
        max: max,
        isDefault: isDefault,
      );
    }).toList();
  }

  List<ParsedExternalId> _parseExternalIds(XmlElement root) {
    return root.findElements('uniqueid').map((el) {
      final type = el.getAttribute('type') ?? 'unknown';
      final isDefault = el.getAttribute('default') == 'true';
      return ParsedExternalId(
        type: type,
        value: el.innerText.trim(),
        isDefault: isDefault,
      );
    }).where((e) => e.value.isNotEmpty).toList();
  }

  List<ParsedArtwork> _parseArtwork(
    XmlElement root, {
    bool includeTopLevelThumb = true,
  }) {
    final artwork = <ParsedArtwork>[];
    var order = 0;

    if (includeTopLevelThumb) {
      for (final thumb in root.findElements('thumb')) {
        final url = thumb.innerText.trim();
        if (url.isEmpty) continue;
        artwork.add(
          ParsedArtwork(
            aspect: thumb.getAttribute('aspect') ?? 'poster',
            type: thumb.getAttribute('type'),
            season: int.tryParse(thumb.getAttribute('season') ?? ''),
            url: url,
            preview: thumb.getAttribute('preview'),
            spoof: thumb.getAttribute('spoof'),
            cache: thumb.getAttribute('cache'),
            sortOrder: order++,
          ),
        );
      }
    } else {
      // Episode top-level <thumb> is stored on the episode row, not artwork.
      for (final thumb in root.findElements('thumb')) {
        // Skip plain episode thumbs without aspect; keep aspected ones if any.
        if (thumb.getAttribute('aspect') == null) continue;
        final url = thumb.innerText.trim();
        if (url.isEmpty) continue;
        artwork.add(
          ParsedArtwork(
            aspect: thumb.getAttribute('aspect')!,
            type: thumb.getAttribute('type'),
            season: int.tryParse(thumb.getAttribute('season') ?? ''),
            url: url,
            preview: thumb.getAttribute('preview'),
            spoof: thumb.getAttribute('spoof'),
            cache: thumb.getAttribute('cache'),
            sortOrder: order++,
          ),
        );
      }
    }

    final fanart = root.getElement('fanart');
    if (fanart != null) {
      final baseUrl = fanart.getAttribute('url') ?? '';
      for (final thumb in fanart.findElements('thumb')) {
        final relative = thumb.innerText.trim();
        if (relative.isEmpty) continue;
        final url = relative.startsWith('http')
            ? relative
            : '$baseUrl$relative';
        artwork.add(
          ParsedArtwork(
            aspect: 'fanart',
            url: url,
            preview: thumb.getAttribute('preview'),
            dim: thumb.getAttribute('dim'),
            colors: thumb.getAttribute('colors'),
            sortOrder: order++,
          ),
        );
      }
    }

    return artwork;
  }

  List<ParsedCredit> _parseCredits(XmlElement root) {
    final credits = <ParsedCredit>[];

    for (final actor in root.findElements('actor')) {
      final name = actor.textOf('name');
      if (name == null) continue;
      credits.add(
        ParsedCredit(
          roleType: 'actor',
          name: name,
          character: actor.textOf('role'),
          sortOrder: actor.intOf('order') ?? 0,
          thumb: actor.textOf('thumb'),
        ),
      );
    }

    for (final director in root.findElements('director')) {
      final name = director.innerText.trim();
      if (name.isEmpty) continue;
      credits.add(
        ParsedCredit(
          roleType: 'director',
          name: name,
        ),
      );
    }

    for (final writer in root.findElements('credits')) {
      final name = writer.innerText.trim();
      if (name.isEmpty) continue;
      credits.add(
        ParsedCredit(
          roleType: 'writer',
          name: name,
        ),
      );
    }

    return credits;
  }

  List<ParsedNamedSeason> _parseNamedSeasons(XmlElement root) {
    return root.findElements('namedseason').map((el) {
      final number = int.tryParse(el.getAttribute('number') ?? '') ?? 0;
      return ParsedNamedSeason(
        number: number,
        name: el.innerText.trim(),
      );
    }).where((e) => e.name.isNotEmpty).toList();
  }

  ParsedStreamDetails? _parseStreamDetails(XmlElement root) {
    final fileinfo = root.getElement('fileinfo');
    final stream = fileinfo?.getElement('streamdetails');
    if (stream == null) return null;

    final video = stream.getElement('video');
    final audio = stream.getElement('audio');
    final subtitle = stream.getElement('subtitle');

    return ParsedStreamDetails(
      videoCodec: video?.textOf('codec'),
      videoAspect: video?.doubleOf('aspect'),
      videoWidth: video?.intOf('width'),
      videoHeight: video?.intOf('height'),
      durationInSeconds: video?.intOf('durationinseconds'),
      stereoMode: video?.textOf('stereomode'),
      audioCodec: audio?.textOf('codec'),
      audioLanguage: audio?.textOf('language'),
      audioChannels: audio?.intOf('channels'),
      subtitleLanguage: subtitle?.textOf('language'),
    );
  }
}
