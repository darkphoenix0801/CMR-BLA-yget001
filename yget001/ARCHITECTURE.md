# Footsteps of Time — Architecture Plan

This document covers the complete technical architecture, package layout, database schema, API contract, Cinematic Glass design tokens, security/privacy model, and Footsteps AI grounding pipeline.

---

## 1. Repository & Package Topology (Important Serverpod Note)

This workspace is a **Dart 3.12+ / Flutter 3.44+ Serverpod 4.2.0 monorepo**:

| Package | Role | Edited By |
| --- | --- | --- |
| `yget001_server/` | **Dart Backend (Serverpod 4.2.0)** — models (`.spy.yaml`), PostgreSQL ORM, migrations, services, validators, repositories, RPC endpoints, seed script, and backend tests. | Backend engineers |
| `yget001_client/` | **Auto-Generated Serverpod RPC Client** — strongly typed client classes & DTOs generated from `yget001_server` by `serverpod generate`. **Never hand-edit.** | Code generator only |
| `yget001_flutter/` | **Flutter Frontend** — Material 3 + Cinematic Glass design system, Riverpod state management, `go_router` navigation, all 25 screens, camera, maps, location, PDF export, and local caching. | Frontend engineers |

> **Clarification:** In the prompt addendum, `yget001_client` was mentioned as the backend folder; in Serverpod's architecture, **`yget001_server` is the Dart backend** and **`yget001_client` is the generated client library** that `yget001_flutter` imports to call `yget001_server` with end-to-end type safety.

---

## 2. System Architecture Diagram

```mermaid
flowchart LR
    subgraph Client ["yget001_flutter (Android / Web / Tablet)"]
        UI["25 Screens & Adaptive Side Panel"]
        Prov["Riverpod Providers"]
        Repo["Repositories"]
        Svc["Device Services (GPS, Camera, Cache, PDF, Share)"]
        UI --> Prov
        Prov --> Repo
        Prov --> Svc
    end

    subgraph Gen ["yget001_client (Generated)"]
        RPC["Typed Serverpod Client"]
    end

    subgraph Server ["yget001_server (Dart / Serverpod 4.2.0)"]
        EP["Endpoints (Validation, Auth, Rate Limits)"]
        BSvc["Domain Services (Guide, Map, Overpass, Routing, Authority, Condition)"]
        BRepo["Data Access / ORM"]
        DB[("PostgreSQL (Embedded in Dev)")]
        EP --> BSvc
        BSvc --> BRepo
        BRepo --> DB
    end

    subgraph Ext ["External Public Services (Backend-Mediated)"]
        OSM["Overpass API (Emergency & Historic POIs)"]
        OSRM["OSRM Demo Server (Walking/Driving Routes)"]
        LLM["Hosted LLM API (Optional ANTHROPIC_API_KEY)"]
    end

    Repo --> RPC
    RPC -- "HTTPS / JSON-RPC" --> EP
    BSvc --> OSM
    BSvc --> OSRM
    BSvc --> LLM
```

### Strict Separation of Responsibilities
- **Flutter Widgets:** Presentation, navigation, animation, haptics, accessibility semantics. **Zero business logic or SQL in widgets.**
- **Riverpod Providers:** Async state, filters, active layer, offline/debug-state switches, caching coordination.
- **Flutter Repositories:** Wrap `client.<endpoint>.*` calls from `yget001_client` and fall back to local cache when offline.
- **Serverpod Endpoints:** Input validation, authentication/role checks, rate limiting, typed exception mapping, delegation to services.
- **Serverpod Services:** Proximity Haversine calculations, Overpass caching, OSRM routing with straight-line fallback, moderation workflows, role-gated authority mutations, audit logging, PDF summary payload generation, and grounded Footsteps AI prompt building.

---

## 3. Database Schema (PostgreSQL via Serverpod `.spy.yaml`)

All foreign keys, indexes, unique constraints, and UTC timestamps are declared in `yget001_server/lib/src/models/*.spy.yaml`. PostGIS is not assumed; coordinates use indexed `double` (`latitude`, `longitude`) with exact Dart **Haversine** distance calculation.

