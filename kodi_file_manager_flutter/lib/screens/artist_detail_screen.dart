import 'package:flutter/material.dart';
import 'package:kodi_file_manager_client/kodi_file_manager_client.dart';

import '../main.dart';
import '../utils/download_file.dart';
import '../utils/nfo_file_name.dart';
import '../widgets/media_image_editor.dart';
import '../widgets/media_poster.dart';
import '../widgets/metadata/artwork_rows_editor.dart';
import '../widgets/metadata/external_ids_editor.dart';
import '../widgets/metadata/form_fields.dart';
import '../widgets/metadata/string_list_editor.dart';

class ArtistDetailScreen extends StatefulWidget {
  const ArtistDetailScreen({super.key, required this.artistId});

  final int artistId;

  @override
  State<ArtistDetailScreen> createState() => _ArtistDetailScreenState();
}

class _ArtistDetailScreenState extends State<ArtistDetailScreen> {
  late Future<ArtistDetail> _future;
  Artist? _artist;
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

  Future<ArtistDetail> _load() async {
    final detail = await client.nfo.getArtistDetail(widget.artistId);
    _artist = detail.artist;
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
    final artist = _artist;
    if (artist == null) return;
    if (artist.name.trim().isEmpty) {
      setState(() => _status = 'Name is required');
      return;
    }
    setState(() {
      _busy = true;
      _status = null;
    });
    try {
      await client.nfo.updateArtist(artist);
      await client.nfo.replaceExternalIds(
        MediaKind.artist,
        widget.artistId,
        _externalIds,
      );
      await client.nfo.replaceArtwork(
        MediaKind.artist,
        widget.artistId,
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
        await client.nfo.exportNfo(MediaKind.artist, widget.artistId);
    setState(() => _status = 'Exported NFO to $path');
  }

  Future<void> _downloadNfo(Artist artist) async {
    setState(() {
      _busy = true;
      _status = null;
    });
    try {
      final xml = await client.nfo.previewNfoXml(
        MediaKind.artist,
        widget.artistId,
      );
      final fileName = nfoFileName(
        nfoPath: artist.nfoPath,
        title: artist.name,
        fallback: 'artist',
      );
      downloadTextFile(fileName, xml);
      setState(() => _status = 'Downloaded $fileName');
    } catch (e) {
      setState(() => _status = 'Download failed: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  bool _hasLocalPoster(ArtistDetail detail) {
    return detail.artwork.any(
      (art) =>
          art.localImagePath != null &&
          art.aspect.toLowerCase() != 'fanart',
    );
  }

  Future<void> _restore({required bool preferOriginal}) async {
    final path = await client.nfo.restoreNfo(
      MediaKind.artist,
      widget.artistId,
      preferOriginal,
    );
    setState(() => _status = 'Restored NFO to $path');
    _reload();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Artist')),
      body: FutureBuilder<ArtistDetail>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting &&
              _artist == null) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError && _artist == null) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final detail = snapshot.data;
          final artist = _artist;
          if (artist == null) {
            return const Center(child: CircularProgressIndicator());
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            key: ValueKey('artist-form-$_formEpoch'),
            children: [
              Center(
                child: MediaPoster(
                  mediaId: widget.artistId,
                  kind: MediaPosterKind.artist,
                  hasLocalPoster:
                      detail != null ? _hasLocalPoster(detail) : false,
                  width: 180,
                  height: 180,
                  placeholderIcon: Icons.person_outline,
                  refreshToken: _posterToken,
                ),
              ),
              const SizedBox(height: 16),
              MediaImageEditor(
                mediaKind: MediaKind.artist,
                mediaId: widget.artistId,
                title: 'Artist image',
                onChanged: () {
                  setState(() => _posterToken++);
                  _reload();
                },
              ),
              MetaSection(title: 'Core', children: [
                MetaTextField(
                  label: 'Name',
                  value: artist.name,
                  onChanged: (v) => artist.name = v ?? '',
                ),
                MetaTextField(
                  label: 'Sort name',
                  value: artist.sortName,
                  onChanged: (v) => artist.sortName = v,
                ),
                MetaTextField(
                  label: 'Type',
                  value: artist.artistType,
                  onChanged: (v) => artist.artistType = v,
                ),
                MetaTextField(
                  label: 'Gender',
                  value: artist.gender,
                  onChanged: (v) => artist.gender = v,
                ),
                MetaTextField(
                  label: 'Disambiguation',
                  value: artist.disambiguation,
                  onChanged: (v) => artist.disambiguation = v,
                ),
                StringListEditor(
                  label: 'Genres',
                  values: artist.genres ?? const [],
                  onChanged: (v) =>
                      setState(() => artist.genres = v.isEmpty ? null : v),
                ),
                StringListEditor(
                  label: 'Styles',
                  values: artist.styles ?? const [],
                  onChanged: (v) =>
                      setState(() => artist.styles = v.isEmpty ? null : v),
                ),
                StringListEditor(
                  label: 'Moods',
                  values: artist.moods ?? const [],
                  onChanged: (v) =>
                      setState(() => artist.moods = v.isEmpty ? null : v),
                ),
                StringListEditor(
                  label: 'Years active',
                  values: artist.yearsActive ?? const [],
                  onChanged: (v) =>
                      setState(() => artist.yearsActive = v.isEmpty ? null : v),
                ),
              ]),
              MetaSection(title: 'Life & identity', children: [
                MetaTextField(
                  label: 'Born',
                  value: artist.born,
                  onChanged: (v) => artist.born = v,
                ),
                MetaTextField(
                  label: 'Formed',
                  value: artist.formed,
                  onChanged: (v) => artist.formed = v,
                ),
                MetaTextField(
                  label: 'Died',
                  value: artist.died,
                  onChanged: (v) => artist.died = v,
                ),
                MetaTextField(
                  label: 'Disbanded',
                  value: artist.disbanded,
                  onChanged: (v) => artist.disbanded = v,
                ),
                MetaTextField(
                  label: 'Biography',
                  value: artist.biography,
                  maxLines: 8,
                  onChanged: (v) => artist.biography = v,
                ),
                MetaTextField(
                  label: 'MusicBrainz Artist ID',
                  value: artist.musicBrainzArtistId,
                  onChanged: (v) => artist.musicBrainzArtistId = v,
                ),
              ]),
              MetaSection(title: 'Paths', children: [
                MetaTextField(
                  label: 'NFO path',
                  value: artist.nfoPath,
                  onChanged: (v) => artist.nfoPath = v,
                ),
                MetaTextField(
                  label: 'Directory path',
                  value: artist.directoryPath,
                  onChanged: (v) => artist.directoryPath = v,
                ),
              ]),
              const SizedBox(height: 16),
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
                    onPressed: _busy ? null : () => _downloadNfo(artist),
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
