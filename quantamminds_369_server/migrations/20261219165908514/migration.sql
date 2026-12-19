BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "approval_request" ADD COLUMN "changesSummary" text NOT NULL DEFAULT ''::text;
ALTER TABLE "approval_request" ADD COLUMN "productName" text NOT NULL DEFAULT ''::text;
ALTER TABLE "approval_request" ADD COLUMN "bankGroup" text NOT NULL DEFAULT 'coreBanking'::text;
--
-- ACTION CREATE TABLE
--
CREATE TABLE "evidence_file" (
    "id" bigserial PRIMARY KEY,
    "requestId" bigint NOT NULL,
    "fileName" text NOT NULL,
    "mimeType" text NOT NULL,
    "sizeBytes" bigint NOT NULL,
    "storagePath" text NOT NULL,
    "sha256Hash" text NOT NULL,
    "uploadedBy" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "evidence_file_request_id_idx" ON "evidence_file" USING btree ("requestId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "rotating_room_code" (
    "id" bigserial PRIMARY KEY,
    "requestId" bigint NOT NULL,
    "codeSecret" text NOT NULL,
    "currentWindowExpiresAt" timestamp without time zone NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "rotating_room_code_request_id_unique" ON "rotating_room_code" USING btree ("requestId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "evidence_file"
    ADD CONSTRAINT "evidence_file_fk_0"
    FOREIGN KEY("requestId")
    REFERENCES "approval_request"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "rotating_room_code"
    ADD CONSTRAINT "rotating_room_code_fk_0"
    FOREIGN KEY("requestId")
    REFERENCES "approval_request"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR quantamminds_369
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('quantamminds_369', '20261219165908514', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219165908514', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
