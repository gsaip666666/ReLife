BEGIN;

--
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
