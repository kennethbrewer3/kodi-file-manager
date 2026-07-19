import 'package:flutter/material.dart';
import 'package:kodi_file_manager_client/kodi_file_manager_client.dart';

import '../main.dart';
import '../utils/download_file.dart';
import '../utils/nfo_file_name.dart';
import '../widgets/media_image_editor.dart';
import '../widgets/media_poster.dart';
import '../widgets/metadata/album_artist_credits_editor.dart';
import '../widgets/metadata/artwork_rows_editor.dart';
import '../widgets/metadata/external_ids_editor.dart';
import '../widgets/metadata/form_fields.dart';
import '../widgets/metadata/string_list_editor.dart';

class AlbumDetailScreen extends StatefulWidget {
  const AlbumDetailScreen({super.key, required this.albumId});

  final int albumId;

  @override
  State<AlbumDetailScreen> createState() => _AlbumDetailScreenState();
}

class _AlbumDetailScreenState extends State<AlbumDetailScreen> {
  late Future<AlbumDetail> _future;
  Album? _album;
  List<AlbumArtistCreditDraft> _artistCredits = [];
  List<ExternalId> _externalIds = [];
  List<Artwork> _artwork = [];
  String? _status;
  bool _busy = false;
  int _posterToken = 0;
  int _formEpoch = 0;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<AlbumDetail> _load() async {
    final detail = await client.nfo.getAlbumDetail(widget.albumId);
    _album = detail.album;
    _artistCredits = albumArtistDraftsFrom(detail.artistCredits);
    _externalIds = [...detail.externalIds];
    _artwork = [...detail.artwork];
    _formEpoch++;
    return detail;
  }

  void _reload() {
    setState(() {
      _status = null;
      _future = _load();
    });
  }

