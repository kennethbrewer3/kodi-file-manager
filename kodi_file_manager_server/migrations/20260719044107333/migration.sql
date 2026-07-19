BEGIN;

--
-- ACTION CREATE TABLE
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
-- MIGRATION VERSION FOR kodi_file_manager
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('kodi_file_manager', '20260719044107333', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260719044107333', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20240516151843329', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20240516151843329', "timestamp" = now();


COMMIT;
