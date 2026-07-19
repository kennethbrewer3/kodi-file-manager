BEGIN;

--
-- ACTION CREATE TABLE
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
    "sortOrder" bigint NOT NULL DEFAULT 0
);

-- Indexes
CREATE INDEX "artwork_media_idx" ON "artwork" USING btree ("mediaKind", "mediaId");

--
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
--
CREATE TABLE "episode" (
    "id" bigserial PRIMARY KEY,
    "tvShowId" bigint NOT NULL,
    "title" text NOT NULL,
    "showTitle" text,
    "plot" text,
    "outline" text,
    "tagline" text,
    "mpaa" text,
    "studio" text,
    "genres" json,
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
--
CREATE TABLE "person" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "thumb" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "person_name_idx" ON "person" USING btree ("name");

--
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
--
CREATE TABLE "subtitle_track" (
    "id" bigserial PRIMARY KEY,
    "episodeId" bigint,
    "language" text,
    "filePath" text NOT NULL,
    "encoding" text,
    "importedAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "subtitle_track_episode_idx" ON "subtitle_track" USING btree ("episodeId");
CREATE INDEX "subtitle_track_path_idx" ON "subtitle_track" USING btree ("filePath");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "tv_show" (
    "id" bigserial PRIMARY KEY,
    "title" text NOT NULL,
    "originalTitle" text,
    "showTitle" text,
    "plot" text,
    "outline" text,
    "tagline" text,
    "mpaa" text,
    "studio" text,
    "genres" json,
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
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "credit"
    ADD CONSTRAINT "credit_fk_0"
    FOREIGN KEY("personId")
    REFERENCES "person"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "episode"
    ADD CONSTRAINT "episode_fk_0"
    FOREIGN KEY("tvShowId")
    REFERENCES "tv_show"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "named_season"
    ADD CONSTRAINT "named_season_fk_0"
    FOREIGN KEY("tvShowId")
    REFERENCES "tv_show"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "subtitle_cue"
    ADD CONSTRAINT "subtitle_cue_fk_0"
    FOREIGN KEY("trackId")
    REFERENCES "subtitle_track"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "subtitle_track"
    ADD CONSTRAINT "subtitle_track_fk_0"
    FOREIGN KEY("episodeId")
    REFERENCES "episode"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR kodi_file_manager
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('kodi_file_manager', '20260719022240059', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260719022240059', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20240516151843329', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20240516151843329', "timestamp" = now();


COMMIT;
