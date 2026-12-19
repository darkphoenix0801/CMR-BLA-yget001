# Footsteps of Time — Team Collaboration Plan

---

## 1. Team Roles & Ownership

| Role | Primary Ownership | Key Directories |
| --- | --- | --- |
| **Tech Lead / Backend Architect** | Serverpod models, migrations, services, auth/RBAC, rate limits, Overpass & OSRM caching | `yget001_server/lib/src/` |
| **Flutter UI & Motion Lead** | Cinematic Glass design system, custom painters, navigation pill, Time Orb, animations, accessibility | `yget001_flutter/lib/core/`, `widgets/` |
| **Feature Engineer (Maps & Camera)** | `flutter_map`, live GPS, clustering, navigation, Time Camera, Past vs Present scrubber | `yget001_flutter/lib/screens/map/`, `camera/`, `comparison/` |
| **Civic, AI & QA Engineer** | Government Heritage Panel, Citizen Reports, Emergency SOS, Footsteps AI grounding, integration tests | `yget001_server/test/`, `yget001_flutter/test/` |
| **Heritage Research & Verification Lead** | Wikimedia Commons licensing, dates, condition citations, seed validator checks, demo story | `yget001_server/lib/src/seed/`, `docs` |

---

## 2. Branching & Pull Request Workflow

- `main` — always green (`dart analyze`, `flutter analyze`, `dart test`, `flutter test`).
- `feat/<area>-<short-name>` — short-lived feature branches (e.g., `feat/server-authority-rbac`, `feat/flutter-time-scrubber`).
- **PR Checklist:**
  - Zero warnings in `dart analyze` and `flutter analyze`.
  - Clean `dart format`.
  - Seed validator passes if any seed or media file changed.
  - No secrets, API keys, or unattributed photos added.
  - Screenshots attached for UI changes (360×640, 412×915, tablet width).

---

## 3. Serverpod Codegen & Migration Coordination

1. **Single source of truth:** Never hand-edit files in `yget001_client/` or `yget001_server/lib/src/generated/`.
2. After modifying any `.spy.yaml` model or endpoint signature:
   - Run `serverpod generate` (or let the Serverpod runner generate automatically).
   - Run `serverpod create-migration --tag <descriptive_tag>`.
   - Commit the model change, generated files, and migration folder **in the same PR**.
3. **Never edit** `definition.sql` or `*.json` inside a generated migration folder.

---

## 4. Content Verification & Moderation Rules

Before any monument, photograph, or conservation claim enters `seed_data.dart`:
1. Confirm direct open-license source page (Wikimedia Commons, British Library, etc.).
2. Record exact **author**, **year or range**, **license**, **attribution string**, and **source URL**.
3. Verify the **Asset Badge** (`Authentic Archival Photograph` vs `Contemporary Reference Photograph` etc.).
4. Verify condition ratings against a cited official/published source; otherwise default to **`Unknown`**.
5. Run the **Seed Validator** (`dart run bin/validate_seed.dart`) — CI/PRs fail if any field is missing.

### Live Moderation Flow
- Community **Memories** and **Place Pins** enter as `pending` and stay hidden from public endpoints until a **Moderator** or **Authority** moves them to `approved`.
- Citizen **Damage Reports** enter as `submitted` → `underReview` → `forwarded` → `resolved`. Every transition writes an immutable `AuditLog` record.

---

## 5. Quality Bar Gate (Before Every Merge / Demo)

- Build health: `dart analyze` & `flutter analyze` clean; zero `TODO` stubs or fake buttons.
- Security: Authority endpoints tested with citizen tokens (must throw forbidden/unauthenticated).
- Privacy: No `ANTHROPIC_API_KEY` or tokens committed; EXIF GPS stripped on uploads.
- Device check: Release APK tested with GPS denied, camera denied, and airplane mode.
