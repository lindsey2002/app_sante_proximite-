BEGIN;

--
-- ACTION DROP TABLE
--
DROP TABLE "ordonnance" CASCADE;

--
-- ACTION DROP TABLE
--
DROP TABLE "structure_de_sante" CASCADE;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "app_user" DROP CONSTRAINT IF EXISTS "app_user_fk_1";
ALTER TABLE "app_user" DROP CONSTRAINT IF EXISTS "app_user_fk_0";
ALTER TABLE "app_user" DROP COLUMN "structureDeSanteId";
--
-- ACTION CREATE TABLE
--
CREATE TABLE "hopital" (
    "id" bigserial PRIMARY KEY,
    "nomEtablissement" text NOT NULL,
    "adresse" text NOT NULL,
    "latitude" double precision NOT NULL,
    "longitude" double precision NOT NULL,
    "telephone" text,
    "email" text NOT NULL,
    "estActif" boolean NOT NULL DEFAULT true,
    "urgences_24h" boolean NOT NULL,
    "capacite_lits" bigint NOT NULL,
    "specialites" text NOT NULL,
    "description" text NOT NULL,
    "type_hopital" text NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "ordonnance" (
    "id" bigserial PRIMARY KEY,
    "dateEmission" timestamp without time zone NOT NULL,
    "dateExpiration" timestamp without time zone,
    "description" text,
    "statut" text NOT NULL,
    "photoOrdonnance" text NOT NULL,
    "profilPatientId" bigint NOT NULL,
    "pharmacieId" bigint NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "personnel_soignant" (
    "id" bigserial PRIMARY KEY,
    "matricule" text NOT NULL,
    "specialite" text NOT NULL,
    "userId" bigint NOT NULL,
    "hopitalId" bigint NOT NULL,
    "pharmacieId" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "personnel_soignant_user_unique_idx" ON "personnel_soignant" USING btree ("userId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "pharmacie" (
    "id" bigserial PRIMARY KEY,
    "nomEtablissement" text NOT NULL,
    "adresse" text NOT NULL,
    "latitude" double precision NOT NULL,
    "longitude" double precision NOT NULL,
    "telephone" text,
    "email" text NOT NULL,
    "estActif" boolean NOT NULL DEFAULT true,
    "pharmacie_de_garde" boolean NOT NULL,
    "statut_ouverture" boolean NOT NULL,
    "numero_licence" text NOT NULL
);

--
-- ACTION DROP TABLE
--
DROP TABLE "rendez_vous" CASCADE;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "rendez_vous" (
    "id" bigserial PRIMARY KEY,
    "titre" text NOT NULL,
    "description" text NOT NULL,
    "dateDebut" timestamp without time zone NOT NULL,
    "dateFin" timestamp without time zone NOT NULL,
    "typeEvenement" text NOT NULL,
    "dateHeure" timestamp without time zone NOT NULL,
    "status" text NOT NULL,
    "motif" text,
    "commentaire" text,
    "profilPatientId" bigint NOT NULL,
    "hopitalId" bigint NOT NULL
);

--
-- ACTION DROP TABLE
--
DROP TABLE "stock" CASCADE;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "stock" (
    "id" bigserial PRIMARY KEY,
    "nomProduit" text NOT NULL,
    "quantite" bigint NOT NULL,
    "prix" double precision NOT NULL,
    "disponibilite" boolean NOT NULL,
    "rechercheProduitId" bigint NOT NULL,
    "pharmacieId" bigint NOT NULL
);

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "app_user"
    ADD CONSTRAINT "app_user_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "ordonnance"
    ADD CONSTRAINT "ordonnance_fk_0"
    FOREIGN KEY("profilPatientId")
    REFERENCES "profil_patient"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "ordonnance"
    ADD CONSTRAINT "ordonnance_fk_1"
    FOREIGN KEY("pharmacieId")
    REFERENCES "pharmacie"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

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
    ADD CONSTRAINT "rendez_vous_fk_0"
    FOREIGN KEY("profilPatientId")
    REFERENCES "profil_patient"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "rendez_vous"
    ADD CONSTRAINT "rendez_vous_fk_1"
    FOREIGN KEY("hopitalId")
    REFERENCES "hopital"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "stock"
    ADD CONSTRAINT "stock_fk_0"
    FOREIGN KEY("rechercheProduitId")
    REFERENCES "recherche_de_produit"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "stock"
    ADD CONSTRAINT "stock_fk_1"
    FOREIGN KEY("pharmacieId")
    REFERENCES "pharmacie"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR sante_proximite
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('sante_proximite', '20261201202503910', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261201202503910', "timestamp" = now();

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
