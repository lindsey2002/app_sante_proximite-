BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "hopital" ADD COLUMN "statut_validation" text NOT NULL DEFAULT 'EN_ATTENTE'::text;
--
-- ACTION ALTER TABLE
--
ALTER TABLE "pharmacie" ADD COLUMN "statut_validation" text NOT NULL DEFAULT 'EN_ATTENTE'::text;

--
-- MIGRATION VERSION FOR sante_proximite
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('sante_proximite', '20261220125725997', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261220125725997', "timestamp" = now();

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
