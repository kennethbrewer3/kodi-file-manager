import 'package:kodi_file_manager_server/src/generated/protocol.dart';
import 'package:xml/xml.dart';

import 'nfo_xml_utils.dart';

class NfoWriter {
  String writeTvShow({
    required TvShow tvShow,
    required List<Rating> ratings,
    required List<Artwork> artwork,
    required List<ExternalId> externalIds,
    required List<NamedSeason> namedSeasons,
    required List<CreditWithPerson> credits,
  }) {
    final builder = XmlBuilder();
    builder.processing('xml', 'version="1.0" encoding="UTF-8" standalone="yes"');
    builder.element('tvshow', nest: () {
      addTextChild(builder, 'title', tvShow.title);
      addOptionalTextChild(builder, 'originaltitle', tvShow.originalTitle);
      addOptionalTextChild(builder, 'showtitle', tvShow.showTitle);
      _writeRatings(builder, ratings);
      addTextChild(builder, 'userrating', tvShow.userrating ?? 0);
      addTextChild(builder, 'top250', tvShow.top250 ?? 0);
      addTextChild(builder, 'season', tvShow.seasonCount ?? 0);
      addTextChild(builder, 'episode', tvShow.episodeCount ?? 0);
      addTextChild(builder, 'displayseason', tvShow.displaySeason ?? -1);
      addTextChild(builder, 'displayepisode', tvShow.displayEpisode ?? -1);
      addOptionalTextChild(builder, 'outline', tvShow.outline);
      addOptionalTextChild(builder, 'plot', tvShow.plot);
      addOptionalTextChild(builder, 'tagline', tvShow.tagline);
      addTextChild(builder, 'runtime', tvShow.runtime ?? 0);

      final nonFanart = artwork.where((a) => a.aspect != 'fanart').toList()
        ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
      for (final art in nonFanart) {
        _writeThumb(builder, art);
      }

      final fanartItems = artwork.where((a) => a.aspect == 'fanart').toList()
        ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
      _writeFanart(builder, fanartItems);

      addOptionalTextChild(builder, 'mpaa', tvShow.mpaa);
      addTextChild(builder, 'playcount', tvShow.playcount ?? 0);
      addOptionalTextChild(
        builder,
        'lastplayed',
        formatKodiDate(tvShow.lastPlayed),
      );

      if (tvShow.episodeGuideUrl != null || tvShow.episodeGuideCache != null) {
        builder.element('episodeguide', nest: () {
          builder.element('url', nest: () {
            if (tvShow.episodeGuideCache != null) {
              builder.attribute('cache', tvShow.episodeGuideCache!);
            }
            builder.text(tvShow.episodeGuideUrl ?? '');
          });
        });
      }

      addOptionalTextChild(builder, 'id', tvShow.kodiId);
      for (final id in externalIds) {
        builder.element('uniqueid', nest: () {
          builder.attribute('type', id.type);
          if (id.isDefault) {
            builder.attribute('default', 'true');
          }
          builder.text(id.value);
        });
      }

      for (final genre in tvShow.genres ?? const <String>[]) {
        addTextChild(builder, 'genre', genre);
      }

      addOptionalTextChild(
        builder,
        'premiered',
        formatKodiDate(tvShow.premiered),
      );
      addOptionalTextChild(builder, 'year', tvShow.year);
      addOptionalTextChild(builder, 'status', tvShow.status);
      addOptionalTextChild(builder, 'code', tvShow.code);
      addOptionalTextChild(builder, 'aired', formatKodiDate(tvShow.aired));
      addOptionalTextChild(builder, 'studio', tvShow.studio);
      addOptionalTextChild(builder, 'trailer', tvShow.trailer);

      final actors = credits
          .where((c) => c.credit.role == CreditRole.actor)
          .toList()
        ..sort((a, b) => a.credit.sortOrder.compareTo(b.credit.sortOrder));
      for (final credit in actors) {
        _writeActor(builder, credit);
      }

      final seasons = [...namedSeasons]
        ..sort((a, b) => a.number.compareTo(b.number));
      for (final season in seasons) {
        builder.element('namedseason', nest: () {
          builder.attribute('number', '${season.number}');
          builder.text(season.name);
        });
      }

      builder.element('resume', nest: () {
        addTextChild(builder, 'position', '0.000000');
        addTextChild(builder, 'total', '0.000000');
      });
      addOptionalTextChild(
        builder,
        'dateadded',
        formatKodiDate(tvShow.dateAdded, withTime: true),
      );
    });

    return '${builder.buildDocument().toXmlString(pretty: true, indent: '    ')}\n';
  }

