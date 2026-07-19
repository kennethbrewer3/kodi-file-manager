/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters

library protocol; // ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:serverpod/serverpod.dart' as _i1;
import 'package:serverpod/protocol.dart' as _i2;
import 'album.dart' as _i3;
import 'album_artist_credit.dart' as _i4;
import 'album_artist_credit_draft.dart' as _i5;
import 'album_detail.dart' as _i6;
import 'app_exception.dart' as _i7;
import 'artist.dart' as _i8;
import 'artist_detail.dart' as _i9;
import 'artwork.dart' as _i10;
import 'clear_database_result.dart' as _i11;
import 'credit.dart' as _i12;
import 'credit_draft.dart' as _i13;
import 'credit_role.dart' as _i14;
import 'credit_with_person.dart' as _i15;
import 'episode.dart' as _i16;
import 'episode_detail.dart' as _i17;
import 'example.dart' as _i18;
import 'external_id.dart' as _i19;
import 'file_entry.dart' as _i20;
import 'import_batch_result.dart' as _i21;
import 'import_item_result.dart' as _i22;
import 'import_result.dart' as _i23;
import 'library_root.dart' as _i24;
import 'media_kind.dart' as _i25;
import 'movie.dart' as _i26;
import 'movie_detail.dart' as _i27;
import 'music_video.dart' as _i28;
import 'music_video_detail.dart' as _i29;
import 'named_season.dart' as _i30;
import 'nfo_snapshot.dart' as _i31;
import 'nfo_upload.dart' as _i32;
import 'person.dart' as _i33;
import 'person_credit_summary.dart' as _i34;
import 'person_detail.dart' as _i35;
import 'rating.dart' as _i36;
import 'srt_upload.dart' as _i37;
import 'subtitle_cue.dart' as _i38;
import 'subtitle_track.dart' as _i39;
import 'subtitle_track_detail.dart' as _i40;
import 'tv_show.dart' as _i41;
import 'tv_show_detail.dart' as _i42;
import 'tvdb_import_result.dart' as _i43;
import 'protocol.dart' as _i44;
import 'package:kodi_file_manager_server/src/generated/library_root.dart'
    as _i45;
import 'package:kodi_file_manager_server/src/generated/file_entry.dart' as _i46;
import 'package:kodi_file_manager_server/src/generated/nfo_upload.dart' as _i47;
import 'package:kodi_file_manager_server/src/generated/tv_show.dart' as _i48;
import 'package:kodi_file_manager_server/src/generated/episode.dart' as _i49;
import 'package:kodi_file_manager_server/src/generated/movie.dart' as _i50;
import 'package:kodi_file_manager_server/src/generated/music_video.dart'
    as _i51;
import 'package:kodi_file_manager_server/src/generated/album.dart' as _i52;
import 'package:kodi_file_manager_server/src/generated/album_artist_credit_draft.dart'
    as _i53;
import 'package:kodi_file_manager_server/src/generated/artist.dart' as _i54;
import 'package:kodi_file_manager_server/src/generated/rating.dart' as _i55;
import 'package:kodi_file_manager_server/src/generated/external_id.dart'
    as _i56;
import 'package:kodi_file_manager_server/src/generated/named_season.dart'
    as _i57;
import 'package:kodi_file_manager_server/src/generated/credit_draft.dart'
    as _i58;
import 'package:kodi_file_manager_server/src/generated/artwork.dart' as _i59;
import 'package:kodi_file_manager_server/src/generated/person.dart' as _i60;
import 'package:kodi_file_manager_server/src/generated/srt_upload.dart' as _i61;
import 'package:kodi_file_manager_server/src/generated/subtitle_cue.dart'
    as _i62;
export 'album.dart';
export 'album_artist_credit.dart';
export 'album_artist_credit_draft.dart';
export 'album_detail.dart';
export 'app_exception.dart';
export 'artist.dart';
export 'artist_detail.dart';
export 'artwork.dart';
export 'clear_database_result.dart';
export 'credit.dart';
export 'credit_draft.dart';
export 'credit_role.dart';
export 'credit_with_person.dart';
export 'episode.dart';
export 'episode_detail.dart';
export 'example.dart';
export 'external_id.dart';
export 'file_entry.dart';
export 'import_batch_result.dart';
export 'import_item_result.dart';
export 'import_result.dart';
export 'library_root.dart';
export 'media_kind.dart';
export 'movie.dart';
export 'movie_detail.dart';
export 'music_video.dart';
export 'music_video_detail.dart';
export 'named_season.dart';
export 'nfo_snapshot.dart';
export 'nfo_upload.dart';
export 'person.dart';
export 'person_credit_summary.dart';
export 'person_detail.dart';
export 'rating.dart';
export 'srt_upload.dart';
export 'subtitle_cue.dart';
export 'subtitle_track.dart';
export 'subtitle_track_detail.dart';
export 'tv_show.dart';
export 'tv_show_detail.dart';
export 'tvdb_import_result.dart';

