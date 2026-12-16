BEGIN;

--
-- ACTION DROP TABLE
--
DROP TABLE "personnel_soignant" CASCADE;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "personnel_soignant" (
    "id" bigserial PRIMARY KEY,
    "matricule" text NOT NULL,
    "specialite" text NOT NULL,
    "role" text NOT NULL,
    "userId" bigint NOT NULL,
    "hopitalId" bigint,
    "pharmacieId" bigint
);

-- Indexes
CREATE UNIQUE INDEX "personnel_soignant_user_unique_idx" ON "personnel_soignant" USING btree ("userId");

--
-- ACTION ALTER TABLE
--
ALTER TABLE "rendez_vous" ADD COLUMN "personnelSoignantId" bigint;
--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "personnel_soignant"
    ADD CONSTRAINT "personnel_soignant_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "app_user"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "personnel_soignant"
    ADD CONSTRAINT "personnel_soignant_fk_1"
    FOREIGN KEY("hopitalId")
    REFERENCES "hopital"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "personnel_soignant"
    ADD CONSTRAINT "personnel_soignant_fk_2"
    FOREIGN KEY("pharmacieId")
    REFERENCES "pharmacie"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "rendez_vous"
    ADD CONSTRAINT "rendez_vous_fk_2"
    FOREIGN KEY("personnelSoignantId")
    REFERENCES "personnel_soignant"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- MIGRATION VERSION FOR sante_proximite
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('sante_proximite', '20261205190616067', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261205190616067', "timestamp" = now();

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


-- ajout d'un sql special -- 

CREATE UNIQUE INDEX unique_rendez_vous_medecin_date_actif
    ON "rendez_vous" ("personnelSoignantId", "dateHeure") 
    WHERE "personnelSoignantId" IS NOT NULL 
        AND  "status" <> 'annule';

COMMIT;
