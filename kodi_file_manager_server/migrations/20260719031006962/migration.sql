BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "artwork" ADD COLUMN "localImagePath" text;
ALTER TABLE "artwork" ADD COLUMN "imageContentType" text;

--
-- MIGRATION VERSION FOR kodi_file_manager
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('kodi_file_manager', '20260719031006962', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260719031006962', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20240516151843329', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20240516151843329', "timestamp" = now();


COMMIT;