### Core Heritage Entities
- **`place`**: `id`, `slug` (unique), `name`, `subtitle`, `summary`, `era`, `yearBuiltLabel`, `category`, `areaName`, `latitude`, `longitude`, `discoveryRadiusMeters`, `coverImageUrl`, `coverThumbnailUrl`, `isCompleteDemo`, `isHiddenOrLesserKnown`, `openingInfo`, `accessibilityNotes`, `hazards`, `architecturalStyle`, `sourceName`, `sourceUrl`, `verificationLabel`, `isApproved`, `createdAt`, `updatedAt`. Indexes: `slug` (unique), `(latitude, longitude)`, `category`, `isApproved`.
- **`historical_asset`**: `id`, `placeId` (FK), `title`, `yearSort`, `yearLabel`, `isApproximateDate`, `imageUrl`, `thumbnailUrl`, `assetBadge` (`AssetBadge` enum), `verificationLabel` (`VerificationLabel` enum), `author`, `collection`, `sourceName`, `sourceUrl`, `license`, `attributionText`, `changeNote`, `isPrimaryReference`, `sortOrder`, `createdAt`. Index: `(placeId, yearSort)`.
- **`story`**: `id`, `placeId` (FK), `title`, `category` (`StoryCategory` enum), `summary`, `bodyMarkdown`, `heroImageUrl`, `readTimeMinutes`, `verificationLabel`, `sourceName`, `sourceUrl`, `authorName`, `isPublished`, `createdAt`. Index: `(placeId, category)`.
- **`timeline_event`**: `id`, `placeId` (FK), `yearSort`, `yearLabel`, `isApproximate`, `title`, `description`, `imageUrl`, `verificationLabel`, `sourceName`, `sourceUrl`, `sortOrder`. Index: `(placeId, yearSort)`.
- **`hidden_detail`**: `id`, `placeId` (FK), `assetId` (FK optional), `number`, `title`, `description`, `historicalContext`, `normalizedX`, `normalizedY`, `imageUrl`, `sourceName`, `sourceUrl`, `verificationLabel`. Index: `placeId`.

### Community & Moderation Entities
- **`memory`**: `id`, `placeId` (FK), `authorUserId` (nullable for seeded sample), `title`, `description`, `approximateYear`, `photoUrl`, `attributionPreference` (`publicName` | `anonymous`), `displayAuthor`, `isSampleData`, `moderationStatus` (`pending` | `approved` | `rejected` | `needsReview`), `verificationLabel`, `reportCount`, `createdAt`. Index: `(placeId, moderationStatus)`.
- **`place_pin`**: `id`, `creatorUserId`, `name`, `category`, `description`, `approximateEra`, `accessNotes`, `photoUrl`, `latitude`, `longitude`, `sourceType` (`community` | `osm`), `osmId`, `moderationStatus`, `reportCount`, `createdAt`. Index: `(moderationStatus, latitude, longitude)`.
- **`content_report`**: `id`, `reporterUserId`, `targetType` (`memory` | `placePin` | `damageReport`), `targetId`, `reason`, `details`, `createdAt`.

### Civic Preservation & Government Authority Entities
- **`user_role`**: `id`, `authUserId` (unique), `role` (`citizen` | `moderator` | `authority`), `department`, `assignedBy`, `assignedAt`. **Never self-assigned from client.**
- **`condition_record`**: `id`, `placeId` (FK), `status` (`good` | `fair` | `needsAttention` | `atRisk` | `unknown`), `summary`, `sourceName`, `sourceUrl`, `assessedDate`, `assessedBy`, `isCurrent`, `createdAt`. Index: `(placeId, isCurrent)`.
- **`prevention_measure`**: `id`, `placeId` (FK), `category` (`structuralMonitoring` | `moistureControl` | `vegetationRemoval` | `crowdManagement` | `vibrationTrafficControl` | `fireSafety` | `signage`), `title`, `description`, `priority` (`low` | `medium` | `high` | `critical`), `status` (`planned` | `inProgress` | `completed` | `deferred`), `responsibleDepartment`, `sourceName`, `sourceUrl`, `reviewState` (`official` | `pendingOfficialReview`), `updatedAt`. Index: `placeId`.
- **`damage_report`**: `id`, `placeId` (FK), `reporterUserId`, `category` (`cracks` | `vegetationGrowth` | `vandalism` | `encroachment` | `waterSeepage` | `structuralMovement`), `description`, `photoUrl`, `latitude`, `longitude`, `status` (`submitted` | `underReview` | `forwarded` | `resolved`), `officialNote`, `exifStrippedConfirmed`, `createdAt`, `updatedAt`. Index: `(placeId, status)`, `reporterUserId`.
- **`audit_log`**: `id`, `actorUserId`, `actorRole`, `action`, `targetType`, `targetId`, `beforeJson`, `afterJson`, `note`, `createdAt`. Index: `(targetType, targetId, createdAt)`.

