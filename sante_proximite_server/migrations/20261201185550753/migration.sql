BEGIN;

--
-- ACTION DROP TABLE
--
DROP TABLE "usager" CASCADE;

--
-- ACTION DROP TABLE
--
DROP TABLE "profil_beneficiaire" CASCADE;

--
-- ACTION DROP TABLE
--
DROP TABLE "point_de_service" CASCADE;

--
-- ACTION DROP TABLE
--
DROP TABLE "plage_horaire" CASCADE;

--
-- ACTION DROP TABLE
--
DROP TABLE "personnel_soignant" CASCADE;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "app_user" (
    "id" bigserial PRIMARY KEY,
    "nom_utilisateur" text NOT NULL,
    "prenom_utilisateur" text NOT NULL,
    "telephone" text,
    "structureDeSanteId" bigint NOT NULL,
    "authUserId" uuid NOT NULL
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
CREATE TABLE "profil_patient" (
    "id" bigserial PRIMARY KEY,
    "nom_patient" text NOT NULL,
    "prenom_patient" text NOT NULL,
    "lienParente" text NOT NULL,
    "dateNaissance" timestamp without time zone NOT NULL,
    "telephone" text,
    "adresse" text NOT NULL,
    "groupe_sanguin" text,
    "userId" bigint NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "recherche_de_produit" (
    "id" bigserial PRIMARY KEY,
    "termeRecherche" text NOT NULL,
    "dateHeure" timestamp without time zone NOT NULL,
    "rayonKm" double precision NOT NULL,
    "profilPatientId" bigint NOT NULL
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
    "structureDeSanteId" bigint NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "stock" (
    "id" bigserial PRIMARY KEY,
    "nomProduit" text NOT NULL,
    "quantite" bigint NOT NULL,
    "prix" double precision NOT NULL,
    "disponibilite" boolean NOT NULL,
    "rechercheProduitId" bigint NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "structure_de_sante" (
    "id" bigserial PRIMARY KEY,
    "nomEtablissement" text NOT NULL,
    "adresse" text NOT NULL,
    "latitude" double precision NOT NULL,
    "longitude" double precision NOT NULL,
    "telephone" text,
    "email" text NOT NULL,
    "estActif" boolean NOT NULL DEFAULT true
);

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "app_user"
    ADD CONSTRAINT "app_user_fk_0"
    FOREIGN KEY("structureDeSanteId")
    REFERENCES "structure_de_sante"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "app_user"
    ADD CONSTRAINT "app_user_fk_1"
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
    REFERENCES "structure_de_sante"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "profil_patient"
    ADD CONSTRAINT "profil_patient_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "app_user"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "recherche_de_produit"
    ADD CONSTRAINT "recherche_de_produit_fk_0"
    FOREIGN KEY("profilPatientId")
    REFERENCES "profil_patient"("id")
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
    FOREIGN KEY("structureDeSanteId")
    REFERENCES "structure_de_sante"("id")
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


--
-- MIGRATION VERSION FOR sante_proximite
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('sante_proximite', '20261201185550753', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261201185550753', "timestamp" = now();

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
