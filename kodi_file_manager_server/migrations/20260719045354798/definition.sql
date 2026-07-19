BEGIN;

--
-- Class Album as table album
--
CREATE TABLE "album" (
    "id" bigserial PRIMARY KEY,
    "title" text NOT NULL,
    "genres" json,
    "styles" json,
    "moods" json,
    "themes" json,
    "compilation" boolean NOT NULL DEFAULT false,
    "boxset" boolean NOT NULL DEFAULT false,
    "review" text,
    "albumType" text,
    "releaseDate" timestamp without time zone,
    "label" text,
    "rating" double precision,
    "ratingMax" double precision,
    "userrating" double precision,
    "userratingMax" double precision,
    "votes" bigint,
    "year" bigint,
    "musicBrainzAlbumId" text,
    "nfoPath" text,
    "directoryPath" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "album_title_idx" ON "album" USING btree ("title");
CREATE INDEX "album_nfo_path_idx" ON "album" USING btree ("nfoPath");

--
-- Class AlbumArtistCredit as table album_artist_credit
--
CREATE TABLE "album_artist_credit" (
    "id" bigserial PRIMARY KEY,
    "albumId" bigint NOT NULL,
    "artistName" text NOT NULL,
    "musicBrainzArtistId" text,
    "sortOrder" bigint NOT NULL DEFAULT 0
);

-- Indexes
CREATE INDEX "album_artist_credit_album_idx" ON "album_artist_credit" USING btree ("albumId");

--
-- Class Artist as table artist
--
CREATE TABLE "artist" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "sortName" text,
    "artistType" text,
    "gender" text,
    "disambiguation" text,
    "genres" json,
    "styles" json,
    "moods" json,
    "yearsActive" json,
    "born" text,
    "formed" text,
    "biography" text,
    "died" text,
    "disbanded" text,
    "musicBrainzArtistId" text,
    "nfoPath" text,
    "directoryPath" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "artist_name_idx" ON "artist" USING btree ("name");
CREATE INDEX "artist_nfo_path_idx" ON "artist" USING btree ("nfoPath");

--
-- Class Artwork as table artwork
--
CREATE TABLE "artwork" (
    "id" bigserial PRIMARY KEY,
    "mediaKind" bigint NOT NULL,
    "mediaId" bigint NOT NULL,
    "aspect" text NOT NULL,
    "type" text,
    "season" bigint,
    "url" text NOT NULL,
    "preview" text,
    "dim" text,
    "colors" text,
    "spoof" text,
    "cache" text,
    "localImagePath" text,
    "imageContentType" text,
    "sortOrder" bigint NOT NULL DEFAULT 0
);

-- Indexes
CREATE INDEX "artwork_media_idx" ON "artwork" USING btree ("mediaKind", "mediaId");

--
-- Class Credit as table credit
--
CREATE TABLE "credit" (
    "id" bigserial PRIMARY KEY,
    "personId" bigint NOT NULL,
    "mediaKind" bigint NOT NULL,
    "mediaId" bigint NOT NULL,
    "role" bigint NOT NULL,
    "character" text,
    "sortOrder" bigint NOT NULL,
    "thumb" text
);

-- Indexes
CREATE INDEX "credit_media_idx" ON "credit" USING btree ("mediaKind", "mediaId");
CREATE INDEX "credit_person_idx" ON "credit" USING btree ("personId");

--
-- Class Episode as table episode
--
CREATE TABLE "episode" (
    "id" bigserial PRIMARY KEY,
    "tvShowId" bigint NOT NULL,
    "title" text NOT NULL,
    "sortTitle" text,
    "showTitle" text,
    "plot" text,
    "outline" text,
    "tagline" text,
    "mpaa" text,
    "certification" text,
    "studio" text,
    "genres" json,
    "tags" json,
    "season" bigint NOT NULL,
    "episodeNumber" bigint NOT NULL,
    "displaySeason" bigint,
    "displayEpisode" bigint,
    "runtime" bigint,
    "userrating" double precision,
    "top250" bigint,
    "playcount" bigint,
    "lastPlayed" timestamp without time zone,
    "dateAdded" timestamp without time zone,
    "premiered" timestamp without time zone,
    "year" bigint,
    "status" text,
    "code" text,
    "aired" timestamp without time zone,
    "trailer" text,
    "kodiId" text,
    "thumb" text,
    "videoPath" text,
    "nfoPath" text,
    "videoCodec" text,
    "videoAspect" double precision,
    "videoWidth" bigint,
    "videoHeight" bigint,
    "durationInSeconds" bigint,
    "stereoMode" text,
    "audioCodec" text,
    "audioLanguage" text,
    "audioChannels" bigint,
    "subtitleLanguage" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "episode_show_season_ep_idx" ON "episode" USING btree ("tvShowId", "season", "episodeNumber");
CREATE INDEX "episode_nfo_path_idx" ON "episode" USING btree ("nfoPath");

--
-- Class ExternalId as table external_id
--
CREATE TABLE "external_id" (
    "id" bigserial PRIMARY KEY,
    "mediaKind" bigint NOT NULL,
    "mediaId" bigint NOT NULL,
    "type" text NOT NULL,
    "value" text NOT NULL,
    "isDefault" boolean NOT NULL DEFAULT false
);

-- Indexes
CREATE INDEX "external_id_media_idx" ON "external_id" USING btree ("mediaKind", "mediaId");
CREATE INDEX "external_id_type_value_idx" ON "external_id" USING btree ("type", "value");

--
-- Class LibraryRoot as table library_root
--
CREATE TABLE "library_root" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "path" text NOT NULL,
    "label" text,
    "enabled" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "library_root_path_idx" ON "library_root" USING btree ("path");

--
-- Class Movie as table movie
--
CREATE TABLE "movie" (
    "id" bigserial PRIMARY KEY,
    "title" text NOT NULL,
    "sortTitle" text,
    "originalTitle" text,
    "plot" text,
    "outline" text,
    "tagline" text,
    "mpaa" text,
    "certification" text,
    "studio" text,
    "genres" json,
    "countries" json,
    "tags" json,
    "setName" text,
    "setOverview" text,
    "setTmdbId" text,
    "premiered" timestamp without time zone,
    "year" bigint,
    "status" text,
    "runtime" bigint,
    "userrating" double precision,
    "top250" bigint,
    "playcount" bigint,
    "lastPlayed" timestamp without time zone,
    "dateAdded" timestamp without time zone,
    "trailer" text,
    "code" text,
    "aired" timestamp without time zone,
    "kodiId" text,
    "nfoPath" text,
    "directoryPath" text,
    "videoPath" text,
    "videoCodec" text,
    "videoAspect" double precision,
    "videoWidth" bigint,
    "videoHeight" bigint,
    "durationInSeconds" bigint,
    "stereoMode" text,
    "audioCodec" text,
    "audioLanguage" text,
    "audioChannels" bigint,
    "subtitleLanguage" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "movie_title_idx" ON "movie" USING btree ("title");
CREATE INDEX "movie_nfo_path_idx" ON "movie" USING btree ("nfoPath");

--
-- Class MusicVideo as table music_video
--
CREATE TABLE "music_video" (
    "id" bigserial PRIMARY KEY,
    "title" text NOT NULL,
    "sortTitle" text,
    "artists" json,
    "album" text,
    "track" bigint,
    "plot" text,
    "outline" text,
    "tagline" text,
    "mpaa" text,
    "certification" text,
    "genres" json,
    "tags" json,
    "year" bigint,
    "status" text,
    "runtime" bigint,
    "userrating" double precision,
    "top250" bigint,
    "playcount" bigint,
    "lastPlayed" timestamp without time zone,
    "dateAdded" timestamp without time zone,
    "premiered" timestamp without time zone,
    "aired" timestamp without time zone,
    "trailer" text,
    "code" text,
    "kodiId" text,
    "nfoPath" text,
    "directoryPath" text,
    "videoPath" text,
    "videoCodec" text,
    "videoAspect" double precision,
    "videoWidth" bigint,
    "videoHeight" bigint,
    "durationInSeconds" bigint,
    "stereoMode" text,
    "audioCodec" text,
    "audioLanguage" text,
    "audioChannels" bigint,
    "subtitleLanguage" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "music_video_title_idx" ON "music_video" USING btree ("title");
CREATE INDEX "music_video_nfo_path_idx" ON "music_video" USING btree ("nfoPath");

--
-- Class NamedSeason as table named_season
--
CREATE TABLE "named_season" (
    "id" bigserial PRIMARY KEY,
    "tvShowId" bigint NOT NULL,
    "number" bigint NOT NULL,
    "name" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "named_season_show_number_idx" ON "named_season" USING btree ("tvShowId", "number");

--
-- Class NfoSnapshot as table nfo_snapshot
--
CREATE TABLE "nfo_snapshot" (
    "id" bigserial PRIMARY KEY,
    "mediaKind" bigint NOT NULL,
    "mediaId" bigint NOT NULL,
    "filePath" text NOT NULL,
    "originalXml" text NOT NULL,
    "lastExportedXml" text,
    "importedAt" timestamp without time zone NOT NULL,
    "exportedAt" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "nfo_snapshot_media_idx" ON "nfo_snapshot" USING btree ("mediaKind", "mediaId");

--
-- Class Person as table person
--
CREATE TABLE "person" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "thumb" text,
    "localImagePath" text,
    "imageContentType" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "person_name_idx" ON "person" USING btree ("name");

--
-- Class Rating as table rating
--
CREATE TABLE "rating" (
    "id" bigserial PRIMARY KEY,
    "mediaKind" bigint NOT NULL,
    "mediaId" bigint NOT NULL,
    "name" text NOT NULL,
    "value" double precision NOT NULL,
    "votes" bigint,
    "max" double precision,
    "isDefault" boolean NOT NULL DEFAULT false
);

-- Indexes
CREATE INDEX "rating_media_idx" ON "rating" USING btree ("mediaKind", "mediaId");

--
-- Class SubtitleCue as table subtitle_cue
--
CREATE TABLE "subtitle_cue" (
    "id" bigserial PRIMARY KEY,
    "trackId" bigint NOT NULL,
    "index" bigint NOT NULL,
    "startMs" bigint NOT NULL,
    "endMs" bigint NOT NULL,
    "text" text NOT NULL
);

-- Indexes
CREATE INDEX "subtitle_cue_track_idx" ON "subtitle_cue" USING btree ("trackId", "index");

--
-- Class SubtitleTrack as table subtitle_track
--
CREATE TABLE "subtitle_track" (
    "id" bigserial PRIMARY KEY,
    "episodeId" bigint,
    "movieId" bigint,
    "language" text,
    "filePath" text NOT NULL,
    "encoding" text,
    "importedAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "subtitle_track_episode_idx" ON "subtitle_track" USING btree ("episodeId");
CREATE INDEX "subtitle_track_movie_idx" ON "subtitle_track" USING btree ("movieId");
CREATE INDEX "subtitle_track_path_idx" ON "subtitle_track" USING btree ("filePath");

--
-- Class TvShow as table tv_show
--
CREATE TABLE "tv_show" (
    "id" bigserial PRIMARY KEY,
    "title" text NOT NULL,
    "sortTitle" text,
    "originalTitle" text,
    "showTitle" text,
    "plot" text,
    "outline" text,
    "tagline" text,
    "mpaa" text,
    "certification" text,
    "studio" text,
    "genres" json,
    "tags" json,
    "premiered" timestamp without time zone,
    "year" bigint,
    "status" text,
    "runtime" bigint,
    "userrating" double precision,
    "top250" bigint,
    "seasonCount" bigint,
    "episodeCount" bigint,
    "displaySeason" bigint,
    "displayEpisode" bigint,
    "playcount" bigint,
    "lastPlayed" timestamp without time zone,
    "dateAdded" timestamp without time zone,
    "trailer" text,
    "code" text,
    "aired" timestamp without time zone,
    "kodiId" text,
    "episodeGuideUrl" text,
    "episodeGuideCache" text,
    "nfoPath" text,
    "directoryPath" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "tv_show_title_idx" ON "tv_show" USING btree ("title");
CREATE INDEX "tv_show_nfo_path_idx" ON "tv_show" USING btree ("nfoPath");

--
-- Class CloudStorageEntry as table serverpod_cloud_storage
--
CREATE TABLE "serverpod_cloud_storage" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "addedTime" timestamp without time zone NOT NULL,
    "expiration" timestamp without time zone,
    "byteData" bytea NOT NULL,
    "verified" boolean NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_path_idx" ON "serverpod_cloud_storage" USING btree ("storageId", "path");
CREATE INDEX "serverpod_cloud_storage_expiration" ON "serverpod_cloud_storage" USING btree ("expiration");

--
-- Class CloudStorageDirectUploadEntry as table serverpod_cloud_storage_direct_upload
--
CREATE TABLE "serverpod_cloud_storage_direct_upload" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "expiration" timestamp without time zone NOT NULL,
    "authKey" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_direct_upload_storage_path" ON "serverpod_cloud_storage_direct_upload" USING btree ("storageId", "path");

--
-- Class FutureCallEntry as table serverpod_future_call
--
CREATE TABLE "serverpod_future_call" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "serializedObject" text,
    "serverId" text NOT NULL,
    "identifier" text
);

-- Indexes
CREATE INDEX "serverpod_future_call_time_idx" ON "serverpod_future_call" USING btree ("time");
CREATE INDEX "serverpod_future_call_serverId_idx" ON "serverpod_future_call" USING btree ("serverId");
CREATE INDEX "serverpod_future_call_identifier_idx" ON "serverpod_future_call" USING btree ("identifier");

--
-- Class ServerHealthConnectionInfo as table serverpod_health_connection_info
--
CREATE TABLE "serverpod_health_connection_info" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "active" bigint NOT NULL,
    "closing" bigint NOT NULL,
    "idle" bigint NOT NULL,
    "granularity" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_health_connection_info_timestamp_idx" ON "serverpod_health_connection_info" USING btree ("timestamp", "serverId", "granularity");

--
-- Class ServerHealthMetric as table serverpod_health_metric
--
CREATE TABLE "serverpod_health_metric" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "serverId" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "isHealthy" boolean NOT NULL,
    "value" double precision NOT NULL,
    "granularity" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_health_metric_timestamp_idx" ON "serverpod_health_metric" USING btree ("timestamp", "serverId", "name", "granularity");

--
-- Class LogEntry as table serverpod_log
--
CREATE TABLE "serverpod_log" (
    "id" bigserial PRIMARY KEY,
    "sessionLogId" bigint NOT NULL,
    "messageId" bigint,
    "reference" text,
    "serverId" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "logLevel" bigint NOT NULL,
    "message" text NOT NULL,
    "error" text,
    "stackTrace" text,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_log_sessionLogId_idx" ON "serverpod_log" USING btree ("sessionLogId");

--
-- Class MessageLogEntry as table serverpod_message_log
--
CREATE TABLE "serverpod_message_log" (
    "id" bigserial PRIMARY KEY,
    "sessionLogId" bigint NOT NULL,
    "serverId" text NOT NULL,
    "messageId" bigint NOT NULL,
    "endpoint" text NOT NULL,
    "messageName" text NOT NULL,
    "duration" double precision NOT NULL,
    "error" text,
    "stackTrace" text,
    "slow" boolean NOT NULL,
    "order" bigint NOT NULL
);

--
-- Class MethodInfo as table serverpod_method
--
CREATE TABLE "serverpod_method" (
    "id" bigserial PRIMARY KEY,
    "endpoint" text NOT NULL,
    "method" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_method_endpoint_method_idx" ON "serverpod_method" USING btree ("endpoint", "method");

--
-- Class DatabaseMigrationVersion as table serverpod_migrations
--
CREATE TABLE "serverpod_migrations" (
    "id" bigserial PRIMARY KEY,
    "module" text NOT NULL,
    "version" text NOT NULL,
    "timestamp" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_migrations_ids" ON "serverpod_migrations" USING btree ("module");

--
-- Class QueryLogEntry as table serverpod_query_log
--
CREATE TABLE "serverpod_query_log" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "sessionLogId" bigint NOT NULL,
    "messageId" bigint,
    "query" text NOT NULL,
    "duration" double precision NOT NULL,
    "numRows" bigint,
    "error" text,
    "stackTrace" text,
    "slow" boolean NOT NULL,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_query_log_sessionLogId_idx" ON "serverpod_query_log" USING btree ("sessionLogId");

--
-- Class ReadWriteTestEntry as table serverpod_readwrite_test
--
CREATE TABLE "serverpod_readwrite_test" (
    "id" bigserial PRIMARY KEY,
    "number" bigint NOT NULL
);

--
-- Class RuntimeSettings as table serverpod_runtime_settings
--
CREATE TABLE "serverpod_runtime_settings" (
    "id" bigserial PRIMARY KEY,
    "logSettings" json NOT NULL,
    "logSettingsOverrides" json NOT NULL,
    "logServiceCalls" boolean NOT NULL,
    "logMalformedCalls" boolean NOT NULL
);

--
-- Class SessionLogEntry as table serverpod_session_log
--
CREATE TABLE "serverpod_session_log" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "module" text,
    "endpoint" text,
    "method" text,
    "duration" double precision,
    "numQueries" bigint,
    "slow" boolean,
    "error" text,
    "stackTrace" text,
    "authenticatedUserId" bigint,
    "isOpen" boolean,
    "touched" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_session_log_serverid_idx" ON "serverpod_session_log" USING btree ("serverId");
CREATE INDEX "serverpod_session_log_touched_idx" ON "serverpod_session_log" USING btree ("touched");
CREATE INDEX "serverpod_session_log_isopen_idx" ON "serverpod_session_log" USING btree ("isOpen");

--
-- Foreign relations for "album_artist_credit" table
--
ALTER TABLE ONLY "album_artist_credit"
    ADD CONSTRAINT "album_artist_credit_fk_0"
    FOREIGN KEY("albumId")
    REFERENCES "album"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "credit" table
--
ALTER TABLE ONLY "credit"
    ADD CONSTRAINT "credit_fk_0"
    FOREIGN KEY("personId")
    REFERENCES "person"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "episode" table
--
ALTER TABLE ONLY "episode"
    ADD CONSTRAINT "episode_fk_0"
    FOREIGN KEY("tvShowId")
    REFERENCES "tv_show"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "named_season" table
--
ALTER TABLE ONLY "named_season"
    ADD CONSTRAINT "named_season_fk_0"
    FOREIGN KEY("tvShowId")
    REFERENCES "tv_show"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "subtitle_cue" table
--
ALTER TABLE ONLY "subtitle_cue"
    ADD CONSTRAINT "subtitle_cue_fk_0"
    FOREIGN KEY("trackId")
    REFERENCES "subtitle_track"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "subtitle_track" table
--
ALTER TABLE ONLY "subtitle_track"
    ADD CONSTRAINT "subtitle_track_fk_0"
    FOREIGN KEY("episodeId")
    REFERENCES "episode"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "subtitle_track"
    ADD CONSTRAINT "subtitle_track_fk_1"
    FOREIGN KEY("movieId")
    REFERENCES "movie"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_log" table
--
ALTER TABLE ONLY "serverpod_log"
    ADD CONSTRAINT "serverpod_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_message_log" table
--
ALTER TABLE ONLY "serverpod_message_log"
    ADD CONSTRAINT "serverpod_message_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_query_log" table
--
ALTER TABLE ONLY "serverpod_query_log"
    ADD CONSTRAINT "serverpod_query_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR kodi_file_manager
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('kodi_file_manager', '20260719045354798', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260719045354798', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20240516151843329', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20240516151843329', "timestamp" = now();


COMMIT;
