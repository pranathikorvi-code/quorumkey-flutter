BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "app_user" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "email" text NOT NULL,
    "displayName" text NOT NULL,
    "role" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "app_user_auth_user_id_unique" ON "app_user" USING btree ("authUserId");
CREATE UNIQUE INDEX "app_user_email_unique" ON "app_user" USING btree ("email");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "approval_request" (
    "id" bigserial PRIMARY KEY,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "targetEnvironment" text NOT NULL,
    "requestedByAuthUserId" uuid NOT NULL,
    "requestedByName" text NOT NULL,
    "roomCode" text NOT NULL,
    "status" text NOT NULL DEFAULT 'pending'::text,
    "requestHash" text NOT NULL,
    "expiresAt" timestamp without time zone NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "approval_request_room_code_unique" ON "approval_request" USING btree ("roomCode");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "audit_entry" (
    "id" bigserial PRIMARY KEY,
    "requestId" bigint,
    "authUserId" uuid,
    "action" text NOT NULL,
    "details" text,
    "prevHash" text NOT NULL,
    "hash" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "request_approver" (
    "id" bigserial PRIMARY KEY,
    "requestId" bigint NOT NULL,
    "authUserId" uuid NOT NULL,
    "displayName" text NOT NULL,
    "signature" text,
    "signedAt" timestamp without time zone
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "signing_key" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "publicKey" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "signing_key_auth_user" ON "signing_key" USING btree ("authUserId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "request_approver"
    ADD CONSTRAINT "request_approver_fk_0"
    FOREIGN KEY("requestId")
    REFERENCES "approval_request"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR quantamminds_369
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('quantamminds_369', '20261219111525382-quorum', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219111525382-quorum', "timestamp" = now();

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