  Future<void> _save() async {
    final album = _album;
    if (album == null) return;
    if (album.title.trim().isEmpty) {
      setState(() => _status = 'Title is required');
      return;
    }
    setState(() {
      _busy = true;
      _status = null;
    });
    try {
      await client.nfo.updateAlbum(album);
      await client.nfo.replaceAlbumArtistCredits(
        widget.albumId,
        [
          for (var i = 0; i < _artistCredits.length; i++)
            AlbumArtistCreditDraft(
              artistName: _artistCredits[i].artistName,
              musicBrainzArtistId: _artistCredits[i].musicBrainzArtistId,
              sortOrder: i,
            ),
        ],
      );
      await client.nfo.replaceExternalIds(
        MediaKind.album,
        widget.albumId,
        _externalIds,
      );
      await client.nfo.replaceArtwork(
        MediaKind.album,
        widget.albumId,
        _artwork,
      );
      setState(() => _status = 'Saved to database');
      _reload();
    } catch (e) {
      setState(() => _status = 'Save failed: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _export() async {
    final path =
        await client.nfo.exportNfo(MediaKind.album, widget.albumId);
    setState(() => _status = 'Exported NFO to $path');
  }

  Future<void> _downloadNfo(Album album) async {
    setState(() {
      _busy = true;
      _status = null;
    });
    try {
      final xml = await client.nfo.previewNfoXml(
        MediaKind.album,
        widget.albumId,
      );
      final fileName = nfoFileName(
        nfoPath: album.nfoPath,
        title: album.title,
        fallback: 'album',
      );
      downloadTextFile(fileName, xml);
      setState(() => _status = 'Downloaded $fileName');
    } catch (e) {
      setState(() => _status = 'Download failed: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  bool _hasLocalPoster(AlbumDetail detail) {
    return detail.artwork.any(
      (art) =>
          art.localImagePath != null &&
          art.aspect.toLowerCase() != 'fanart',
    );
  }

  Future<void> _restore({required bool preferOriginal}) async {
    final path = await client.nfo.restoreNfo(
      MediaKind.album,
      widget.albumId,
      preferOriginal,
    );
    setState(() => _status = 'Restored NFO to $path');
    _reload();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Album')),
      body: FutureBuilder<AlbumDetail>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting &&
              _album == null) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError && _album == null) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final detail = snapshot.data;
          final album = _album;
          if (album == null) {
            return const Center(child: CircularProgressIndicator());
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            key: ValueKey('album-form-$_formEpoch'),
            children: [
              Center(
                child: MediaPoster(
                  mediaId: widget.albumId,
                  kind: MediaPosterKind.album,
                  hasLocalPoster:
                      detail != null ? _hasLocalPoster(detail) : false,
                  width: 180,
                  height: 180,
                  placeholderIcon: Icons.album_outlined,
                  refreshToken: _posterToken,
                ),
              ),
              const SizedBox(height: 16),
              MediaImageEditor(
                mediaKind: MediaKind.album,
                mediaId: widget.albumId,
                title: 'Cover art',
                onChanged: () {
                  setState(() => _posterToken++);
                  _reload();
                },
              ),
              MetaSection(title: 'Core', children: [
                  MetaTextField(
                    label: 'Title',
                    value: album.title,
                    onChanged: (v) => album.title = v ?? '',
                  ),
                  MetaTextField(
                    label: 'Album type',
                    value: album.albumType,
                    onChanged: (v) => album.albumType = v,
                  ),
                  MetaTextField(
                    label: 'Label',
                    value: album.label,
                    onChanged: (v) => album.label = v,
                  ),
                  MetaTextField(
                    label: 'Review',
                    value: album.review,
                    maxLines: 5,
                    onChanged: (v) => album.review = v,
                  ),
                  StringListEditor(
                    label: 'Genres',
                    values: album.genres ?? const [],
                    onChanged: (v) =>
                        setState(() => album.genres = v.isEmpty ? null : v),
                  ),
                  StringListEditor(
                    label: 'Styles',
                    values: album.styles ?? const [],
                    onChanged: (v) =>
                        setState(() => album.styles = v.isEmpty ? null : v),
                  ),
                  StringListEditor(
                    label: 'Moods',
                    values: album.moods ?? const [],
                    onChanged: (v) =>
                        setState(() => album.moods = v.isEmpty ? null : v),
                  ),
                  StringListEditor(
                    label: 'Themes',
                    values: album.themes ?? const [],
                    onChanged: (v) =>
                        setState(() => album.themes = v.isEmpty ? null : v),
                  ),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Compilation'),
                    value: album.compilation,
                    onChanged: (v) =>
                        setState(() => album.compilation = v ?? false),
                  ),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Box set'),
                    value: album.boxset,
                    onChanged: (v) =>
                        setState(() => album.boxset = v ?? false),
                  ),
              ]),
              MetaSection(title: 'Dates & ratings', children: [
                  MetaIntField(
                    label: 'Year',
                    value: album.year,
                    onChanged: (v) => album.year = v,
                  ),
                  MetaDateField(
                    label: 'Release date',
                    value: album.releaseDate,
                    onChanged: (v) => setState(() => album.releaseDate = v),
                  ),
                  MetaDoubleField(
                    label: 'Rating',
                    value: album.rating,
                    onChanged: (v) => album.rating = v,
                  ),
                  MetaDoubleField(
                    label: 'Rating max',
                    value: album.ratingMax,
                    onChanged: (v) => album.ratingMax = v,
                  ),
                  MetaDoubleField(
                    label: 'User rating',
                    value: album.userrating,
                    onChanged: (v) => album.userrating = v,
                  ),
                  MetaDoubleField(
                    label: 'User rating max',
                    value: album.userratingMax,
                    onChanged: (v) => album.userratingMax = v,
                  ),
                  MetaIntField(
                    label: 'Votes',
                    value: album.votes,
                    onChanged: (v) => album.votes = v,
                  ),
                  MetaTextField(
                    label: 'MusicBrainz Album ID',
                    value: album.musicBrainzAlbumId,
                    onChanged: (v) => album.musicBrainzAlbumId = v,
                  ),
              ]),
              MetaSection(title: 'Paths', children: [
                  MetaTextField(
                    label: 'NFO path',
                    value: album.nfoPath,
                    onChanged: (v) => album.nfoPath = v,
                  ),
                  MetaTextField(
                    label: 'Directory path',
                    value: album.directoryPath,
                    onChanged: (v) => album.directoryPath = v,
                  ),
              ]),
              const SizedBox(height: 16),
              AlbumArtistCreditsEditor(
                credits: _artistCredits,
                onChanged: (v) => setState(() => _artistCredits = v),
              ),
              const SizedBox(height: 12),
              ExternalIdsEditor(
                ids: _externalIds,
                onChanged: (v) => setState(() => _externalIds = v),
              ),
              const SizedBox(height: 12),
              ArtworkRowsEditor(
                artwork: _artwork,
                onChanged: (v) => setState(() => _artwork = v),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  FilledButton(
                    onPressed: _busy ? null : _save,
                    child: const Text('Save all'),
                  ),
                  OutlinedButton(
                    onPressed: _busy ? null : _export,
                    child: const Text('Export NFO'),
                  ),
                  OutlinedButton(
                    onPressed: _busy ? null : () => _downloadNfo(album),
                    child: const Text('Download NFO'),
                  ),
                  OutlinedButton(
                    onPressed: _busy
                        ? null
                        : () => _restore(preferOriginal: true),
                    child: const Text('Restore original'),
                  ),
                  OutlinedButton(
                    onPressed: _busy
                        ? null
                        : () => _restore(preferOriginal: false),
                    child: const Text('Restore last export'),
                  ),
                ],
              ),
              if (_status != null) ...[
                const SizedBox(height: 8),
                Text(_status!),
              ],
            ],
          );
        },
      ),
    );
  }
}
