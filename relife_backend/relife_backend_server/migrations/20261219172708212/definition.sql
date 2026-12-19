BEGIN;

--
-- Class BlockedUser as table blocked_user
--
CREATE TABLE "blocked_user" (
    "id" bigserial PRIMARY KEY,
    "blockerId" bigint NOT NULL,
    "blockedUserId" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "blocked_user_unique_idx" ON "blocked_user" USING btree ("blockerId", "blockedUserId");

--
-- Class ComponentListing as table component_listing
--
CREATE TABLE "component_listing" (
    "id" bigserial PRIMARY KEY,
    "ownerId" bigint NOT NULL,
    "listingType" text NOT NULL,
    "status" text NOT NULL,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "categoryKey" text NOT NULL,
    "condition" text NOT NULL,
    "quantity" bigint NOT NULL,
    "unit" text NOT NULL,
    "pricingType" text NOT NULL,
    "priceInr" bigint NOT NULL,
    "locality" text NOT NULL,
    "city" text NOT NULL,
    "latitude" double precision NOT NULL,
    "longitude" double precision NOT NULL,
    "pickupNotes" text NOT NULL,
    "tagsCsv" text NOT NULL,
    "primaryPhotoPath" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "component_listing_owner_idx" ON "component_listing" USING btree ("ownerId");
CREATE INDEX "component_listing_category_idx" ON "component_listing" USING btree ("categoryKey");
CREATE INDEX "component_listing_status_idx" ON "component_listing" USING btree ("status");

--
-- Class ComponentPhoto as table component_photo
--
CREATE TABLE "component_photo" (
    "id" bigserial PRIMARY KEY,
    "listingId" bigint NOT NULL,
    "storagePath" text NOT NULL,
    "fileName" text NOT NULL,
    "mimeType" text NOT NULL,
    "sizeBytes" bigint NOT NULL,
    "displayOrder" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "component_photo_listing_idx" ON "component_photo" USING btree ("listingId");

--
-- Class ComponentSpec as table component_spec
--
CREATE TABLE "component_spec" (
    "id" bigserial PRIMARY KEY,
    "listingId" bigint NOT NULL,
    "specKey" text NOT NULL,
    "specLabel" text NOT NULL,
    "specValue" text NOT NULL,
    "numericValue" double precision,
    "unit" text
);

-- Indexes
CREATE INDEX "component_spec_listing_idx" ON "component_spec" USING btree ("listingId");
CREATE INDEX "component_spec_key_idx" ON "component_spec" USING btree ("specKey");

--
-- Class ConnectionMessage as table connection_message
--
CREATE TABLE "connection_message" (
    "id" bigserial PRIMARY KEY,
    "connectionId" bigint NOT NULL,
    "senderId" bigint NOT NULL,
    "senderName" text NOT NULL,
    "body" text NOT NULL,
    "isSystem" boolean NOT NULL,
    "sentAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "connection_message_conn_idx" ON "connection_message" USING btree ("connectionId");

--
-- Class ConnectionRequest as table connection_request
--
CREATE TABLE "connection_request" (
    "id" bigserial PRIMARY KEY,
    "listingId" bigint NOT NULL,
    "providerId" bigint NOT NULL,
    "requesterId" bigint NOT NULL,
    "status" text NOT NULL,
    "pickupWindow" text NOT NULL,
    "initialMessage" text NOT NULL,
    "providerConfirmedComplete" boolean NOT NULL,
    "requesterConfirmedComplete" boolean NOT NULL,
    "completedAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "connection_listing_idx" ON "connection_request" USING btree ("listingId");
CREATE INDEX "connection_provider_idx" ON "connection_request" USING btree ("providerId");
CREATE INDEX "connection_requester_idx" ON "connection_request" USING btree ("requesterId");

--
-- Class ElectronicsCategory as table electronics_category
--
CREATE TABLE "electronics_category" (
    "id" bigserial PRIMARY KEY,
    "key" text NOT NULL,
    "label" text NOT NULL,
    "shortLabel" text NOT NULL,
    "description" text NOT NULL,
    "displayOrder" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "electronics_category_key_idx" ON "electronics_category" USING btree ("key");

--
-- Class ModerationReport as table moderation_report
--
CREATE TABLE "moderation_report" (
    "id" bigserial PRIMARY KEY,
    "reporterId" bigint NOT NULL,
    "targetUserId" bigint,
    "targetListingId" bigint,
    "reason" text NOT NULL,
    "details" text NOT NULL,
    "status" text NOT NULL,
    "resolutionNote" text,
    "resolvedByUserId" bigint,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "moderation_report_status_idx" ON "moderation_report" USING btree ("status");

--
-- Class ProviderReview as table provider_review
--
CREATE TABLE "provider_review" (
    "id" bigserial PRIMARY KEY,
    "connectionId" bigint NOT NULL,
    "listingId" bigint NOT NULL,
    "reviewerId" bigint NOT NULL,
    "revieweeId" bigint NOT NULL,
    "rating" bigint NOT NULL,
    "feedback" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "provider_review_unique_idx" ON "provider_review" USING btree ("connectionId", "reviewerId");
CREATE INDEX "provider_review_reviewee_idx" ON "provider_review" USING btree ("revieweeId");

--
-- Class RelifeUser as table relife_user
--
CREATE TABLE "relife_user" (
    "id" bigserial PRIMARY KEY,
    "email" text NOT NULL,
    "phone" text,
    "passwordHash" text NOT NULL,
    "passwordSalt" text NOT NULL,
    "name" text NOT NULL,
    "bio" text NOT NULL,
    "organization" text NOT NULL,
    "role" text NOT NULL,
    "accountIntent" text NOT NULL,
    "locality" text NOT NULL,
    "city" text NOT NULL,
    "latitude" double precision NOT NULL,
    "longitude" double precision NOT NULL,
    "interestsCsv" text NOT NULL,
    "isContactVerified" boolean NOT NULL,
    "isIdentityVerified" boolean NOT NULL,
    "averageRating" double precision NOT NULL,
    "reviewCount" bigint NOT NULL,
    "completedExchanges" bigint NOT NULL,
    "isSuspended" boolean NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "relife_user_email_idx" ON "relife_user" USING btree ("email");

--
-- Class UserSession as table user_session
--
CREATE TABLE "user_session" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "tokenHash" text NOT NULL,
    "expiresAt" timestamp without time zone NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "user_session_token_idx" ON "user_session" USING btree ("tokenHash");
CREATE INDEX "user_session_user_idx" ON "user_session" USING btree ("userId");

--
-- Class UserVerification as table user_verification
--
CREATE TABLE "user_verification" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "channel" text NOT NULL,
    "target" text NOT NULL,
    "codeHash" text NOT NULL,
    "expiresAt" timestamp without time zone NOT NULL,
    "verifiedAt" timestamp without time zone,
    "attempts" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "user_verification_user_idx" ON "user_verification" USING btree ("userId");

--
-- Class CloudStorageEntry as table serverpod_cloud_storage
--
CREATE TABLE "serverpod_cloud_storage" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "addedTime" timestamp without time zone NOT NULL,
    "expiration" timestamp without time zone,
    "byteData" bytea NOT NULL,
    "verified" boolean NOT NULL,
    "contentType" text,
    "cacheControl" text,
    "contentDisposition" text,
    "contentEncoding" text,
    "customMetadata" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_path_idx" ON "serverpod_cloud_storage" USING btree ("storageId", "path");
CREATE INDEX "serverpod_cloud_storage_expiration" ON "serverpod_cloud_storage" USING btree ("expiration");

--
-- Class CloudStorageDirectDownloadEntry as table serverpod_cloud_storage_direct_download
--
CREATE TABLE "serverpod_cloud_storage_direct_download" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "expiration" timestamp without time zone NOT NULL,
    "authKey" text NOT NULL,
    "downloadFileName" text,
    "contentType" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_direct_download_auth_key" ON "serverpod_cloud_storage_direct_download" USING btree ("authKey");
CREATE INDEX "serverpod_cloud_storage_direct_download_expiration" ON "serverpod_cloud_storage_direct_download" USING btree ("expiration");

--
-- Class CloudStorageDirectUploadEntry as table serverpod_cloud_storage_direct_upload
--
CREATE TABLE "serverpod_cloud_storage_direct_upload" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "expiration" timestamp without time zone NOT NULL,
    "authKey" text NOT NULL,
    "maxFileSize" bigint NOT NULL DEFAULT 10485760,
    "contentLength" bigint,
    "preventOverwrite" boolean NOT NULL DEFAULT false,
    "contentType" text,
    "cacheControl" text,
    "contentDisposition" text,
    "contentEncoding" text,
    "customMetadata" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_direct_upload_storage_path" ON "serverpod_cloud_storage_direct_upload" USING btree ("storageId", "path");

--
-- Class FutureCallEntry as table serverpod_future_call
--
CREATE TABLE "serverpod_future_call" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "serializedObject" text,
    "serverId" text NOT NULL,
    "identifier" text,
    "scheduling" json,
    "serializedRetryPolicy" text,
    "failedAttempts" bigint NOT NULL DEFAULT 0
);

-- Indexes
CREATE INDEX "serverpod_future_call_time_idx" ON "serverpod_future_call" USING btree ("time");
CREATE INDEX "serverpod_future_call_serverId_idx" ON "serverpod_future_call" USING btree ("serverId");
CREATE INDEX "serverpod_future_call_identifier_idx" ON "serverpod_future_call" USING btree ("identifier");

--
-- Class FutureCallClaimEntry as table serverpod_future_call_claim
--
CREATE TABLE "serverpod_future_call_claim" (
    "id" bigserial PRIMARY KEY,
    "futureCallId" bigint,
    "lastHeartbeatTime" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "future_call_unique_idx" ON "serverpod_future_call_claim" USING btree ("futureCallId");

--
-- Class ServerHealthConnectionInfo as table serverpod_health_connection_info
--
CREATE TABLE "serverpod_health_connection_info" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "active" bigint NOT NULL,
    "closing" bigint NOT NULL,
    "idle" bigint NOT NULL,
    "granularity" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_health_connection_info_timestamp_idx" ON "serverpod_health_connection_info" USING btree ("timestamp", "serverId", "granularity");

--
-- Class ServerHealthMetric as table serverpod_health_metric
--
CREATE TABLE "serverpod_health_metric" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "serverId" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "isHealthy" boolean NOT NULL,
    "value" double precision NOT NULL,
    "granularity" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_health_metric_timestamp_idx" ON "serverpod_health_metric" USING btree ("timestamp", "serverId", "name", "granularity");

--
-- Class LogEntry as table serverpod_log
--
CREATE TABLE "serverpod_log" (
    "id" bigserial PRIMARY KEY,
    "sessionLogId" bigint NOT NULL,
    "messageId" bigint,
    "reference" text,
    "serverId" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "logLevel" bigint NOT NULL,
    "message" text NOT NULL,
    "error" text,
    "stackTrace" text,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_log_sessionLogId_idx" ON "serverpod_log" USING btree ("sessionLogId", "order");

--
-- Class MessageLogEntry as table serverpod_message_log
--
CREATE TABLE "serverpod_message_log" (
    "id" bigserial PRIMARY KEY,
    "sessionLogId" bigint NOT NULL,
    "serverId" text NOT NULL,
    "messageId" bigint NOT NULL,
    "endpoint" text NOT NULL,
    "messageName" text NOT NULL,
    "duration" double precision NOT NULL,
    "error" text,
    "stackTrace" text,
    "slow" boolean NOT NULL,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_message_log_sessionLogId_idx" ON "serverpod_message_log" USING btree ("sessionLogId", "order");

--
-- Class MethodInfo as table serverpod_method
--
CREATE TABLE "serverpod_method" (
    "id" bigserial PRIMARY KEY,
    "endpoint" text NOT NULL,
    "method" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_method_endpoint_method_idx" ON "serverpod_method" USING btree ("endpoint", "method");

--
-- Class DatabaseMigrationVersion as table serverpod_migrations
--
CREATE TABLE "serverpod_migrations" (
    "id" bigserial PRIMARY KEY,
    "module" text NOT NULL,
    "version" text NOT NULL,
    "timestamp" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_migrations_ids" ON "serverpod_migrations" USING btree ("module");

--
-- Class QueryLogEntry as table serverpod_query_log
--
CREATE TABLE "serverpod_query_log" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "sessionLogId" bigint NOT NULL,
    "messageId" bigint,
    "query" text NOT NULL,
    "duration" double precision NOT NULL,
    "numRows" bigint,
    "error" text,
    "stackTrace" text,
    "slow" boolean NOT NULL,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_query_log_sessionLogId_idx" ON "serverpod_query_log" USING btree ("sessionLogId", "order");

--
-- Class ReadWriteTestEntry as table serverpod_readwrite_test
--
CREATE TABLE "serverpod_readwrite_test" (
    "id" bigserial PRIMARY KEY,
    "number" bigint NOT NULL
);

--
-- Class RuntimeSettings as table serverpod_runtime_settings
--
CREATE TABLE "serverpod_runtime_settings" (
    "id" bigserial PRIMARY KEY,
    "logSettings" json NOT NULL,
    "logSettingsOverrides" json NOT NULL,
    "logServiceCalls" boolean NOT NULL,
    "logMalformedCalls" boolean NOT NULL
);

--
-- Class SessionLogEntry as table serverpod_session_log
--
CREATE TABLE "serverpod_session_log" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "module" text,
    "endpoint" text,
    "method" text,
    "duration" double precision,
    "numQueries" bigint,
    "slow" boolean,
    "error" text,
    "stackTrace" text,
    "authenticatedUserId" bigint,
    "userId" text,
    "isOpen" boolean,
    "touched" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_session_log_serverid_idx" ON "serverpod_session_log" USING btree ("serverId");
CREATE INDEX "serverpod_session_log_time_idx" ON "serverpod_session_log" USING btree ("time");
CREATE INDEX "serverpod_session_log_touched_idx" ON "serverpod_session_log" USING btree ("touched");
CREATE INDEX "serverpod_session_log_isopen_idx" ON "serverpod_session_log" USING btree ("isOpen");

--
-- Foreign relations for "serverpod_future_call_claim" table
--
ALTER TABLE ONLY "serverpod_future_call_claim"
    ADD CONSTRAINT "serverpod_future_call_claim_fk_0"
    FOREIGN KEY("futureCallId")
    REFERENCES "serverpod_future_call"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_log" table
--
ALTER TABLE ONLY "serverpod_log"
    ADD CONSTRAINT "serverpod_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_message_log" table
--
ALTER TABLE ONLY "serverpod_message_log"
    ADD CONSTRAINT "serverpod_message_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_query_log" table
--
ALTER TABLE ONLY "serverpod_query_log"
    ADD CONSTRAINT "serverpod_query_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR relife_backend
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('relife_backend', '20261219172708212', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219172708212', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
