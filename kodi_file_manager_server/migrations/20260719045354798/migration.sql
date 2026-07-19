BEGIN;

--
-- ACTION CREATE TABLE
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
