BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "episode" ADD COLUMN "sortTitle" text;
ALTER TABLE "episode" ADD COLUMN "certification" text;
ALTER TABLE "episode" ADD COLUMN "tags" json;
--
-- ACTION ALTER TABLE
--
ALTER TABLE "movie" ADD COLUMN "sortTitle" text;
ALTER TABLE "movie" ADD COLUMN "certification" text;
ALTER TABLE "movie" ADD COLUMN "tags" json;
ALTER TABLE "movie" ADD COLUMN "setName" text;
ALTER TABLE "movie" ADD COLUMN "setOverview" text;
ALTER TABLE "movie" ADD COLUMN "setTmdbId" text;
--
-- ACTION ALTER TABLE
--
ALTER TABLE "tv_show" ADD COLUMN "sortTitle" text;
ALTER TABLE "tv_show" ADD COLUMN "certification" text;
ALTER TABLE "tv_show" ADD COLUMN "tags" json;

--
-- MIGRATION VERSION FOR kodi_file_manager
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('kodi_file_manager', '20260719041910836', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260719041910836', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20240516151843329', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20240516151843329', "timestamp" = now();


COMMIT;
