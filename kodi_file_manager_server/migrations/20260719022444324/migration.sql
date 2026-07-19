BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "movie" (
    "id" bigserial PRIMARY KEY,
    "title" text NOT NULL,
    "originalTitle" text,
    "plot" text,
    "outline" text,
    "tagline" text,
    "mpaa" text,
    "studio" text,
    "genres" json,
    "countries" json,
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
-- ACTION ALTER TABLE
--
ALTER TABLE "subtitle_track" ADD COLUMN "movieId" bigint;
CREATE INDEX "subtitle_track_movie_idx" ON "subtitle_track" USING btree ("movieId");
ALTER TABLE ONLY "subtitle_track"
    ADD CONSTRAINT "subtitle_track_fk_1"
    FOREIGN KEY("movieId")
    REFERENCES "movie"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- MIGRATION VERSION FOR kodi_file_manager
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('kodi_file_manager', '20260719022444324', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260719022444324', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20240516151843329', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20240516151843329', "timestamp" = now();


COMMIT;
