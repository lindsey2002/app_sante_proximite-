BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "ordonnance" ALTER COLUMN "pharmacieId" DROP NOT NULL;
--
-- ACTION ALTER TABLE
--
ALTER TABLE "personnel_soignant" ALTER COLUMN "hopitalId" DROP NOT NULL;
ALTER TABLE "personnel_soignant" ALTER COLUMN "pharmacieId" DROP NOT NULL;
--
-- ACTION ALTER TABLE
--
ALTER TABLE "rendez_vous" ALTER COLUMN "hopitalId" DROP NOT NULL;
--
-- ACTION ALTER TABLE
--
ALTER TABLE "stock" ALTER COLUMN "pharmacieId" DROP NOT NULL;

--
-- MIGRATION VERSION FOR sante_proximite
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('sante_proximite', '20261201203058059', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261201203058059', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20260129180959368', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260129180959368', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20260213194423028', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260213194423028', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20260129181112269', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260129181112269', "timestamp" = now();


COMMIT;