### Journeys, Personalization, Safety & AI
- **`journey`**: `id`, `slug` (unique), `title`, `subtitle`, `durationMinutes`, `distanceKm`, `difficulty`, `theme`, `coverImageUrl`, `isDraft`, `ownerUserId`, `createdAt`.
- **`journey_stop`**: `id`, `journeyId` (FK), `placeId` (FK), `stopOrder`, `introNote`. Index: `(journeyId, stopOrder)`.
- **`user_collection`**: `id`, `ownerUserId`, `name`, `description`, `createdAt`.
- **`saved_discovery`**: `id`, `ownerUserId`, `collectionId` (FK optional), `targetType` (`place` | `story` | `asset`), `targetId`, `note`, `createdAt`. Unique: `(ownerUserId, targetType, targetId)`.
- **`user_progress`**: `id`, `ownerUserId`, `journeyId` (FK), `currentStopOrder`, `completedStopIdsJson`, `isPaused`, `startedAt`, `updatedAt`.
- **`emergency_cache`**: `id`, `queryKey` (unique), `resultsJson`, `fetchedAt`, `expiresAt`.
- **`route_cache`**: `id`, `cacheKey` (unique), `routeJson`, `fetchedAt`, `expiresAt`.
- **`guide_feedback`**: `id`, `userId`, `placeId`, `question`, `answerSnippet`, `citedIdsCsv`, `isHelpful`, `modelVersion`, `createdAt`.
- **`guide_cache`**: `id`, `cacheKey` (unique), `responseJson`, `createdAt`, `expiresAt`.

---

## 4. API Contract (Serverpod RPC Endpoints)

Every endpoint validates input (throws `AppApiException` with typed `ApiErrorCode`), enforces pagination (`limit` capped at 50), checks authentication/roles where required, and applies server-side sliding-window rate limits on writes, search, Overpass calls, and AI guide calls.

| Endpoint | Methods | Access | Notes |
| --- | --- | --- | --- |
| `health` | `ping()` | Public | End-to-end connectivity & server timestamp |
| `place` | `listPlaces(query, category, period, onlyHidden, lat, lng, limit, offset)`, `getPlaceBundle(slug, lat, lng)`, `getDailyTimeCapsule()`, `getRecommendations(lat, lng, limit)`, `getAuthenticityAssets(placeId)` | Public | Full 4-layer place payload, distance sorting via Haversine |
| `map` | `getMapMarkers(minLat, maxLat, minLng, maxLng, layers, zoom, limit)`, `getRoute(originLat, originLng, destLat, destLng, mode)` | Public | Includes curated, approved pins & cached OSM heritage POIs; OSRM with straight-line fallback |
| `emergency` | `getNearbyEmergencyServices(lat, lng, radiusMeters, types)`, `getEmergencyNumbers()` | Public | Backend-queried & cached Overpass (`amenity=hospital\|clinic\|pharmacy\|police\|fire_station`), never client-side |
| `story` | `listStories(category, placeId, query, limit, offset)`, `getStory(storyId)` | Public | Published stories only |
| `memory` | `listMemories(placeId, limit, offset)`, `submitMemory(...)`, `deleteOwnMemory(memoryId)`, `reportMemory(memoryId, reason, details)` | Read Public / Write Auth | Public returns `approved` only; new submissions start `pending` |
| `pin` | `listPlacePins(statusFilter, limit, offset)`, `submitPlacePin(...)`, `deleteOwnPin(pinId)`, `reportPlacePin(pinId, reason, details)` | Read Public / Write Auth | Public returns `approved` only |
| `journey` | `listJourneys(includeDrafts)`, `getJourneyDetail(journeyId)`, `startOrResumeJourney(journeyId)`, `updateJourneyProgress(journeyId, stopId, isPaused)` | Read Public / Progress Auth | Persisted stop-level progress |
| `collection` | `getMyCollections()`, `createCollection(name, desc)`, `saveDiscovery(targetType, targetId, collectionId, note)`, `removeSavedDiscovery(id)`, `getMyProfileSummary()`, `deleteMyAccountData()` | Auth | User-controlled data deletion |
| `condition` | `getConditionRecord(placeId)`, `listConditionHistory(placeId)`, `getPreventionMeasures(placeId)`, `getVisitorAdvisory(placeId)` | Public | Defaults to `unknown` if unsourced |
| `report` | `submitDamageReport(...)`, `getMyReports()`, `getReportStatus(reportId)` | Auth | Reporter sees status trail (`submitted` → `underReview` → `forwarded` → `resolved`) |
| `authority` | `getAuthorityDashboard(placeId)`, `listReports(status, placeId, limit, offset)`, `updateReportStatus(reportId, status, note)`, `upsertConditionRecord(...)`, `upsertPreventionMeasure(...)`, `exportPlaceSummary(placeId)`, `getAuditLog(placeId, limit)`, `listModerationQueue()`, `moderateMemory(id, status)`, `moderatePin(id, status)` | **Authority / Moderator Role Only** | Strictly rejects citizen/unauthenticated callers; every mutation is audit-logged |
| `guide` | `getSuggestedQuestions(placeId)`, `askGuide(placeId, question, language)`, `explainStory(storyId, language)`, `planWalk(minutesAvailable, interests, lat, lng)`, `submitFeedback(placeId, question, answerSnippet, citedIds, isHelpful, modelVersion)` | Public (rate-limited) / Save Draft Auth | Strictly grounded in approved records; untrusted-data framing; fallback ranked record search when `ANTHROPIC_API_KEY` is absent |