  String writeEpisode({
    required Episode episode,
    required List<Rating> ratings,
    required List<Artwork> artwork,
    required List<ExternalId> externalIds,
    required List<CreditWithPerson> credits,
  }) {
    final builder = XmlBuilder();
    builder.processing('xml', 'version="1.0" encoding="UTF-8" standalone="yes"');
    builder.element('episodedetails', nest: () {
      addTextChild(builder, 'title', episode.title);
      addOptionalTextChild(builder, 'showtitle', episode.showTitle);
      _writeRatings(builder, ratings);
      addTextChild(builder, 'userrating', episode.userrating ?? 0);
      addTextChild(builder, 'top250', episode.top250 ?? 0);
      addTextChild(builder, 'season', episode.season);
      addTextChild(builder, 'episode', episode.episodeNumber);
      addTextChild(builder, 'displayseason', episode.displaySeason ?? -1);
      addTextChild(builder, 'displayepisode', episode.displayEpisode ?? -1);
      addOptionalTextChild(builder, 'outline', episode.outline);
      addOptionalTextChild(builder, 'plot', episode.plot);
      addOptionalTextChild(builder, 'tagline', episode.tagline);
      addTextChild(builder, 'runtime', episode.runtime ?? 0);
      addOptionalTextChild(builder, 'thumb', episode.thumb);

      final aspected = artwork.where((a) => a.aspect != 'fanart').toList()
        ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
      for (final art in aspected) {
        _writeThumb(builder, art);
      }

      addOptionalTextChild(builder, 'mpaa', episode.mpaa);
      addTextChild(builder, 'playcount', episode.playcount ?? 0);
      addOptionalTextChild(
        builder,
        'lastplayed',
        formatKodiDate(episode.lastPlayed),
      );
      addOptionalTextChild(builder, 'id', episode.kodiId);

      for (final id in externalIds) {
        builder.element('uniqueid', nest: () {
          builder.attribute('type', id.type);
          if (id.isDefault) {
            builder.attribute('default', 'true');
          }
          builder.text(id.value);
        });
      }

      for (final genre in episode.genres ?? const <String>[]) {
        addTextChild(builder, 'genre', genre);
      }

      final writers = credits
          .where((c) => c.credit.role == CreditRole.writer)
          .toList();
      for (final writer in writers) {
        addTextChild(builder, 'credits', writer.person.name);
      }

      final directors = credits
          .where((c) => c.credit.role == CreditRole.director)
          .toList();
      for (final director in directors) {
        addTextChild(builder, 'director', director.person.name);
      }

      addOptionalTextChild(
        builder,
        'premiered',
        formatKodiDate(episode.premiered),
      );
      addOptionalTextChild(builder, 'year', episode.year);
      addOptionalTextChild(builder, 'status', episode.status);
      addOptionalTextChild(builder, 'code', episode.code);
      addOptionalTextChild(builder, 'aired', formatKodiDate(episode.aired));
      addOptionalTextChild(builder, 'studio', episode.studio);
      addOptionalTextChild(builder, 'trailer', episode.trailer);

      if (_hasStreamDetails(episode)) {
        builder.element('fileinfo', nest: () {
          builder.element('streamdetails', nest: () {
            builder.element('video', nest: () {
              addOptionalTextChild(builder, 'codec', episode.videoCodec);
              addOptionalTextChild(builder, 'aspect', episode.videoAspect);
              addOptionalTextChild(builder, 'width', episode.videoWidth);
              addOptionalTextChild(builder, 'height', episode.videoHeight);
              addOptionalTextChild(
                builder,
                'durationinseconds',
                episode.durationInSeconds,
              );
              addOptionalTextChild(builder, 'stereomode', episode.stereoMode);
            });
            if (episode.audioCodec != null ||
                episode.audioLanguage != null ||
                episode.audioChannels != null) {
              builder.element('audio', nest: () {
                addOptionalTextChild(builder, 'codec', episode.audioCodec);
                addOptionalTextChild(builder, 'language', episode.audioLanguage);
                addOptionalTextChild(builder, 'channels', episode.audioChannels);
              });
            }
            if (episode.subtitleLanguage != null) {
              builder.element('subtitle', nest: () {
                addOptionalTextChild(
                  builder,
                  'language',
                  episode.subtitleLanguage,
                );
              });
            }
          });
        });
      }

      final actors = credits
          .where((c) => c.credit.role == CreditRole.actor)
          .toList()
        ..sort((a, b) => a.credit.sortOrder.compareTo(b.credit.sortOrder));
      for (final credit in actors) {
        _writeActor(builder, credit);
      }

      builder.element('resume', nest: () {
        addTextChild(builder, 'position', '0.000000');
        addTextChild(builder, 'total', '0.000000');
      });
      addOptionalTextChild(
        builder,
        'dateadded',
        formatKodiDate(episode.dateAdded, withTime: true),
      );
    });

    return '${builder.buildDocument().toXmlString(pretty: true, indent: '    ')}\n';
  }

