BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "audit_log" (
    "id" bigserial PRIMARY KEY,
    "actorUserId" text NOT NULL,
    "actorRole" text NOT NULL,
    "action" text NOT NULL,
    "targetType" text NOT NULL,
    "targetId" bigint NOT NULL,
    "beforeJson" text,
    "afterJson" text,
    "note" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "audit_log_target_idx" ON "audit_log" USING btree ("targetType", "targetId", "createdAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "condition_record" (
    "id" bigserial PRIMARY KEY,
    "placeId" bigint NOT NULL,
    "status" text NOT NULL DEFAULT 'unknown'::text,
    "summary" text NOT NULL,
    "sourceName" text NOT NULL,
    "sourceUrl" text NOT NULL,
    "assessedDate" text NOT NULL,
    "assessedBy" text NOT NULL,
    "isCurrent" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "condition_record_place_current_idx" ON "condition_record" USING btree ("placeId", "isCurrent");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "content_report" (
    "id" bigserial PRIMARY KEY,
    "reporterUserId" text NOT NULL,
    "targetType" text NOT NULL,
    "targetId" bigint NOT NULL,
    "reason" text NOT NULL,
    "details" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "content_report_target_idx" ON "content_report" USING btree ("targetType", "targetId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "damage_report" (
    "id" bigserial PRIMARY KEY,
    "placeId" bigint NOT NULL,
    "reporterUserId" text NOT NULL,
    "category" text NOT NULL,
    "description" text NOT NULL,
    "photoUrl" text,
    "latitude" double precision,
    "longitude" double precision,
    "status" text NOT NULL DEFAULT 'submitted'::text,
    "officialNote" text,
    "exifStrippedConfirmed" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "damage_report_place_status_idx" ON "damage_report" USING btree ("placeId", "status");
CREATE INDEX "damage_report_reporter_idx" ON "damage_report" USING btree ("reporterUserId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "emergency_cache" (
    "id" bigserial PRIMARY KEY,
    "queryKey" text NOT NULL,
    "resultsJson" text NOT NULL,
    "fetchedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "expiresAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "emergency_cache_key_idx" ON "emergency_cache" USING btree ("queryKey");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "guide_cache" (
    "id" bigserial PRIMARY KEY,
    "cacheKey" text NOT NULL,
    "responseJson" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "expiresAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "guide_cache_key_idx" ON "guide_cache" USING btree ("cacheKey");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "guide_feedback" (
    "id" bigserial PRIMARY KEY,
    "userId" text,
    "placeId" bigint NOT NULL,
    "question" text NOT NULL,
    "answerSnippet" text NOT NULL,
    "citedIdsCsv" text NOT NULL,
    "isHelpful" boolean NOT NULL,
    "modelVersion" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "guide_feedback_place_idx" ON "guide_feedback" USING btree ("placeId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "hidden_detail" (
    "id" bigserial PRIMARY KEY,
    "placeId" bigint NOT NULL,
    "assetId" bigint,
    "number" bigint NOT NULL,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "historicalContext" text NOT NULL,
    "normalizedX" double precision NOT NULL,
    "normalizedY" double precision NOT NULL,
    "imageUrl" text,
    "sourceName" text NOT NULL,
    "sourceUrl" text NOT NULL,
    "verificationLabel" text NOT NULL
);

-- Indexes
CREATE INDEX "hidden_detail_place_idx" ON "hidden_detail" USING btree ("placeId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "historical_asset" (
    "id" bigserial PRIMARY KEY,
    "placeId" bigint NOT NULL,
    "title" text NOT NULL,
    "yearSort" bigint NOT NULL,
    "yearLabel" text NOT NULL,
    "isApproximateDate" boolean NOT NULL DEFAULT false,
    "imageUrl" text NOT NULL,
    "thumbnailUrl" text NOT NULL,
    "assetBadge" text NOT NULL,
    "verificationLabel" text NOT NULL,
    "author" text NOT NULL,
    "collection" text NOT NULL,
    "sourceName" text NOT NULL,
    "sourceUrl" text NOT NULL,
    "license" text NOT NULL,
    "attributionText" text NOT NULL,
    "changeNote" text NOT NULL,
    "isPrimaryReference" boolean NOT NULL DEFAULT false,
    "sortOrder" bigint NOT NULL DEFAULT 0,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "historical_asset_place_year_idx" ON "historical_asset" USING btree ("placeId", "yearSort");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "journey" (
    "id" bigserial PRIMARY KEY,
    "slug" text NOT NULL,
    "title" text NOT NULL,
    "subtitle" text NOT NULL,
    "durationMinutes" bigint NOT NULL,
    "distanceKm" double precision NOT NULL,
    "difficulty" text NOT NULL,
    "theme" text NOT NULL,
    "coverImageUrl" text NOT NULL,
    "isDraft" boolean NOT NULL DEFAULT false,
    "ownerUserId" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "journey_slug_unique_idx" ON "journey" USING btree ("slug");
CREATE INDEX "journey_owner_idx" ON "journey" USING btree ("ownerUserId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "journey_stop" (
    "id" bigserial PRIMARY KEY,
    "journeyId" bigint NOT NULL,
    "placeId" bigint NOT NULL,
    "stopOrder" bigint NOT NULL,
    "introNote" text NOT NULL
);

-- Indexes
CREATE INDEX "journey_stop_order_idx" ON "journey_stop" USING btree ("journeyId", "stopOrder");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "memory" (
    "id" bigserial PRIMARY KEY,
    "placeId" bigint NOT NULL,
    "authorUserId" text,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "approximateYear" text,
    "photoUrl" text,
    "attributionPreference" text NOT NULL DEFAULT 'publicName'::text,
    "displayAuthor" text NOT NULL,
    "isSampleData" boolean NOT NULL DEFAULT false,
    "moderationStatus" text NOT NULL DEFAULT 'pending'::text,
    "verificationLabel" text NOT NULL DEFAULT 'communityMemory'::text,
    "reportCount" bigint NOT NULL DEFAULT 0,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "memory_place_status_idx" ON "memory" USING btree ("placeId", "moderationStatus");
CREATE INDEX "memory_author_idx" ON "memory" USING btree ("authorUserId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "place" (
    "id" bigserial PRIMARY KEY,
    "slug" text NOT NULL,
    "name" text NOT NULL,
    "subtitle" text NOT NULL,
    "summary" text NOT NULL,
    "era" text NOT NULL,
    "yearBuiltLabel" text NOT NULL,
    "category" text NOT NULL,
    "areaName" text NOT NULL,
    "latitude" double precision NOT NULL,
    "longitude" double precision NOT NULL,
    "discoveryRadiusMeters" bigint NOT NULL DEFAULT 150,
    "coverImageUrl" text NOT NULL,
    "coverThumbnailUrl" text NOT NULL,
    "isCompleteDemo" boolean NOT NULL DEFAULT false,
    "isHiddenOrLesserKnown" boolean NOT NULL DEFAULT false,
    "openingInfo" text,
    "accessibilityNotes" text,
    "hazards" text,
    "architecturalStyle" text,
    "sourceName" text NOT NULL,
    "sourceUrl" text NOT NULL,
    "verificationLabel" text NOT NULL,
    "isApproved" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "place_slug_unique_idx" ON "place" USING btree ("slug");
CREATE INDEX "place_lat_lng_idx" ON "place" USING btree ("latitude", "longitude");
CREATE INDEX "place_category_idx" ON "place" USING btree ("category");
CREATE INDEX "place_approved_idx" ON "place" USING btree ("isApproved");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "place_pin" (
    "id" bigserial PRIMARY KEY,
    "creatorUserId" text NOT NULL,
    "name" text NOT NULL,
    "category" text NOT NULL,
    "description" text NOT NULL,
    "approximateEra" text,
    "accessNotes" text,
    "photoUrl" text,
    "latitude" double precision NOT NULL,
    "longitude" double precision NOT NULL,
    "sourceType" text NOT NULL DEFAULT 'community'::text,
    "osmId" text,
    "moderationStatus" text NOT NULL DEFAULT 'pending'::text,
    "reportCount" bigint NOT NULL DEFAULT 0,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "place_pin_status_lat_lng_idx" ON "place_pin" USING btree ("moderationStatus", "latitude", "longitude");
CREATE INDEX "place_pin_creator_idx" ON "place_pin" USING btree ("creatorUserId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "prevention_measure" (
    "id" bigserial PRIMARY KEY,
    "placeId" bigint NOT NULL,
    "category" text NOT NULL,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "priority" text NOT NULL DEFAULT 'medium'::text,
    "status" text NOT NULL DEFAULT 'planned'::text,
    "responsibleDepartment" text NOT NULL,
    "sourceName" text NOT NULL,
    "sourceUrl" text NOT NULL,
    "reviewState" text NOT NULL DEFAULT 'pendingOfficialReview'::text,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "prevention_measure_place_idx" ON "prevention_measure" USING btree ("placeId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "route_cache" (
    "id" bigserial PRIMARY KEY,
    "cacheKey" text NOT NULL,
    "routeJson" text NOT NULL,
    "fetchedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "expiresAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "route_cache_key_idx" ON "route_cache" USING btree ("cacheKey");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "saved_discovery" (
    "id" bigserial PRIMARY KEY,
    "ownerUserId" text NOT NULL,
    "collectionId" bigint,
    "targetType" text NOT NULL,
    "targetId" bigint NOT NULL,
    "note" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "saved_discovery_unique_idx" ON "saved_discovery" USING btree ("ownerUserId", "targetType", "targetId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "story" (
    "id" bigserial PRIMARY KEY,
    "placeId" bigint NOT NULL,
    "title" text NOT NULL,
    "category" text NOT NULL,
    "summary" text NOT NULL,
    "bodyMarkdown" text NOT NULL,
    "heroImageUrl" text NOT NULL,
    "readTimeMinutes" bigint NOT NULL DEFAULT 3,
    "verificationLabel" text NOT NULL,
    "sourceName" text NOT NULL,
    "sourceUrl" text NOT NULL,
    "authorName" text NOT NULL,
    "isPublished" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "story_place_category_idx" ON "story" USING btree ("placeId", "category");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "timeline_event" (
    "id" bigserial PRIMARY KEY,
    "placeId" bigint NOT NULL,
    "yearSort" bigint NOT NULL,
    "yearLabel" text NOT NULL,
    "isApproximate" boolean NOT NULL DEFAULT false,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "imageUrl" text,
    "verificationLabel" text NOT NULL,
    "sourceName" text NOT NULL,
    "sourceUrl" text NOT NULL,
    "sortOrder" bigint NOT NULL DEFAULT 0
);

-- Indexes
CREATE INDEX "timeline_event_place_year_idx" ON "timeline_event" USING btree ("placeId", "yearSort");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "user_collection" (
    "id" bigserial PRIMARY KEY,
    "ownerUserId" text NOT NULL,
    "name" text NOT NULL,
    "description" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "user_collection_owner_idx" ON "user_collection" USING btree ("ownerUserId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "user_progress" (
    "id" bigserial PRIMARY KEY,
    "ownerUserId" text NOT NULL,
    "journeyId" bigint NOT NULL,
    "currentStopOrder" bigint NOT NULL DEFAULT 1,
    "completedStopIdsCsv" text NOT NULL DEFAULT ''::text,
    "isPaused" boolean NOT NULL DEFAULT false,
    "startedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "user_progress_unique_idx" ON "user_progress" USING btree ("ownerUserId", "journeyId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "user_role" (
    "id" bigserial PRIMARY KEY,
    "authUserId" text NOT NULL,
    "role" text NOT NULL DEFAULT 'citizen'::text,
    "department" text,
    "assignedBy" text NOT NULL,
    "assignedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "user_role_auth_unique_idx" ON "user_role" USING btree ("authUserId");
CREATE INDEX "user_role_role_idx" ON "user_role" USING btree ("role");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "condition_record"
    ADD CONSTRAINT "condition_record_fk_0"
    FOREIGN KEY("placeId")
    REFERENCES "place"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "damage_report"
    ADD CONSTRAINT "damage_report_fk_0"
    FOREIGN KEY("placeId")
    REFERENCES "place"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "hidden_detail"
    ADD CONSTRAINT "hidden_detail_fk_0"
    FOREIGN KEY("placeId")
    REFERENCES "place"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "hidden_detail"
    ADD CONSTRAINT "hidden_detail_fk_1"
    FOREIGN KEY("assetId")
    REFERENCES "historical_asset"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "historical_asset"
    ADD CONSTRAINT "historical_asset_fk_0"
    FOREIGN KEY("placeId")
    REFERENCES "place"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "journey_stop"
    ADD CONSTRAINT "journey_stop_fk_0"
    FOREIGN KEY("journeyId")
    REFERENCES "journey"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "journey_stop"
    ADD CONSTRAINT "journey_stop_fk_1"
    FOREIGN KEY("placeId")
    REFERENCES "place"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "memory"
    ADD CONSTRAINT "memory_fk_0"
    FOREIGN KEY("placeId")
    REFERENCES "place"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "prevention_measure"
    ADD CONSTRAINT "prevention_measure_fk_0"
    FOREIGN KEY("placeId")
    REFERENCES "place"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "saved_discovery"
    ADD CONSTRAINT "saved_discovery_fk_0"
    FOREIGN KEY("collectionId")
    REFERENCES "user_collection"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "story"
    ADD CONSTRAINT "story_fk_0"
    FOREIGN KEY("placeId")
    REFERENCES "place"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "timeline_event"
    ADD CONSTRAINT "timeline_event_fk_0"
    FOREIGN KEY("placeId")
    REFERENCES "place"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "user_progress"
    ADD CONSTRAINT "user_progress_fk_0"
    FOREIGN KEY("journeyId")
    REFERENCES "journey"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR yget001
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('yget001', '20261219183053840-initial-footsteps-schema', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219183053840-initial-footsteps-schema', "timestamp" = now();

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