> **Auth Bootstrap Note:** In development, an admin bootstrap utility seeds demo role entries and supports `authority` inspection only via a server-configured account or `session.authenticated` role lookup in `user_role`. Citizen tokens are **always** rejected by `authority.*` endpoints (verified by negative integration tests).

---

## 5. Design Tokens: Cinematic Glass

### Color Palette
| Token | Hex | Usage |
| --- | --- | --- |
| `midnightInk` | `#0B0B14` | Primary canvas background |
| `deepNavy` | `#101525` | Secondary surface / mesh gradient anchor |
| `obsidian` | `#171827` | Elevated opaque card & Reduce Effects fallback |
| `electricViolet` | `#8B5CF6` | Primary interactive accent, MEMORIES layer |
| `auroraPurple` | `#A78BFA` | Soft highlights, Time Orb secondary |
| `softCyan` | `#67E8F9` | HIDDEN DETAILS layer, Time Orb glow |
| `mutedTeal` | `#2DD4BF` | Status: Good |
| `antiqueGold` | `#D6B477` | TIME layer, timeline, citation chips |
| `parchment` | `#E9DCC3` | STORIES layer, editorial serif accents |
| `statusFair` | `#D6B477` | Condition: Fair |
| `statusNeedsAttention` | `#F59E0B` | Condition: Needs attention |
| `statusAtRisk` | `#F87171` | Condition: At risk |
| `statusUnknown` | `#71717A` | Condition: Unknown |
| `rescueRed` | `#EF4444` | **Emergency / SOS UI ONLY** |
| `textPrimary` | `#F8FAFC` | Primary copy (high contrast) |
| `textSecondary` | `#A1A1AA` | Metadata & descriptions |
| `textMuted` | `#71717A` | Tertiary labels |

### Glass & Spacing Tokens
- **Spacing grid:** 8 dp base (`4, 8, 12, 16, 20, 24, 32, 48`).
- **Corner radii (3 core tokens):** `radiusSm = 12`, `radiusMd = 20`, `radiusLg = 28` (plus `pill = 999`).
- **Glass fill:** white @ 9–13% opacity; 1 px border white @ 18–24%; top-left linear highlight white 14% → transparent.
- **Blur rule:** `BackdropFilter` sigma 14–18 wrapped in `ClipRRect` + `RepaintBoundary`. **Maximum 3 blurred layers visible per screen.** Zero blur inside `ListView` items (scrolling cards use pre-tinted translucent fills).
- **Typography:** `Playfair Display` (editorial titles, monument names, years) + `Manrope` (UI, body, compact metadata).

---

## 6. Security, Privacy & Reliability

- **No secrets in client:** `ANTHROPIC_API_KEY` lives exclusively in `yget001_server` environment variables.
- **Minimal location & explicit consent:** Foreground-only GPS with distance filter and accuracy checks; zero background tracking.
- **EXIF GPS stripping:** Community/report photos are decoded and re-encoded or metadata-stripped prior to upload unless the user explicitly opts in (client-side flag + server-side validation of byte size & MIME magic bytes).
- **Prompt-injection defense:** Community memories and pins are wrapped in explicit `<untrusted_community_data>` delimiters inside `GuideService`'s system prompt, and pending/rejected records are never included in LLM context.
- **Tile & API fair use:** OSM tiles use a proper `User-Agent` header and zero bulk downloading; README flags production tile providers (MapTiler / Stadia / self-hosted) and OSRM demo server limits.
- **Offline resilience:** Cached places, emergency results (with `lastUpdated` timestamp), and last route remain readable without connectivity.
