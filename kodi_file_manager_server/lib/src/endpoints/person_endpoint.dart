import 'dart:io';
import 'dart:typed_data';

import 'package:kodi_file_manager_server/src/generated/protocol.dart';
import 'package:kodi_file_manager_server/src/services/person/person_image_service.dart';
import 'package:serverpod/serverpod.dart';

class PersonEndpoint extends Endpoint {
  final _images = PersonImageService();

  Future<List<Person>> search(Session session, String query) async {
    final q = query.trim();
    if (q.isEmpty) {
      return Person.db.find(session, orderBy: (t) => t.name, limit: 200);
    }
    return Person.db.find(
      session,
      where: (t) => t.name.ilike('%$q%'),
      orderBy: (t) => t.name,
      limit: 200,
    );
  }

  /// Create a person by name (for adding cast/crew).
  Future<Person> create(Session session, String name) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      throw AppException(message: 'Person name is required');
    }
    final existing = await Person.db.findFirstRow(
      session,
      where: (t) => t.name.equals(trimmed),
    );
    if (existing != null) return existing;
    final now = DateTime.now().toUtc();
    return Person.db.insertRow(
      session,
      Person(name: trimmed, createdAt: now, updatedAt: now),
    );
  }

  /// Update a person's display name.
  Future<PersonDetail> updateName(
    Session session,
    int personId,
    String name,
  ) async {
    final person = await _requirePerson(session, personId);
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      throw AppException(message: 'Person name is required');
    }
    person.name = trimmed;
    person.updatedAt = DateTime.now().toUtc();
    await Person.db.updateRow(session, person);
    return getDetail(session, personId);
  }

  Future<PersonDetail> getDetail(Session session, int personId) async {
    final person = await _requirePerson(session, personId);
    final credits = await Credit.db.find(
      session,
      where: (t) => t.personId.equals(personId),
      orderBy: (t) => t.sortOrder,
    );

    final summaries = <PersonCreditSummary>[];
    for (final credit in credits) {
      final title = await _mediaTitle(
        session,
        credit.mediaKind,
        credit.mediaId,
      );
      summaries.add(
        PersonCreditSummary(
          mediaKind: credit.mediaKind,
          mediaId: credit.mediaId,
          mediaTitle: title,
          role: credit.role,
          character: credit.character,
        ),
      );
    }

    final hasLocalImage = person.localImagePath != null &&
        await File(person.localImagePath!).exists();

    return PersonDetail(
      person: person,
      credits: summaries,
      hasLocalImage: hasLocalImage,
    );
  }

  Future<ByteData?> getImage(Session session, int personId) async {
    final person = await _requirePerson(session, personId);
    return _images.readImageBytes(person);
  }

  /// Set/replace the person's image by downloading [imageUrl].
  Future<PersonDetail> setImageFromUrl(
    Session session,
    int personId,
    String imageUrl,
  ) async {
    final person = await _requirePerson(session, personId);
    await _images.setImageFromUrl(session, person, imageUrl, force: true);
    return getDetail(session, personId);
  }

  /// Upload image bytes for a person (from the Flutter client file picker).
  Future<PersonDetail> uploadImage(
    Session session,
    int personId,
    ByteData imageBytes,
    String? fileName,
    String? contentType,
  ) async {
    final person = await _requirePerson(session, personId);
    final bytes = imageBytes.buffer.asUint8List(
      imageBytes.offsetInBytes,
      imageBytes.lengthInBytes,
    );
    await _images.saveUploadedImage(
      session,
      person,
      bytes: bytes,
      contentType: contentType,
      fileName: fileName,
    );
    return getDetail(session, personId);
  }

  /// Re-download image from the stored remote thumb URL if present.
  Future<Person> refreshImage(Session session, int personId) async {
    final person = await _requirePerson(session, personId);
    if (person.localImagePath != null) {
      person.localImagePath = null;
      await Person.db.updateRow(session, person);
    }
    return _images.ensureDownloaded(session, person);
  }

  Future<Person> _requirePerson(Session session, int personId) async {
    final person = await Person.db.findById(session, personId);
    if (person == null) {
      throw AppException(message: 'Person not found', details: '$personId');
    }
    return person;
  }

  Future<String> _mediaTitle(
    Session session,
    MediaKind mediaKind,
    int mediaId,
  ) async {
    switch (mediaKind) {
      case MediaKind.tvShow:
        final show = await TvShow.db.findById(session, mediaId);
        return show?.title ?? 'TV show #$mediaId';
      case MediaKind.episode:
        final episode = await Episode.db.findById(session, mediaId);
        if (episode == null) return 'Episode #$mediaId';
        return 'S${episode.season.toString().padLeft(2, '0')}'
            'E${episode.episodeNumber.toString().padLeft(2, '0')} · ${episode.title}';
      case MediaKind.movie:
        final movie = await Movie.db.findById(session, mediaId);
        return movie?.title ?? 'Movie #$mediaId';
      case MediaKind.musicVideo:
        final musicVideo = await MusicVideo.db.findById(session, mediaId);
        return musicVideo?.title ?? 'Music video #$mediaId';
      case MediaKind.album:
        final album = await Album.db.findById(session, mediaId);
        return album?.title ?? 'Album #$mediaId';
      case MediaKind.artist:
        final artist = await Artist.db.findById(session, mediaId);
        return artist?.name ?? 'Artist #$mediaId';
    }
  }
}
