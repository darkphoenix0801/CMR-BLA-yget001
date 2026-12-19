# Footsteps of Time

*Hackathon Problem ET-03: Hidden in Plain Sight*  
**Every Place Has a Past. Follow the Footsteps of Time.**

A full-stack **Flutter + Dart (Serverpod 4.2.0)** Android application that turns real heritage places into layered historical discovery experiences and gives citizens and government heritage authorities a shared, provenance-first view of monument condition, safety, and preservation.

---

## Project Structure

```
yget001/
├── yget001_server/   # Dart backend (Serverpod 4.2.0, PostgreSQL ORM, migrations, services, endpoints)
├── yget001_client/   # Auto-generated typed Serverpod RPC client (do NOT hand-edit)
├── yget001_flutter/  # Flutter frontend (Material 3 + Cinematic Glass, Riverpod, 25 screens)
├── IDEOLOGY.md
├── ARCHITECTURE.md
├── IMPLEMENTATION_PLAN.md
└── COLLABORATION.md
```

---

## Key Features

- **4 Discovery Layers per Monument:** TIME (gold), STORIES (parchment), MEMORIES (violet), HIDDEN DETAILS (cyan).
- **Time Camera & Past vs Present Scrubber:** Live camera preview with opacity overlay, side-by-side comparison, graceful camera-unavailable fallback, and oldest-to-newest photo timelines with haptic ticks.
- **Live Map & Navigation:** `flutter_map` with OpenStreetMap tiles, real-time `geolocator` position + accuracy ring, layer toggles, cached OSM historic POIs, and OSRM routing with straight-line fallback.
- **Emergency & Nearby Help (SOS):** Rescue Red quick-access sheet querying backend-cached Overpass API data (`hospital`, `clinic`, `pharmacy`, `police`, `fire_station`), India quick-dial numbers (`112`, `100`, `101`, `102`, `108`), and SMS/WhatsApp live location sharing.
- **Unknown Areas & Community Pins:** Citizens can drop pins for unmarked heritage sites; moderation keeps unverified items private until approved.
- **Condition Tracking & Citizen Damage Reporting:** Sourced condition badges (defaulting to `Unknown`), visitor conservation advisories, EXIF-stripped photo reports, and live status trails.
- **Government Heritage Panel (Adaptive Side Panel):** Slide-over glass side drawer on phones, persistent right-hand panel on tablets/web. Role-gated (`authority` / `moderator`) with prevention measures checklist, report workflow, historical comparison, audit log, and **official PDF export**.
- **Footsteps AI (Time Guide):** Accessible from the breathing **Time Orb**, answers strictly from approved sourced records with clickable gold citation chips, multi-language support (English, Telugu, Hindi, Urdu — marked *Machine-translated*), prompt-injection defense, and deterministic ranked-search fallback when no LLM API key is configured.
- **Authenticity Center:** Full provenance cards showing author, year/range, source URL, license, verification label, and attribution text for every asset.

---

## Prerequisites & Setup

- **Flutter** `3.44+` (verified on `3.50.3`)
- **Dart** `3.12+` (verified on `3.14.3`)
- **Serverpod CLI** `4.2.0`
- **No Docker required in dev** — `yget001_server/config/development.yaml` uses embedded PostgreSQL (`dataPath: .serverpod/development/pgdata`).

### Recommended: Run via Serverpod App Studio
Open `e:\yget001\yget001` in **Serverpod App Studio** to automatically start the server, embedded PostgreSQL, and Flutter live preview.

### CLI Commands

```powershell
# 1. Validate all sourced seed data & image provenance
cd yget001_server
dart run bin/validate_seed.dart

# 2. Generate Serverpod client & protocol code (if not using runner watch)
serverpod generate

# 3. Create / apply database migrations (only when schema changes)
serverpod create-migration --tag initial_footsteps_schema

# 4. Run backend tests (includes RBAC negative tests)
dart test

# 5. Analyze & format
dart analyze
dart format --output=none --set-exit-if-changed .

# 6. Flutter analysis, tests & Android release build
cd ..\yget001_flutter
flutter analyze
flutter test
flutter build apk --release
```

