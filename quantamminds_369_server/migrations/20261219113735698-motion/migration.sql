BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "approval_request" ADD COLUMN "motionNonce" text;
ALTER TABLE "approval_request" ADD COLUMN "motionDeadline" timestamp without time zone;
--
-- ACTION ALTER TABLE
--
ALTER TABLE "request_approver" ADD COLUMN "motionConfirmedAt" timestamp without time zone;

--
-- MIGRATION VERSION FOR quantamminds_369
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('quantamminds_369', '20261219113735698-motion', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219113735698-motion', "timestamp" = now();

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