class Protocol extends _i1.SerializationManagerServer {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  static final List<_i2.TableDefinition> targetTableDefinitions = [
    _i2.TableDefinition(
      name: 'album',
      dartName: 'Album',
      schema: 'public',
      module: 'kodi_file_manager',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'album_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'title',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'genres',
          columnType: _i2.ColumnType.json,
          isNullable: true,
          dartType: 'List<String>?',
        ),
        _i2.ColumnDefinition(
          name: 'styles',
          columnType: _i2.ColumnType.json,
          isNullable: true,
          dartType: 'List<String>?',
        ),
        _i2.ColumnDefinition(
          name: 'moods',
          columnType: _i2.ColumnType.json,
          isNullable: true,
          dartType: 'List<String>?',
        ),
        _i2.ColumnDefinition(
          name: 'themes',
          columnType: _i2.ColumnType.json,
          isNullable: true,
          dartType: 'List<String>?',
        ),
        _i2.ColumnDefinition(
          name: 'compilation',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _i2.ColumnDefinition(
          name: 'boxset',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _i2.ColumnDefinition(
          name: 'review',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'albumType',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'releaseDate',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'label',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'rating',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _i2.ColumnDefinition(
          name: 'ratingMax',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _i2.ColumnDefinition(
          name: 'userrating',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _i2.ColumnDefinition(
          name: 'userratingMax',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _i2.ColumnDefinition(
          name: 'votes',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'year',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'musicBrainzAlbumId',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'nfoPath',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'directoryPath',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'album_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'album_title_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'title',
            )
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'album_nfo_path_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'nfoPath',
            )
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'album_artist_credit',
      dartName: 'AlbumArtistCredit',
      schema: 'public',
      module: 'kodi_file_manager',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'album_artist_credit_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'albumId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'artistName',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'musicBrainzArtistId',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'sortOrder',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'album_artist_credit_fk_0',
          columns: ['albumId'],
          referenceTable: 'album',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        )
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'album_artist_credit_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'album_artist_credit_album_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'albumId',
            )
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'artist',
      dartName: 'Artist',
      schema: 'public',
      module: 'kodi_file_manager',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'artist_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'sortName',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'artistType',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'gender',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'disambiguation',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'genres',
          columnType: _i2.ColumnType.json,
          isNullable: true,
          dartType: 'List<String>?',
        ),
        _i2.ColumnDefinition(
          name: 'styles',
          columnType: _i2.ColumnType.json,
          isNullable: true,
          dartType: 'List<String>?',
        ),
        _i2.ColumnDefinition(
          name: 'moods',
          columnType: _i2.ColumnType.json,
          isNullable: true,
          dartType: 'List<String>?',
        ),
        _i2.ColumnDefinition(
          name: 'yearsActive',
          columnType: _i2.ColumnType.json,
          isNullable: true,
          dartType: 'List<String>?',
        ),
        _i2.ColumnDefinition(
          name: 'born',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'formed',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'biography',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'died',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'disbanded',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'musicBrainzArtistId',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'nfoPath',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'directoryPath',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'artist_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'artist_name_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'name',
            )
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'artist_nfo_path_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'nfoPath',
            )
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'artwork',
      dartName: 'Artwork',
      schema: 'public',
      module: 'kodi_file_manager',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'artwork_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'mediaKind',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'protocol:MediaKind',
        ),
        _i2.ColumnDefinition(
          name: 'mediaId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'aspect',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'type',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'season',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'url',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'preview',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'dim',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'colors',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'spoof',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'cache',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'localImagePath',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'imageContentType',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'sortOrder',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'artwork_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'artwork_media_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'mediaKind',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'mediaId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'credit',
      dartName: 'Credit',
      schema: 'public',
      module: 'kodi_file_manager',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'credit_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'personId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'mediaKind',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'protocol:MediaKind',
        ),
        _i2.ColumnDefinition(
          name: 'mediaId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'role',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'protocol:CreditRole',
        ),
        _i2.ColumnDefinition(
          name: 'character',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'sortOrder',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'thumb',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'credit_fk_0',
          columns: ['personId'],
          referenceTable: 'person',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        )
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'credit_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'credit_media_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'mediaKind',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'mediaId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'credit_person_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'personId',
            )
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'episode',
      dartName: 'Episode',
      schema: 'public',
      module: 'kodi_file_manager',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'episode_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'tvShowId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'title',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'sortTitle',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'showTitle',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'plot',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'outline',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'tagline',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'mpaa',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'certification',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'studio',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'genres',
          columnType: _i2.ColumnType.json,
          isNullable: true,
          dartType: 'List<String>?',
        ),
        _i2.ColumnDefinition(
          name: 'tags',
          columnType: _i2.ColumnType.json,
          isNullable: true,
          dartType: 'List<String>?',
        ),
        _i2.ColumnDefinition(
          name: 'season',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'episodeNumber',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'displaySeason',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'displayEpisode',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'runtime',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'userrating',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _i2.ColumnDefinition(
          name: 'top250',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'playcount',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'lastPlayed',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'dateAdded',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'premiered',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'year',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'status',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'code',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'aired',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'trailer',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'kodiId',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'thumb',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'videoPath',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'nfoPath',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'videoCodec',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'videoAspect',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _i2.ColumnDefinition(
          name: 'videoWidth',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'videoHeight',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'durationInSeconds',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'stereoMode',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'audioCodec',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'audioLanguage',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'audioChannels',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'subtitleLanguage',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'episode_fk_0',
          columns: ['tvShowId'],
          referenceTable: 'tv_show',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        )
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'episode_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'episode_show_season_ep_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'tvShowId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'season',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'episodeNumber',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'episode_nfo_path_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'nfoPath',
            )
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'external_id',
      dartName: 'ExternalId',
      schema: 'public',
      module: 'kodi_file_manager',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'external_id_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'mediaKind',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'protocol:MediaKind',
        ),
        _i2.ColumnDefinition(
          name: 'mediaId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'type',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'value',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'isDefault',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'external_id_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'external_id_media_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'mediaKind',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'mediaId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'external_id_type_value_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'type',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'value',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'library_root',
      dartName: 'LibraryRoot',
      schema: 'public',
      module: 'kodi_file_manager',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'library_root_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'path',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'label',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'enabled',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'library_root_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'library_root_path_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'path',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'movie',
      dartName: 'Movie',
      schema: 'public',
      module: 'kodi_file_manager',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'movie_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'title',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'sortTitle',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'originalTitle',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'plot',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'outline',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'tagline',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'mpaa',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'certification',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'studio',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'genres',
          columnType: _i2.ColumnType.json,
          isNullable: true,
          dartType: 'List<String>?',
        ),
        _i2.ColumnDefinition(
          name: 'countries',
          columnType: _i2.ColumnType.json,
          isNullable: true,
          dartType: 'List<String>?',
        ),
        _i2.ColumnDefinition(
          name: 'tags',
          columnType: _i2.ColumnType.json,
          isNullable: true,
          dartType: 'List<String>?',
        ),
        _i2.ColumnDefinition(
          name: 'setName',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'setOverview',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'setTmdbId',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'premiered',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'year',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'status',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'runtime',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'userrating',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _i2.ColumnDefinition(
          name: 'top250',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'playcount',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'lastPlayed',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'dateAdded',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'trailer',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'code',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'aired',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'kodiId',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'nfoPath',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'directoryPath',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'videoPath',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'videoCodec',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'videoAspect',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _i2.ColumnDefinition(
          name: 'videoWidth',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'videoHeight',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'durationInSeconds',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'stereoMode',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'audioCodec',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'audioLanguage',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'audioChannels',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'subtitleLanguage',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'movie_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'movie_title_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'title',
            )
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'movie_nfo_path_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'nfoPath',
            )
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'music_video',
      dartName: 'MusicVideo',
      schema: 'public',
      module: 'kodi_file_manager',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'music_video_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'title',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'sortTitle',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'artists',
          columnType: _i2.ColumnType.json,
          isNullable: true,
          dartType: 'List<String>?',
        ),
        _i2.ColumnDefinition(
          name: 'album',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'track',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'plot',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'outline',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'tagline',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'mpaa',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'certification',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'genres',
          columnType: _i2.ColumnType.json,
          isNullable: true,
          dartType: 'List<String>?',
        ),
        _i2.ColumnDefinition(
          name: 'tags',
          columnType: _i2.ColumnType.json,
          isNullable: true,
          dartType: 'List<String>?',
        ),
        _i2.ColumnDefinition(
          name: 'year',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'status',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'runtime',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'userrating',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _i2.ColumnDefinition(
          name: 'top250',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'playcount',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'lastPlayed',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'dateAdded',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'premiered',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'aired',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'trailer',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'code',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'kodiId',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'nfoPath',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'directoryPath',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'videoPath',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'videoCodec',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'videoAspect',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _i2.ColumnDefinition(
          name: 'videoWidth',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'videoHeight',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'durationInSeconds',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'stereoMode',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'audioCodec',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'audioLanguage',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'audioChannels',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'subtitleLanguage',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'music_video_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'music_video_title_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'title',
            )
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'music_video_nfo_path_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'nfoPath',
            )
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'named_season',
      dartName: 'NamedSeason',
      schema: 'public',
      module: 'kodi_file_manager',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'named_season_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'tvShowId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'number',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'named_season_fk_0',
          columns: ['tvShowId'],
          referenceTable: 'tv_show',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        )
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'named_season_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'named_season_show_number_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'tvShowId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'number',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'nfo_snapshot',
      dartName: 'NfoSnapshot',
      schema: 'public',
      module: 'kodi_file_manager',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'nfo_snapshot_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'mediaKind',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'protocol:MediaKind',
        ),
        _i2.ColumnDefinition(
          name: 'mediaId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'filePath',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'originalXml',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'lastExportedXml',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'importedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'exportedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'nfo_snapshot_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'nfo_snapshot_media_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'mediaKind',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'mediaId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'person',
      dartName: 'Person',
      schema: 'public',
      module: 'kodi_file_manager',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'person_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'thumb',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'localImagePath',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'imageContentType',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'person_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'person_name_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'name',
            )
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'rating',
      dartName: 'Rating',
      schema: 'public',
      module: 'kodi_file_manager',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'rating_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'mediaKind',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'protocol:MediaKind',
        ),
        _i2.ColumnDefinition(
          name: 'mediaId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'value',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _i2.ColumnDefinition(
          name: 'votes',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'max',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _i2.ColumnDefinition(
          name: 'isDefault',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'rating_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'rating_media_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'mediaKind',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'mediaId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'subtitle_cue',
      dartName: 'SubtitleCue',
      schema: 'public',
      module: 'kodi_file_manager',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'subtitle_cue_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'trackId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'index',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'startMs',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'endMs',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'text',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'subtitle_cue_fk_0',
          columns: ['trackId'],
          referenceTable: 'subtitle_track',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        )
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'subtitle_cue_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'subtitle_cue_track_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'trackId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'index',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'subtitle_track',
      dartName: 'SubtitleTrack',
      schema: 'public',
      module: 'kodi_file_manager',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'subtitle_track_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'episodeId',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'movieId',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'language',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'filePath',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'encoding',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'importedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'subtitle_track_fk_0',
          columns: ['episodeId'],
          referenceTable: 'episode',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _i2.ForeignKeyDefinition(
          constraintName: 'subtitle_track_fk_1',
          columns: ['movieId'],
          referenceTable: 'movie',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'subtitle_track_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'subtitle_track_episode_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'episodeId',
            )
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'subtitle_track_movie_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'movieId',
            )
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'subtitle_track_path_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'filePath',
            )
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'tv_show',
      dartName: 'TvShow',
      schema: 'public',
      module: 'kodi_file_manager',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'tv_show_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'title',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'sortTitle',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'originalTitle',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'showTitle',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'plot',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'outline',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'tagline',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'mpaa',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'certification',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'studio',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'genres',
          columnType: _i2.ColumnType.json,
          isNullable: true,
          dartType: 'List<String>?',
        ),
        _i2.ColumnDefinition(
          name: 'tags',
          columnType: _i2.ColumnType.json,
          isNullable: true,
          dartType: 'List<String>?',
        ),
        _i2.ColumnDefinition(
          name: 'premiered',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'year',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'status',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'runtime',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'userrating',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _i2.ColumnDefinition(
          name: 'top250',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'seasonCount',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'episodeCount',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'displaySeason',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'displayEpisode',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'playcount',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'lastPlayed',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'dateAdded',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'trailer',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'code',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'aired',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'kodiId',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'episodeGuideUrl',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'episodeGuideCache',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'nfoPath',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'directoryPath',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'tv_show_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'tv_show_title_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'title',
            )
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'tv_show_nfo_path_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'nfoPath',
            )
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    ..._i2.Protocol.targetTableDefinitions,
  ];

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    if (t == _i3.Album) {
      return _i3.Album.fromJson(data) as T;
    }
    if (t == _i4.AlbumArtistCredit) {
      return _i4.AlbumArtistCredit.fromJson(data) as T;
    }
    if (t == _i5.AlbumArtistCreditDraft) {
      return _i5.AlbumArtistCreditDraft.fromJson(data) as T;
    }
    if (t == _i6.AlbumDetail) {
      return _i6.AlbumDetail.fromJson(data) as T;
    }
    if (t == _i7.AppException) {
      return _i7.AppException.fromJson(data) as T;
    }
    if (t == _i8.Artist) {
      return _i8.Artist.fromJson(data) as T;
    }
    if (t == _i9.ArtistDetail) {
      return _i9.ArtistDetail.fromJson(data) as T;
    }
    if (t == _i10.Artwork) {
      return _i10.Artwork.fromJson(data) as T;
    }
    if (t == _i11.ClearDatabaseResult) {
      return _i11.ClearDatabaseResult.fromJson(data) as T;
    }
    if (t == _i12.Credit) {
      return _i12.Credit.fromJson(data) as T;
    }
    if (t == _i13.CreditDraft) {
      return _i13.CreditDraft.fromJson(data) as T;
    }
    if (t == _i14.CreditRole) {
      return _i14.CreditRole.fromJson(data) as T;
    }
    if (t == _i15.CreditWithPerson) {
      return _i15.CreditWithPerson.fromJson(data) as T;
    }
    if (t == _i16.Episode) {
      return _i16.Episode.fromJson(data) as T;
    }
    if (t == _i17.EpisodeDetail) {
      return _i17.EpisodeDetail.fromJson(data) as T;
    }
    if (t == _i18.Example) {
      return _i18.Example.fromJson(data) as T;
    }
    if (t == _i19.ExternalId) {
      return _i19.ExternalId.fromJson(data) as T;
    }
    if (t == _i20.FileEntry) {
      return _i20.FileEntry.fromJson(data) as T;
    }
    if (t == _i21.ImportBatchResult) {
      return _i21.ImportBatchResult.fromJson(data) as T;
    }
    if (t == _i22.ImportItemResult) {
      return _i22.ImportItemResult.fromJson(data) as T;
    }
    if (t == _i23.ImportResult) {
      return _i23.ImportResult.fromJson(data) as T;
    }
    if (t == _i24.LibraryRoot) {
      return _i24.LibraryRoot.fromJson(data) as T;
    }
    if (t == _i25.MediaKind) {
      return _i25.MediaKind.fromJson(data) as T;
    }
    if (t == _i26.Movie) {
      return _i26.Movie.fromJson(data) as T;
    }
    if (t == _i27.MovieDetail) {
      return _i27.MovieDetail.fromJson(data) as T;
    }
    if (t == _i28.MusicVideo) {
      return _i28.MusicVideo.fromJson(data) as T;
    }
    if (t == _i29.MusicVideoDetail) {
      return _i29.MusicVideoDetail.fromJson(data) as T;
    }
    if (t == _i30.NamedSeason) {
      return _i30.NamedSeason.fromJson(data) as T;
    }
    if (t == _i31.NfoSnapshot) {
      return _i31.NfoSnapshot.fromJson(data) as T;
    }
    if (t == _i32.NfoUpload) {
      return _i32.NfoUpload.fromJson(data) as T;
    }
    if (t == _i33.Person) {
      return _i33.Person.fromJson(data) as T;
    }
    if (t == _i34.PersonCreditSummary) {
      return _i34.PersonCreditSummary.fromJson(data) as T;
    }
    if (t == _i35.PersonDetail) {
      return _i35.PersonDetail.fromJson(data) as T;
    }
    if (t == _i36.Rating) {
      return _i36.Rating.fromJson(data) as T;
    }
    if (t == _i37.SrtUpload) {
      return _i37.SrtUpload.fromJson(data) as T;
    }
    if (t == _i38.SubtitleCue) {
      return _i38.SubtitleCue.fromJson(data) as T;
    }
    if (t == _i39.SubtitleTrack) {
      return _i39.SubtitleTrack.fromJson(data) as T;
    }
    if (t == _i40.SubtitleTrackDetail) {
      return _i40.SubtitleTrackDetail.fromJson(data) as T;
    }
    if (t == _i41.TvShow) {
      return _i41.TvShow.fromJson(data) as T;
    }
    if (t == _i42.TvShowDetail) {
      return _i42.TvShowDetail.fromJson(data) as T;
    }
    if (t == _i43.TvdbImportResult) {
      return _i43.TvdbImportResult.fromJson(data) as T;
    }
    if (t == _i1.getType<_i3.Album?>()) {
      return (data != null ? _i3.Album.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i4.AlbumArtistCredit?>()) {
      return (data != null ? _i4.AlbumArtistCredit.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i5.AlbumArtistCreditDraft?>()) {
      return (data != null ? _i5.AlbumArtistCreditDraft.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i6.AlbumDetail?>()) {
      return (data != null ? _i6.AlbumDetail.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i7.AppException?>()) {
      return (data != null ? _i7.AppException.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i8.Artist?>()) {
      return (data != null ? _i8.Artist.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i9.ArtistDetail?>()) {
      return (data != null ? _i9.ArtistDetail.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i10.Artwork?>()) {
      return (data != null ? _i10.Artwork.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i11.ClearDatabaseResult?>()) {
      return (data != null ? _i11.ClearDatabaseResult.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i12.Credit?>()) {
      return (data != null ? _i12.Credit.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i13.CreditDraft?>()) {
      return (data != null ? _i13.CreditDraft.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i14.CreditRole?>()) {
      return (data != null ? _i14.CreditRole.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i15.CreditWithPerson?>()) {
      return (data != null ? _i15.CreditWithPerson.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i16.Episode?>()) {
      return (data != null ? _i16.Episode.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i17.EpisodeDetail?>()) {
      return (data != null ? _i17.EpisodeDetail.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i18.Example?>()) {
      return (data != null ? _i18.Example.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i19.ExternalId?>()) {
      return (data != null ? _i19.ExternalId.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i20.FileEntry?>()) {
      return (data != null ? _i20.FileEntry.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i21.ImportBatchResult?>()) {
      return (data != null ? _i21.ImportBatchResult.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i22.ImportItemResult?>()) {
      return (data != null ? _i22.ImportItemResult.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i23.ImportResult?>()) {
      return (data != null ? _i23.ImportResult.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i24.LibraryRoot?>()) {
      return (data != null ? _i24.LibraryRoot.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i25.MediaKind?>()) {
      return (data != null ? _i25.MediaKind.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i26.Movie?>()) {
      return (data != null ? _i26.Movie.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i27.MovieDetail?>()) {
      return (data != null ? _i27.MovieDetail.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i28.MusicVideo?>()) {
      return (data != null ? _i28.MusicVideo.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i29.MusicVideoDetail?>()) {
      return (data != null ? _i29.MusicVideoDetail.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i30.NamedSeason?>()) {
      return (data != null ? _i30.NamedSeason.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i31.NfoSnapshot?>()) {
      return (data != null ? _i31.NfoSnapshot.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i32.NfoUpload?>()) {
      return (data != null ? _i32.NfoUpload.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i33.Person?>()) {
      return (data != null ? _i33.Person.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i34.PersonCreditSummary?>()) {
      return (data != null ? _i34.PersonCreditSummary.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i35.PersonDetail?>()) {
      return (data != null ? _i35.PersonDetail.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i36.Rating?>()) {
      return (data != null ? _i36.Rating.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i37.SrtUpload?>()) {
      return (data != null ? _i37.SrtUpload.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i38.SubtitleCue?>()) {
      return (data != null ? _i38.SubtitleCue.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i39.SubtitleTrack?>()) {
      return (data != null ? _i39.SubtitleTrack.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i40.SubtitleTrackDetail?>()) {
      return (data != null ? _i40.SubtitleTrackDetail.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i41.TvShow?>()) {
      return (data != null ? _i41.TvShow.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i42.TvShowDetail?>()) {
      return (data != null ? _i42.TvShowDetail.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i43.TvdbImportResult?>()) {
      return (data != null ? _i43.TvdbImportResult.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<List<String>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<String>(e)).toList()
          : null) as dynamic;
    }
    if (t == _i1.getType<List<String>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<String>(e)).toList()
          : null) as dynamic;
    }
    if (t == _i1.getType<List<String>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<String>(e)).toList()
          : null) as dynamic;
    }
    if (t == _i1.getType<List<String>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<String>(e)).toList()
          : null) as dynamic;
    }
    if (t == List<_i44.AlbumArtistCredit>) {
      return (data as List)
          .map((e) => deserialize<_i44.AlbumArtistCredit>(e))
          .toList() as dynamic;
    }
    if (t == List<_i44.Artwork>) {
      return (data as List).map((e) => deserialize<_i44.Artwork>(e)).toList()
          as dynamic;
    }
    if (t == List<_i44.ExternalId>) {
      return (data as List).map((e) => deserialize<_i44.ExternalId>(e)).toList()
          as dynamic;
    }
    if (t == _i1.getType<List<String>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<String>(e)).toList()
          : null) as dynamic;
    }
    if (t == _i1.getType<List<String>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<String>(e)).toList()
          : null) as dynamic;
    }
    if (t == _i1.getType<List<String>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<String>(e)).toList()
          : null) as dynamic;
    }
    if (t == _i1.getType<List<String>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<String>(e)).toList()
          : null) as dynamic;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList()
          as dynamic;
    }
    if (t == _i1.getType<List<String>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<String>(e)).toList()
          : null) as dynamic;
    }
    if (t == _i1.getType<List<String>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<String>(e)).toList()
          : null) as dynamic;
    }
    if (t == List<_i44.Rating>) {
      return (data as List).map((e) => deserialize<_i44.Rating>(e)).toList()
          as dynamic;
    }
    if (t == List<_i44.CreditWithPerson>) {
      return (data as List)
          .map((e) => deserialize<_i44.CreditWithPerson>(e))
          .toList() as dynamic;
    }
    if (t == List<_i44.SubtitleTrack>) {
      return (data as List)
          .map((e) => deserialize<_i44.SubtitleTrack>(e))
          .toList() as dynamic;
    }
    if (t == List<_i44.ImportItemResult>) {
      return (data as List)
          .map((e) => deserialize<_i44.ImportItemResult>(e))
          .toList() as dynamic;
    }
    if (t == _i1.getType<List<String>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<String>(e)).toList()
          : null) as dynamic;
    }
    if (t == _i1.getType<List<String>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<String>(e)).toList()
          : null) as dynamic;
    }
    if (t == _i1.getType<List<String>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<String>(e)).toList()
          : null) as dynamic;
    }
    if (t == _i1.getType<List<String>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<String>(e)).toList()
          : null) as dynamic;
    }
    if (t == _i1.getType<List<String>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<String>(e)).toList()
          : null) as dynamic;
    }
    if (t == _i1.getType<List<String>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<String>(e)).toList()
          : null) as dynamic;
    }
    if (t == List<_i44.PersonCreditSummary>) {
      return (data as List)
          .map((e) => deserialize<_i44.PersonCreditSummary>(e))
          .toList() as dynamic;
    }
    if (t == List<_i44.SubtitleCue>) {
      return (data as List)
          .map((e) => deserialize<_i44.SubtitleCue>(e))
          .toList() as dynamic;
    }
    if (t == _i1.getType<List<String>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<String>(e)).toList()
          : null) as dynamic;
    }
    if (t == _i1.getType<List<String>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<String>(e)).toList()
          : null) as dynamic;
    }
    if (t == List<_i44.NamedSeason>) {
      return (data as List)
          .map((e) => deserialize<_i44.NamedSeason>(e))
          .toList() as dynamic;
    }
    if (t == List<_i45.LibraryRoot>) {
      return (data as List)
          .map((e) => deserialize<_i45.LibraryRoot>(e))
          .toList() as dynamic;
    }
    if (t == List<_i46.FileEntry>) {
      return (data as List).map((e) => deserialize<_i46.FileEntry>(e)).toList()
          as dynamic;
    }
    if (t == List<_i47.NfoUpload>) {
      return (data as List).map((e) => deserialize<_i47.NfoUpload>(e)).toList()
          as dynamic;
    }
    if (t == List<_i48.TvShow>) {
      return (data as List).map((e) => deserialize<_i48.TvShow>(e)).toList()
          as dynamic;
    }
    if (t == List<_i49.Episode>) {
      return (data as List).map((e) => deserialize<_i49.Episode>(e)).toList()
          as dynamic;
    }
    if (t == List<_i50.Movie>) {
      return (data as List).map((e) => deserialize<_i50.Movie>(e)).toList()
          as dynamic;
    }
    if (t == List<_i51.MusicVideo>) {
      return (data as List).map((e) => deserialize<_i51.MusicVideo>(e)).toList()
          as dynamic;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as dynamic;
    }
    if (t == List<_i52.Album>) {
      return (data as List).map((e) => deserialize<_i52.Album>(e)).toList()
          as dynamic;
    }
    if (t == List<_i53.AlbumArtistCreditDraft>) {
      return (data as List)
          .map((e) => deserialize<_i53.AlbumArtistCreditDraft>(e))
          .toList() as dynamic;
    }
    if (t == List<_i54.Artist>) {
      return (data as List).map((e) => deserialize<_i54.Artist>(e)).toList()
          as dynamic;
    }
    if (t == List<_i55.Rating>) {
      return (data as List).map((e) => deserialize<_i55.Rating>(e)).toList()
          as dynamic;
    }
    if (t == List<_i56.ExternalId>) {
      return (data as List).map((e) => deserialize<_i56.ExternalId>(e)).toList()
          as dynamic;
    }
    if (t == List<_i57.NamedSeason>) {
      return (data as List)
          .map((e) => deserialize<_i57.NamedSeason>(e))
          .toList() as dynamic;
    }
    if (t == List<_i58.CreditDraft>) {
      return (data as List)
          .map((e) => deserialize<_i58.CreditDraft>(e))
          .toList() as dynamic;
    }
    if (t == List<_i59.Artwork>) {
      return (data as List).map((e) => deserialize<_i59.Artwork>(e)).toList()
          as dynamic;
    }
    if (t == List<_i60.Person>) {
      return (data as List).map((e) => deserialize<_i60.Person>(e)).toList()
          as dynamic;
    }
    if (t == List<_i61.SrtUpload>) {
      return (data as List).map((e) => deserialize<_i61.SrtUpload>(e)).toList()
          as dynamic;
    }
    if (t == List<_i62.SubtitleCue>) {
      return (data as List)
          .map((e) => deserialize<_i62.SubtitleCue>(e))
          .toList() as dynamic;
    }
    try {
      return _i2.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;
    if (data is _i3.Album) {
      return 'Album';
    }
    if (data is _i4.AlbumArtistCredit) {
      return 'AlbumArtistCredit';
    }
    if (data is _i5.AlbumArtistCreditDraft) {
      return 'AlbumArtistCreditDraft';
    }
    if (data is _i6.AlbumDetail) {
      return 'AlbumDetail';
    }
    if (data is _i7.AppException) {
      return 'AppException';
    }
    if (data is _i8.Artist) {
      return 'Artist';
    }
    if (data is _i9.ArtistDetail) {
      return 'ArtistDetail';
    }
    if (data is _i10.Artwork) {
      return 'Artwork';
    }
    if (data is _i11.ClearDatabaseResult) {
      return 'ClearDatabaseResult';
    }
    if (data is _i12.Credit) {
      return 'Credit';
    }
    if (data is _i13.CreditDraft) {
      return 'CreditDraft';
    }
    if (data is _i14.CreditRole) {
      return 'CreditRole';
    }
    if (data is _i15.CreditWithPerson) {
      return 'CreditWithPerson';
    }
    if (data is _i16.Episode) {
      return 'Episode';
    }
    if (data is _i17.EpisodeDetail) {
      return 'EpisodeDetail';
    }
    if (data is _i18.Example) {
      return 'Example';
    }
    if (data is _i19.ExternalId) {
      return 'ExternalId';
    }
    if (data is _i20.FileEntry) {
      return 'FileEntry';
    }
    if (data is _i21.ImportBatchResult) {
      return 'ImportBatchResult';
    }
    if (data is _i22.ImportItemResult) {
      return 'ImportItemResult';
    }
    if (data is _i23.ImportResult) {
      return 'ImportResult';
    }
    if (data is _i24.LibraryRoot) {
      return 'LibraryRoot';
    }
    if (data is _i25.MediaKind) {
      return 'MediaKind';
    }
    if (data is _i26.Movie) {
      return 'Movie';
    }
    if (data is _i27.MovieDetail) {
      return 'MovieDetail';
    }
    if (data is _i28.MusicVideo) {
      return 'MusicVideo';
    }
    if (data is _i29.MusicVideoDetail) {
      return 'MusicVideoDetail';
    }
    if (data is _i30.NamedSeason) {
      return 'NamedSeason';
    }
    if (data is _i31.NfoSnapshot) {
      return 'NfoSnapshot';
    }
    if (data is _i32.NfoUpload) {
      return 'NfoUpload';
    }
    if (data is _i33.Person) {
      return 'Person';
    }
    if (data is _i34.PersonCreditSummary) {
      return 'PersonCreditSummary';
    }
    if (data is _i35.PersonDetail) {
      return 'PersonDetail';
    }
    if (data is _i36.Rating) {
      return 'Rating';
    }
    if (data is _i37.SrtUpload) {
      return 'SrtUpload';
    }
    if (data is _i38.SubtitleCue) {
      return 'SubtitleCue';
    }
    if (data is _i39.SubtitleTrack) {
      return 'SubtitleTrack';
    }
    if (data is _i40.SubtitleTrackDetail) {
      return 'SubtitleTrackDetail';
    }
    if (data is _i41.TvShow) {
      return 'TvShow';
    }
    if (data is _i42.TvShowDetail) {
      return 'TvShowDetail';
    }
    if (data is _i43.TvdbImportResult) {
      return 'TvdbImportResult';
    }
    className = _i2.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    if (data['className'] == 'Album') {
      return deserialize<_i3.Album>(data['data']);
    }
    if (data['className'] == 'AlbumArtistCredit') {
      return deserialize<_i4.AlbumArtistCredit>(data['data']);
    }
    if (data['className'] == 'AlbumArtistCreditDraft') {
      return deserialize<_i5.AlbumArtistCreditDraft>(data['data']);
    }
    if (data['className'] == 'AlbumDetail') {
      return deserialize<_i6.AlbumDetail>(data['data']);
    }
    if (data['className'] == 'AppException') {
      return deserialize<_i7.AppException>(data['data']);
    }
    if (data['className'] == 'Artist') {
      return deserialize<_i8.Artist>(data['data']);
    }
    if (data['className'] == 'ArtistDetail') {
      return deserialize<_i9.ArtistDetail>(data['data']);
    }
    if (data['className'] == 'Artwork') {
      return deserialize<_i10.Artwork>(data['data']);
    }
    if (data['className'] == 'ClearDatabaseResult') {
      return deserialize<_i11.ClearDatabaseResult>(data['data']);
    }
    if (data['className'] == 'Credit') {
      return deserialize<_i12.Credit>(data['data']);
    }
    if (data['className'] == 'CreditDraft') {
      return deserialize<_i13.CreditDraft>(data['data']);
    }
    if (data['className'] == 'CreditRole') {
      return deserialize<_i14.CreditRole>(data['data']);
    }
    if (data['className'] == 'CreditWithPerson') {
      return deserialize<_i15.CreditWithPerson>(data['data']);
    }
    if (data['className'] == 'Episode') {
      return deserialize<_i16.Episode>(data['data']);
    }
    if (data['className'] == 'EpisodeDetail') {
      return deserialize<_i17.EpisodeDetail>(data['data']);
    }
    if (data['className'] == 'Example') {
      return deserialize<_i18.Example>(data['data']);
    }
    if (data['className'] == 'ExternalId') {
      return deserialize<_i19.ExternalId>(data['data']);
    }
    if (data['className'] == 'FileEntry') {
      return deserialize<_i20.FileEntry>(data['data']);
    }
    if (data['className'] == 'ImportBatchResult') {
      return deserialize<_i21.ImportBatchResult>(data['data']);
    }
    if (data['className'] == 'ImportItemResult') {
      return deserialize<_i22.ImportItemResult>(data['data']);
    }
    if (data['className'] == 'ImportResult') {
      return deserialize<_i23.ImportResult>(data['data']);
    }
    if (data['className'] == 'LibraryRoot') {
      return deserialize<_i24.LibraryRoot>(data['data']);
    }
    if (data['className'] == 'MediaKind') {
      return deserialize<_i25.MediaKind>(data['data']);
    }
    if (data['className'] == 'Movie') {
      return deserialize<_i26.Movie>(data['data']);
    }
    if (data['className'] == 'MovieDetail') {
      return deserialize<_i27.MovieDetail>(data['data']);
    }
    if (data['className'] == 'MusicVideo') {
      return deserialize<_i28.MusicVideo>(data['data']);
    }
    if (data['className'] == 'MusicVideoDetail') {
      return deserialize<_i29.MusicVideoDetail>(data['data']);
    }
    if (data['className'] == 'NamedSeason') {
      return deserialize<_i30.NamedSeason>(data['data']);
    }
    if (data['className'] == 'NfoSnapshot') {
      return deserialize<_i31.NfoSnapshot>(data['data']);
    }
    if (data['className'] == 'NfoUpload') {
      return deserialize<_i32.NfoUpload>(data['data']);
    }
    if (data['className'] == 'Person') {
      return deserialize<_i33.Person>(data['data']);
    }
    if (data['className'] == 'PersonCreditSummary') {
      return deserialize<_i34.PersonCreditSummary>(data['data']);
    }
    if (data['className'] == 'PersonDetail') {
      return deserialize<_i35.PersonDetail>(data['data']);
    }
    if (data['className'] == 'Rating') {
      return deserialize<_i36.Rating>(data['data']);
    }
    if (data['className'] == 'SrtUpload') {
      return deserialize<_i37.SrtUpload>(data['data']);
    }
    if (data['className'] == 'SubtitleCue') {
      return deserialize<_i38.SubtitleCue>(data['data']);
    }
    if (data['className'] == 'SubtitleTrack') {
      return deserialize<_i39.SubtitleTrack>(data['data']);
    }
    if (data['className'] == 'SubtitleTrackDetail') {
      return deserialize<_i40.SubtitleTrackDetail>(data['data']);
    }
    if (data['className'] == 'TvShow') {
      return deserialize<_i41.TvShow>(data['data']);
    }
    if (data['className'] == 'TvShowDetail') {
      return deserialize<_i42.TvShowDetail>(data['data']);
    }
    if (data['className'] == 'TvdbImportResult') {
      return deserialize<_i43.TvdbImportResult>(data['data']);
    }
    if (data['className'].startsWith('serverpod.')) {
      data['className'] = data['className'].substring(10);
      return _i2.Protocol().deserializeByClassName(data);
    }
    return super.deserializeByClassName(data);
  }

  @override
  _i1.Table? getTableForType(Type t) {
    {
      var table = _i2.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _i3.Album:
        return _i3.Album.t;
      case _i4.AlbumArtistCredit:
        return _i4.AlbumArtistCredit.t;
      case _i8.Artist:
        return _i8.Artist.t;
      case _i10.Artwork:
        return _i10.Artwork.t;
      case _i12.Credit:
        return _i12.Credit.t;
      case _i16.Episode:
        return _i16.Episode.t;
      case _i19.ExternalId:
        return _i19.ExternalId.t;
      case _i24.LibraryRoot:
        return _i24.LibraryRoot.t;
      case _i26.Movie:
        return _i26.Movie.t;
      case _i28.MusicVideo:
        return _i28.MusicVideo.t;
      case _i30.NamedSeason:
        return _i30.NamedSeason.t;
      case _i31.NfoSnapshot:
        return _i31.NfoSnapshot.t;
      case _i33.Person:
        return _i33.Person.t;
      case _i36.Rating:
        return _i36.Rating.t;
      case _i38.SubtitleCue:
        return _i38.SubtitleCue.t;
      case _i39.SubtitleTrack:
        return _i39.SubtitleTrack.t;
      case _i41.TvShow:
        return _i41.TvShow.t;
    }
    return null;
  }

  @override
  List<_i2.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  String getModuleName() => 'kodi_file_manager';
}
