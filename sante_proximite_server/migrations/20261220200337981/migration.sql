BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "fermeture" (
    "id" bigserial PRIMARY KEY,
    "titre" text NOT NULL,
    "description" text NOT NULL,
    "dateDebut" timestamp without time zone NOT NULL,
    "dateFin" timestamp without time zone NOT NULL,
    "typeEvenement" text NOT NULL,
    "motif" text NOT NULL,
    "hopitalId" bigint,
    "pharmacieId" bigint
);

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "fermeture"
    ADD CONSTRAINT "fermeture_fk_0"
    FOREIGN KEY("hopitalId")
    REFERENCES "hopital"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "fermeture"
    ADD CONSTRAINT "fermeture_fk_1"
    FOREIGN KEY("pharmacieId")
    REFERENCES "pharmacie"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR sante_proximite
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('sante_proximite', '20261220200337981', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261220200337981', "timestamp" = now();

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