  String writeMovie({
    required Movie movie,
    required List<Rating> ratings,
    required List<Artwork> artwork,
    required List<ExternalId> externalIds,
    required List<CreditWithPerson> credits,
  }) {
    final builder = XmlBuilder();
    builder.processing('xml', 'version="1.0" encoding="UTF-8" standalone="yes"');
    builder.element('movie', nest: () {
      addTextChild(builder, 'title', movie.title);
      addOptionalTextChild(builder, 'originaltitle', movie.originalTitle);
      _writeRatings(builder, ratings);
      addTextChild(builder, 'userrating', movie.userrating ?? 0);
      addTextChild(builder, 'top250', movie.top250 ?? 0);
      addOptionalTextChild(builder, 'outline', movie.outline);
      addOptionalTextChild(builder, 'plot', movie.plot);
      addOptionalTextChild(builder, 'tagline', movie.tagline);
      addTextChild(builder, 'runtime', movie.runtime ?? 0);

      final nonFanart = artwork.where((a) => a.aspect != 'fanart').toList()
        ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
      for (final art in nonFanart) {
        _writeThumb(builder, art);
      }

      final fanartItems = artwork.where((a) => a.aspect == 'fanart').toList()
        ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
      _writeFanart(builder, fanartItems);

      addOptionalTextChild(builder, 'mpaa', movie.mpaa);
      addTextChild(builder, 'playcount', movie.playcount ?? 0);
      addOptionalTextChild(
        builder,
        'lastplayed',
        formatKodiDate(movie.lastPlayed),
      );
      addOptionalTextChild(builder, 'id', movie.kodiId);

      for (final id in externalIds) {
        builder.element('uniqueid', nest: () {
          builder.attribute('type', id.type);
          if (id.isDefault) {
            builder.attribute('default', 'true');
          }
          builder.text(id.value);
        });
      }

      for (final genre in movie.genres ?? const <String>[]) {
        addTextChild(builder, 'genre', genre);
      }
      for (final country in movie.countries ?? const <String>[]) {
        addTextChild(builder, 'country', country);
      }

      final writers = credits
          .where((c) => c.credit.role == CreditRole.writer)
          .toList();
      for (final writer in writers) {
        addTextChild(builder, 'credits', writer.person.name);
      }

      final directors = credits
          .where((c) => c.credit.role == CreditRole.director)
          .toList();
      for (final director in directors) {
        addTextChild(builder, 'director', director.person.name);
      }

      addOptionalTextChild(
        builder,
        'premiered',
        formatKodiDate(movie.premiered),
      );
      addOptionalTextChild(builder, 'year', movie.year);
      addOptionalTextChild(builder, 'status', movie.status);
      addOptionalTextChild(builder, 'code', movie.code);
      addOptionalTextChild(builder, 'aired', formatKodiDate(movie.aired));
      addOptionalTextChild(builder, 'studio', movie.studio);
      addOptionalTextChild(builder, 'trailer', movie.trailer);

      if (_hasMovieStreamDetails(movie)) {
        builder.element('fileinfo', nest: () {
          builder.element('streamdetails', nest: () {
            builder.element('video', nest: () {
              addOptionalTextChild(builder, 'codec', movie.videoCodec);
              addOptionalTextChild(builder, 'aspect', movie.videoAspect);
              addOptionalTextChild(builder, 'width', movie.videoWidth);
              addOptionalTextChild(builder, 'height', movie.videoHeight);
              addOptionalTextChild(
                builder,
                'durationinseconds',
                movie.durationInSeconds,
              );
              addOptionalTextChild(builder, 'stereomode', movie.stereoMode);
            });
            if (movie.audioCodec != null ||
                movie.audioLanguage != null ||
                movie.audioChannels != null) {
              builder.element('audio', nest: () {
                addOptionalTextChild(builder, 'codec', movie.audioCodec);
                addOptionalTextChild(builder, 'language', movie.audioLanguage);
                addOptionalTextChild(builder, 'channels', movie.audioChannels);
              });
            }
            if (movie.subtitleLanguage != null) {
              builder.element('subtitle', nest: () {
                addOptionalTextChild(
                  builder,
                  'language',
                  movie.subtitleLanguage,
                );
              });
            }
          });
        });
      }

      final actors = credits
          .where((c) => c.credit.role == CreditRole.actor)
          .toList()
        ..sort((a, b) => a.credit.sortOrder.compareTo(b.credit.sortOrder));
      for (final credit in actors) {
        _writeActor(builder, credit);
      }

      builder.element('resume', nest: () {
        addTextChild(builder, 'position', '0.000000');
        addTextChild(builder, 'total', '0.000000');
      });
      addOptionalTextChild(
        builder,
        'dateadded',
        formatKodiDate(movie.dateAdded, withTime: true),
      );
    });

    return '${builder.buildDocument().toXmlString(pretty: true, indent: '    ')}\n';
  }