### Optional Environment Variables (`yget001_server`)

| Variable | Purpose | Default |
| --- | --- | --- |
| `ANTHROPIC_API_KEY` | Enables live LLM answers in Footsteps AI (`GuideService`) | Unset (uses deterministic ranked record search fallback) |
| `FOOTSTEPS_AI_MODEL` | Claude model ID used by `GuideService` | Verify current model name at deploy time |
| `OVERPASS_URL` | Custom Overpass API endpoint for emergency/historic POIs | `https://overpass-api.de/api/interpreter` |
| `OSRM_URL` | Self-hosted or custom OSRM routing endpoint | `https://router.project-osrm.org` |

> **Never place API keys in `yget001_flutter`.**

---

## Fair-Use & Attribution Notices

- **OpenStreetMap & Overpass:** *"Data from OpenStreetMap contributors."* Public OSM tile servers are **not** intended for heavy production traffic; set a proper `User-Agent` and switch to a dedicated tile provider (MapTiler, Stadia Maps, or self-hosted) before public launch.
- **OSRM Demo Server:** Subject to fair-use limits. Routes are cached in PostgreSQL (`route_cache`). If routing fails, the app displays a clearly labelled straight-line path and Haversine distance.
- **Historical Photographs:** All demo photographs are verified from **Wikimedia Commons** (Public Domain / CC BY-SA 3.0 / CC BY-SA 4.0) with full author, license, and file page links in the in-app **Authenticity Center** and `IMPLEMENTATION_PLAN.md`.
- **Emergency Numbers:** India national numbers (`112`, `100`, `101`, `102`, `108`) are provided as an aid and not a replacement for official emergency dispatch. Re-verify locally before release.

---

## Known Limitations & Future Work

- Public archival photos from 1930s–1950s for Osmania University Arts College, Qutb Shahi Tombs, and Paigah Tombs require institutional open-access verification (e.g., British Library / Telangana State Archives).
- Government Heritage Panel uses role-gated endpoints and PDF exports; direct sync with ASI / Telangana Department of Heritage requires an official API agreement.
- Spatial ARCore landmark anchoring (Time Camera Mode C) is intentionally omitted until a maintained, verified Flutter ARCore plugin is tested on target Android devices.
- Footsteps AI translations into Telugu, Hindi, and Urdu are clearly marked *"Machine-translated"* pending native-speaker heritage review.
- Audio narration and turn-by-turn voice guidance are optional future enhancements; all core experiences work fully in text/visual mode.# Footsteps of Time

*Hackathon Problem ET-03: Hidden in Plain Sight*  
**Every Place Has a Past. Follow the Footsteps of Time.**

A full-stack **Flutter + Dart (Serverpod 4.2.0)** Android application that turns real heritage places into layered historical discovery experiences and gives citizens and government heritage authorities a shared, provenance-first view of monument condition, safety, and preservation.

---

## Project Structure

```
yget001/
├── yget001_server/   # Dart backend (Serverpod 4.2.0, PostgreSQL ORM, migrations, services, endpoints)
├── yget001_client/   # Auto-generated typed Serverpod RPC client (do NOT hand-edit)
├── yget001_flutter/  # Flutter frontend (Material 3 + Cinematic Glass, Riverpod, 25 screens)
├── IDEOLOGY.md
├── ARCHITECTURE.md
├── IMPLEMENTATION_PLAN.md
└── COLLABORATION.md
```

---

## Key Features

