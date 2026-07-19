BEGIN;

--
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "album_artist_credit"
    ADD CONSTRAINT "album_artist_credit_fk_0"
    FOREIGN KEY("albumId")
    REFERENCES "album"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR kodi_file_manager
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('kodi_file_manager', '20260719044957193', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260719044957193', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20240516151843329', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20240516151843329', "timestamp" = now();


COMMIT;