  void _writeRatings(XmlBuilder builder, List<Rating> ratings) {
    builder.element('ratings', nest: () {
      for (final rating in ratings) {
        builder.element('rating', nest: () {
          builder.attribute('name', rating.name);
          if (rating.max != null) {
            builder.attribute('max', _trimNumber(rating.max!));
          }
          if (rating.isDefault) {
            builder.attribute('default', 'true');
          }
          addTextChild(builder, 'value', formatRatingValue(rating.value));
          if (rating.votes != null) {
            addTextChild(builder, 'votes', rating.votes);
          }
        });
      }
    });
  }

  void _writeThumb(XmlBuilder builder, Artwork art) {
    builder.element('thumb', nest: () {
      if (art.spoof != null) builder.attribute('spoof', art.spoof!);
      if (art.cache != null) builder.attribute('cache', art.cache!);
      if (art.season != null) {
        builder.attribute('season', '${art.season}');
      }
      if (art.type != null) builder.attribute('type', art.type!);
      builder.attribute('aspect', art.aspect);
      if (art.preview != null) builder.attribute('preview', art.preview!);
      builder.text(art.url);
    });
  }

  void _writeFanart(XmlBuilder builder, List<Artwork> fanartItems) {
    if (fanartItems.isEmpty) return;
    final baseUrl = _commonFanartBase(fanartItems);
    builder.element('fanart', nest: () {
      if (baseUrl != null) {
        builder.attribute('url', baseUrl);
      }
      for (final art in fanartItems) {
        final path = baseUrl != null && art.url.startsWith(baseUrl)
            ? art.url.substring(baseUrl.length)
            : art.url;
        builder.element('thumb', nest: () {
          if (art.dim != null) builder.attribute('dim', art.dim!);
          if (art.colors != null) builder.attribute('colors', art.colors!);
          if (art.preview != null) builder.attribute('preview', art.preview!);
          builder.text(path);
        });
      }
    });
  }

  String? _commonFanartBase(List<Artwork> fanartItems) {
    const marker = '/banners/';
    for (final art in fanartItems) {
      final idx = art.url.indexOf(marker);
      if (idx > 0) {
        return art.url.substring(0, idx + marker.length);
      }
    }
    return null;
  }

  void _writeActor(XmlBuilder builder, CreditWithPerson credit) {
    builder.element('actor', nest: () {
      addTextChild(builder, 'name', credit.person.name);
      addOptionalTextChild(builder, 'role', credit.credit.character);
      addTextChild(builder, 'order', credit.credit.sortOrder);
      addOptionalTextChild(
        builder,
        'thumb',
        credit.credit.thumb ?? credit.person.thumb,
      );
    });
  }

  bool _hasStreamDetails(Episode episode) {
    return episode.videoCodec != null ||
        episode.videoWidth != null ||
        episode.audioCodec != null ||
        episode.subtitleLanguage != null ||
        episode.durationInSeconds != null;
  }

  bool _hasMovieStreamDetails(Movie movie) {
    return movie.videoCodec != null ||
        movie.videoWidth != null ||
        movie.audioCodec != null ||
        movie.subtitleLanguage != null ||
        movie.durationInSeconds != null;
  }

  String _trimNumber(double value) {
    if (value == value.roundToDouble()) {
      return value.toInt().toString();
    }
    return value.toString();
  }
}