- **4 Discovery Layers per Monument:** TIME (gold), STORIES (parchment), MEMORIES (violet), HIDDEN DETAILS (cyan).
- **Time Camera & Past vs Present Scrubber:** Live camera preview with opacity overlay, side-by-side comparison, graceful camera-unavailable fallback, and oldest-to-newest photo timelines with haptic ticks.
- **Live Map & Navigation:** `flutter_map` with OpenStreetMap tiles, real-time `geolocator` position + accuracy ring, layer toggles, cached OSM historic POIs, and OSRM routing with straight-line fallback.
- **Emergency & Nearby Help (SOS):** Rescue Red quick-access sheet querying backend-cached Overpass API data (`hospital`, `clinic`, `pharmacy`, `police`, `fire_station`), India quick-dial numbers (`112`, `100`, `101`, `102`, `108`), and SMS/WhatsApp live location sharing.
- **Unknown Areas & Community Pins:** Citizens can drop pins for unmarked heritage sites; moderation keeps unverified items private until approved.
- **Condition Tracking & Citizen Damage Reporting:** Sourced condition badges (defaulting to `Unknown`), visitor conservation advisories, EXIF-stripped photo reports, and live status trails.
- **Government Heritage Panel (Adaptive Side Panel):** Slide-over glass side drawer on phones, persistent right-hand panel on tablets/web. Role-gated (`authority` / `moderator`) with prevention measures checklist, report workflow, historical comparison, audit log, and **official PDF export**.
- **Footsteps AI (Time Guide):** Accessible from the breathing **Time Orb**, answers strictly from approved sourced records with clickable gold citation chips, multi-language support (English, Telugu, Hindi, Urdu — marked *Machine-translated*), prompt-injection defense, and deterministic ranked-search fallback when no LLM API key is configured.
- **Authenticity Center:** Full provenance cards showing author, year/range, source URL, license, verification label, and attribution text for every asset.

---

## Prerequisites & Setup

- **Flutter** `3.44+` (verified on `3.50.3`)
- **Dart** `3.12+` (verified on `3.14.3`)
- **Serverpod CLI** `4.2.0`
- **No Docker required in dev** — `yget001_server/config/development.yaml` uses embedded PostgreSQL (`dataPath: .serverpod/development/pgdata`).

### Recommended: Run via Serverpod App Studio
Open `e:\yget001\yget001` in **Serverpod App Studio** to automatically start the server, embedded PostgreSQL, and Flutter live preview.

### CLI Commands

```powershell
# 1. Validate all sourced seed data & image provenance
cd yget001_server
dart run bin/validate_seed.dart

# 2. Generate Serverpod client & protocol code (if not using runner watch)
serverpod generate

# 3. Create / apply database migrations (only when schema changes)
serverpod create-migration --tag initial_footsteps_schema

# 4. Run backend tests (includes RBAC negative tests)
dart test

# 5. Analyze & format
dart analyze
dart format --output=none --set-exit-if-changed .

# 6. Flutter analysis, tests & Android release build
cd ..\yget001_flutter
flutter analyze
flutter test
flutter build apk --release
```

### Optional Environment Variables (`yget001_server`)

| Variable | Purpose | Default |
| --- | --- | --- |
| `ANTHROPIC_API_KEY` | Enables live LLM answers in Footsteps AI (`GuideService`) | Unset (uses deterministic ranked record search fallback) |
| `FOOTSTEPS_AI_MODEL` | Claude model ID used by `GuideService` | Verify current model name at deploy time |
| `OVERPASS_URL` | Custom Overpass API endpoint for emergency/historic POIs | `https://overpass-api.de/api/interpreter` |
| `OSRM_URL` | Self-hosted or custom OSRM routing endpoint | `https://router.project-osrm.org` |

> **Never place API keys in `yget001_flutter`.**

---

## Fair-Use & Attribution Notices

