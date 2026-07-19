import 'package:kodi_file_manager_server/src/services/nfo/nfo_parser.dart';
import 'package:kodi_file_manager_server/src/services/srt/srt_service.dart';
import 'package:test/test.dart';

void main() {
  group('NfoParser', () {
    final parser = NfoParser();

    test('parses tvshow core fields and actors', () {
      const xml = '''
<?xml version="1.0" encoding="UTF-8" standalone="yes" ?>
<tvshow>
  <title>South Park</title>
  <originaltitle>South Park</originaltitle>
  <plot>A plot</plot>
  <season>26</season>
  <episode>321</episode>
  <mpaa>TV-MA</mpaa>
  <studio>Comedy Central</studio>
  <genre>Animation</genre>
  <genre>Comedy</genre>
  <uniqueid type="imdb">tt0121955</uniqueid>
  <uniqueid type="tmdb" default="true">2190</uniqueid>
  <actor>
    <name>Trey Parker</name>
    <role>Stan Marsh</role>
    <order>0</order>
    <thumb>http://example.com/trey.jpg</thumb>
  </actor>
  <namedseason number="1">Season 1</namedseason>
  <ratings>
    <rating name="default" max="10" default="true">
      <value>8.700000</value>
      <votes>506</votes>
    </rating>
  </ratings>
</tvshow>
''';

      final parsed = parser.parseTvShow(xml);
      expect(parsed.title, 'South Park');
      expect(parsed.seasonCount, 26);
      expect(parsed.episodeCount, 321);
      expect(parsed.genres, ['Animation', 'Comedy']);
      expect(parsed.externalIds.length, 2);
      expect(parsed.credits.single.name, 'Trey Parker');
      expect(parsed.namedSeasons.single.name, 'Season 1');
      expect(parsed.ratings.single.value, closeTo(8.7, 0.0001));
    });

    test('parses episodedetails with stream info and writers', () {
      const xml = '''
<?xml version="1.0" encoding="UTF-8" standalone="yes" ?>
<episodedetails>
  <title>Cartman Gets an Anal Probe</title>
  <showtitle>South Park</showtitle>
  <season>1</season>
  <episode>1</episode>
  <plot>Plot text</plot>
  <runtime>24</runtime>
  <credits>Trey Parker</credits>
  <credits>Matt Stone</credits>
  <director>Trey Parker</director>
  <fileinfo>
    <streamdetails>
      <video>
        <codec>h264</codec>
        <width>704</width>
        <height>480</height>
        <durationinseconds>1451</durationinseconds>
      </video>
      <audio>
        <codec>aac</codec>
        <language>eng</language>
        <channels>2</channels>
      </audio>
    </streamdetails>
  </fileinfo>
</episodedetails>
''';

      final parsed = parser.parseEpisode(xml);
      expect(parsed.title, 'Cartman Gets an Anal Probe');
      expect(parsed.season, 1);
      expect(parsed.episodeNumber, 1);
      expect(parsed.streamDetails?.videoCodec, 'h264');
      expect(parsed.streamDetails?.audioChannels, 2);
      expect(
        parsed.credits.where((c) => c.roleType == 'writer').length,
        2,
      );
      expect(
        parsed.credits.where((c) => c.roleType == 'director').single.name,
        'Trey Parker',
      );
    });

    test('parses movie fields, countries, stream, and cast', () {
      const xml = '''
<?xml version="1.0" encoding="UTF-8" standalone="yes" ?>
<movie>
  <title>Wanderlust</title>
  <originaltitle>Wanderlust</originaltitle>
  <plot>A plot</plot>
  <tagline>Leave your baggage behind</tagline>
  <runtime>98</runtime>
  <mpaa>Rated R</mpaa>
  <id>tt1655460</id>
  <uniqueid type="imdb" default="true">tt1655460</uniqueid>
  <uniqueid type="tmdb">50647</uniqueid>
  <genre>Comedy</genre>
  <genre>Romance</genre>
  <country>United States of America</country>
  <credits>David Wain</credits>
  <director>David Wain</director>
  <year>2012</year>
  <studio>Relativity Media</studio>
  <thumb aspect="poster" preview="https://example.com/p.jpg">https://example.com/full.jpg</thumb>
  <fanart>
    <thumb preview="https://example.com/f-p.jpg">https://example.com/f.jpg</thumb>
  </fanart>
  <fileinfo>
    <streamdetails>
      <video>
        <codec>h264</codec>
        <width>1280</width>
        <height>720</height>
        <durationinseconds>5894</durationinseconds>
      </video>
      <audio>
        <codec>aac</codec>
        <language>und</language>
        <channels>2</channels>
      </audio>
    </streamdetails>
  </fileinfo>
  <actor>
    <name>Paul Rudd</name>
    <role>George</role>
    <order>0</order>
  </actor>
  <ratings>
    <rating name="themoviedb" max="10" default="true">
      <value>5.520000</value>
      <votes>1058</votes>
    </rating>
  </ratings>
</movie>
''';

      final parsed = parser.parseMovie(xml);
      expect(parsed.title, 'Wanderlust');
      expect(parsed.year, 2012);
      expect(parsed.countries, ['United States of America']);
      expect(parsed.genres, ['Comedy', 'Romance']);
      expect(parsed.streamDetails?.videoWidth, 1280);
      expect(parsed.artwork.any((a) => a.aspect == 'poster'), isTrue);
      expect(parsed.artwork.any((a) => a.aspect == 'fanart'), isTrue);
      expect(
        parsed.credits.where((c) => c.roleType == 'actor').first.name,
        'Paul Rudd',
      );
      expect(
        parsed.credits.where((c) => c.roleType == 'director').single.name,
        'David Wain',
      );
    });
  });

  group('SrtService', () {
    final srt = SrtService();

    test('parses and round-trips cues', () {
      const content = '''
1
00:00:30,910 --> 00:00:32,780
Cartman Gets an Anal Probe

2
00:00:35,580 --> 00:00:40,110
Damn it! My little brother's trying
to follow me to school again.
''';

      final cues = srt.parse(content);
      expect(cues.length, 2);
      expect(cues.first.startMs, 30910);
      expect(cues.first.text, 'Cartman Gets an Anal Probe');
      expect(cues[1].text.contains("little brother's trying"), isTrue);

      final written = srt.writeParsed(cues);
      final again = srt.parse(written);
      expect(again.length, 2);
      expect(again[1].endMs, cues[1].endMs);
    });
  });
}