- **OpenStreetMap & Overpass:** *"Data from OpenStreetMap contributors."* Public OSM tile servers are **not** intended for heavy production traffic; set a proper `User-Agent` and switch to a dedicated tile provider (MapTiler, Stadia Maps, or self-hosted) before public launch.
- **OSRM Demo Server:** Subject to fair-use limits. Routes are cached in PostgreSQL (`route_cache`). If routing fails, the app displays a clearly labelled straight-line path and Haversine distance.
- **Historical Photographs:** All demo photographs are verified from **Wikimedia Commons** (Public Domain / CC BY-SA 3.0 / CC BY-SA 4.0) with full author, license, and file page links in the in-app **Authenticity Center** and `IMPLEMENTATION_PLAN.md`.
- **Emergency Numbers:** India national numbers (`112`, `100`, `101`, `102`, `108`) are provided as an aid and not a replacement for official emergency dispatch. Re-verify locally before release.

---

## Known Limitations & Future Work

- Public archival photos from 1930s–1950s for Osmania University Arts College, Qutb Shahi Tombs, and Paigah Tombs require institutional open-access verification (e.g., British Library / Telangana State Archives).
- Government Heritage Panel uses role-gated endpoints and PDF exports; direct sync with ASI / Telangana Department of Heritage requires an official API agreement.
- Spatial ARCore landmark anchoring (Time Camera Mode C) is intentionally omitted until a maintained, verified Flutter ARCore plugin is tested on target Android devices.
- Footsteps AI translations into Telugu, Hindi, and Urdu are clearly marked *"Machine-translated"* pending native-speaker heritage review.
- Audio narration and turn-by-turn voice guidance are optional future enhancements; all core experiences work fully in text/visual mode.# Footsteps of Time

*Hackathon Problem ET-03: Hidden in Plain Sight*  
**Every Place Has a Past. Follow the Footsteps of Time.**

A full-stack **Flutter + Dart (Serverpod 4.2.0)** Android application that turns real heritage places into layered historical discovery experiences and gives citizens and government heritage authorities a shared, provenance-first view of monument condition, safety, and preservation.

---

## Project Structure

```
yget001/
├── yget001_server/   # Dart backend (Serverpod 4.2.0, PostgreSQL ORM, migrations, services, endpoints)
├── yget001_client/   # Auto-generated typed Serverpod RPC client (do NOT hand-edit)
├── yget001_flutter/  # Flutter frontend (Material 3 + Cinematic Glass, Riverpod, 25 screens)
├── IDEOLOGY.md
├── ARCHITECTURE.md
├── IMPLEMENTATION_PLAN.md
└── COLLABORATION.md
```

---

## Key Features

- **4 Discovery Layers per Monument:** TIME (gold), STORIES (parchment), MEMORIES (violet), HIDDEN DETAILS (cyan).
- **Time Camera & Past vs Present Scrubber:** Live camera preview with opacity overlay, side-by-side comparison, graceful camera-unavailable fallback, and oldest-to-newest photo timelines with haptic ticks.
- **Live Map & Navigation:** `flutter_map` with OpenStreetMap tiles, real-time `geolocator` position + accuracy ring, layer toggles, cached OSM historic POIs, and OSRM routing with straight-line fallback.
- **Emergency & Nearby Help (SOS):** Rescue Red quick-access sheet querying backend-cached Overpass API data (`hospital`, `clinic`, `pharmacy`, `police`, `fire_station`), India quick-dial numbers (`112`, `100`, `101`, `102`, `108`), and SMS/WhatsApp live location sharing.
- **Unknown Areas & Community Pins:** Citizens can drop pins for unmarked heritage sites; moderation keeps unverified items private until approved.
- **Condition Tracking & Citizen Damage Reporting:** Sourced condition badges (defaulting to `Unknown`), visitor conservation advisories, EXIF-stripped photo reports, and live status trails.
- **Government Heritage Panel (Adaptive Side Panel):** Slide-over glass side drawer on phones, persistent right-hand panel on tablets/web. Role-gated (`authority` / `moderator`) with prevention measures checklist, report workflow, historical comparison, audit log, and **official PDF export**.
- **Footsteps AI (Time Guide):** Accessible from the breathing **Time Orb**, answers strictly from approved sourced records with clickable gold citation chips, multi-language support (English, Telugu, Hindi, Urdu — marked *Machine-translated*), prompt-injection defense, and deterministic ranked-search fallback when no LLM API key is configured.
- **Authenticity Center:** Full provenance cards showing author, year/range, source URL, license, verification label, and attribution text for every asset.

---

## Prerequisites & Setup

- **Flutter** `3.44+` (verified on `3.50.3`)
- **Dart** `3.12+` (verified on `3.14.3`)
- **Serverpod CLI** `4.2.0`
- **No Docker required in dev** — `yget001_server/config/development.yaml` uses embedded PostgreSQL (`dataPath: .serverpod/development/pgdata`).

### Recommended: Run via Serverpod App Studio
Open `e:\yget001\yget001` in **Serverpod App Studio** to automatically start the server, embedded PostgreSQL, and Flutter live preview.

### CLI Commands

```powershell
# 1. Validate all sourced seed data & image provenance
cd yget001_server
dart run bin/validate_seed.dart

# 2. Generate Serverpod client & protocol code (if not using runner watch)
serverpod generate

# 3. Create / apply database migrations (only when schema changes)
serverpod create-migration --tag initial_footsteps_schema

# 4. Run backend tests (includes RBAC negative tests)
dart test

# 5. Analyze & format
dart analyze
dart format --output=none --set-exit-if-changed .

# 6. Flutter analysis, tests & Android release build
cd ..\yget001_flutter
flutter analyze
flutter test
flutter build apk --release
```

### Optional Environment Variables (`yget001_server`)

| Variable | Purpose | Default |
| --- | --- | --- |
| `ANTHROPIC_API_KEY` | Enables live LLM answers in Footsteps AI (`GuideService`) | Unset (uses deterministic ranked record search fallback) |
| `FOOTSTEPS_AI_MODEL` | Claude model ID used by `GuideService` | Verify current model name at deploy time |
| `OVERPASS_URL` | Custom Overpass API endpoint for emergency/historic POIs | `https://overpass-api.de/api/interpreter` |
| `OSRM_URL` | Self-hosted or custom OSRM routing endpoint | `https://router.project-osrm.org` |

> **Never place API keys in `yget001_flutter`.**

---

## Fair-Use & Attribution Notices

- **OpenStreetMap & Overpass:** *"Data from OpenStreetMap contributors."* Public OSM tile servers are **not** intended for heavy production traffic; set a proper `User-Agent` and switch to a dedicated tile provider (MapTiler, Stadia Maps, or self-hosted) before public launch.
- **OSRM Demo Server:** Subject to fair-use limits. Routes are cached in PostgreSQL (`route_cache`). If routing fails, the app displays a clearly labelled straight-line path and Haversine distance.
- **Historical Photographs:** All demo photographs are verified from **Wikimedia Commons** (Public Domain / CC BY-SA 3.0 / CC BY-SA 4.0) with full author, license, and file page links in the in-app **Authenticity Center** and `IMPLEMENTATION_PLAN.md`.
- **Emergency Numbers:** India national numbers (`112`, `100`, `101`, `102`, `108`) are provided as an aid and not a replacement for official emergency dispatch. Re-verify locally before release.

---

## Known Limitations & Future Work

- Public archival photos from 1930s–1950s for Osmania University Arts College, Qutb Shahi Tombs, and Paigah Tombs require institutional open-access verification (e.g., British Library / Telangana State Archives).
- Government Heritage Panel uses role-gated endpoints and PDF exports; direct sync with ASI / Telangana Department of Heritage requires an official API agreement.
- Spatial ARCore landmark anchoring (Time Camera Mode C) is intentionally omitted until a maintained, verified Flutter ARCore plugin is tested on target Android devices.
- Footsteps AI translations into Telugu, Hindi, and Urdu are clearly marked *"Machine-translated"* pending native-speaker heritage review.
- Audio narration and turn-by-turn voice guidance are optional future enhancements; all core experiences work fully in text/visual mode.
