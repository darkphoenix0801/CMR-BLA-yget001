# Footsteps of Time — Implementation Plan & Photo Sources

---

## 1. Phased Build Roadmap

Every phase ends with the **Quality Bar Checklist (Section 15A)**: `dart analyze`, `flutter analyze`, `dart format`, seed validator, tests, and honest reporting.

| Phase | Scope | Status |
| --- | --- | --- |
| **1. Foundation** | Serverpod monorepo verified (4.2.0), Cinematic Glass tokens, typography (`Playfair Display` + `Manrope`), `go_router`, Riverpod, `health.ping` | In Progress |
| **2. Core Discovery** | Place models, Haversine distance, search & filters, daily time capsule, Discover Home, Place Profile | In Progress |
| **3. Live Map & Navigation** | `flutter_map` dark desaturated style, custom layer markers, live GPS blue dot + accuracy ring, Overpass historic POIs, OSRM routing + straight-line fallback | In Progress |
| **4. Historical Content** | Real sourced Wikimedia Commons timelines, Story Vault, Story Details, Timeline, Authenticity Center | In Progress |
| **5. Time Camera** | Camera lifecycle & safe disposal, Time Reveal, opacity overlay Mode A, side-by-side Mode B, Past vs Present glass scrubber, graceful fallback when camera unavailable | In Progress |
| **6. Emergency & Unknown Areas** | Backend-cached Overpass emergency services, SOS sheet (112 / 100 / 101 / 102 / 108), SMS/WhatsApp location share, Add Place Pin + moderation | In Progress |
| **7. Memories, Hidden Details & Journeys** | Moderated community memories, normalized x/y Hidden Details explorer, persisted Journeys & stop progress | In Progress |
| **8. Condition, Reports & Government Heritage Panel** | Condition cards, citizen Damage Report submission + status trail, **adaptive side panel** (drawer on phone, persistent right pane on tablet/web), PDF export, audit log | In Progress |
| **9. Personalization** | Saved Collections, rule-based Recommendations with plain-language reasons, Profile | In Progress |
| **10. Footsteps AI Guide** | `guide` endpoint group, grounded record retrieval, optional Anthropic Claude API + ranked record search fallback, Time Orb, streaming-style reveal, clickable gold source chips, multi-language badge, prompt-injection defense | In Progress |
| **11. Polish** | Splash Charminar gold-fill reveal, floating glass nav pill, skeletons, empty/error/offline/permission-denied states, Reduce Effects & Reduce Motion, contrast & 48 dp targets | In Progress |
| **12. Testing & Verification** | Seed validator CLI, backend unit + integration tests (incl. negative role-gating tests), Flutter widget tests, static analysis | In Progress |
| **13. Demo Readiness** | Five Hyderabad monuments verified, citations checked, end-to-end demo script documented | Ready to run |

---

## 2. Verified Photo Source Matrix (Wikimedia Commons API)

Every image URL below was retrieved and verified directly from the official Wikimedia Commons API (`commons.wikimedia.org/w/api.php`) on **2026-12-19**. No URLs were guessed; no AI imagery is presented as archival.

| Monument | Year / Range | Badge | Author / Collection | License | Wikimedia Commons File Page |
| --- | --- | --- | --- | --- | --- |
| **Charminar** | `1880` | Authentic Archival Photograph | Lala Deen Dayal | Public domain | `File:The_Char_Minar_gate,_Hyderabad,_in_1880.jpg` |
| **Charminar** | `1887` | Authentic Archival Photograph | Cock, J.K. (Leiden Univ.) | Public domain | `File:Charminar_in_1887.jpg` |
| **Charminar** | `1887` | Authentic Archival Photograph | Cock, J.K. | Public domain | `File:Charminar_and_market_aroud_it_in_1887.jpg` |
| **Charminar** | `2008` | Contemporary Reference Photograph | DidierTais | CC BY-SA 3.0 | `File:Charminar_Hyderabad_1.jpg` |
| **Golconda Fort** | `c. 1880` | Authentic Archival Photograph | Lala Deen Dayal | Public domain | `File:Fateh_Rabben_Gun_Cannon.jpg` |
| **Golconda Fort** | `2012` | Contemporary Reference Photograph | Ani nair12589 | CC BY-SA 3.0 | `File:Golconda_fort_1.jpg` |
| **Golconda Fort** | `2012` | Contemporary Reference Photograph | Karthik Uppaladhadiam | CC BY-SA 3.0 | `File:Golconda_Fort_3.JPG` |
| **Osmania Univ. Arts College** | `2009` | Contemporary Reference Photograph | C.Chandra Kanth Rao | Public domain | `File:Osmania_University_Arts_College_02.jpg` |
| **Osmania Univ. Arts College** | `2015` | Contemporary Reference Photograph | Achalamunigal | CC BY-SA 4.0 | `File:Dome_of_Arts_College,_Osmania_University.jpg` |
| **Osmania Univ. Arts College** | `2022` | Contemporary Reference Photograph | TheAafi | CC BY-SA 4.0 | `File:Arts_College,_Osmania_University.jpg` |
| **Qutb Shahi Tombs** | `2013` | Contemporary Reference Photograph | Vamsi Varma | CC BY-SA 3.0 | `File:Qutb_Shahi_Tombs,_Hyderabad.jpg` |
| **Qutb Shahi Tombs** | `2013` | Contemporary Reference Photograph | Bernard Gagnon | CC BY-SA 3.0 | `File:Tomb_of_Muhammad_Quli_Qutb_Shah.jpg` |
| **Paigah Tombs** | `2016` | Contemporary Reference Photograph | Kotagaunisrinivas | CC BY-SA 4.0 | `File:Paigah_Tombs,_Hyderabad.jpg` |
| **Paigah Tombs** | `2017` | Contemporary Reference Photograph | Ruthvik reddy sankepally | CC BY-SA 4.0 | `File:Paigah_tombs_hyderabad.jpg` |

> **Honest Archival Gaps:** Open-license 1930s–1950s archival prints for Osmania University Arts College, Qutb Shahi Tombs, and Paigah Tombs were not verified during this session. Rather than inventing dates or substituting AI images, those earlier eras are represented via sourced **Timeline Events**.

---

## 3. Sourced Condition & Conservation Basis

| Monument | Status | Key Published Basis |
| --- | --- | --- |
| **Charminar** | `Needs attention` | ASI Hyderabad Circle routine inspections, carbon soot cleaning, lime-plaster repairs, traffic vibration & stucco weathering reports (not labelled collapsing/unsafe). |
| **Golconda Fort** | `Fair` | ASI Hyderabad Circle conservation tenders for wide-joint strengthening, vegetation clearance, and granite stabilization. |
| **Osmania Univ. Arts College** | `Needs attention` | Telangana Today / Deccan Chronicle / South First reporting on faded pink granite, surface stains, prior roof waterproofing for rainwater seepage, and Telangana Heritage Dept CSR chemical cleaning proposal. |
| **Qutb Shahi Tombs** | `Good` | Tripartite MoU (Telangana Dept of Heritage, QQSUDA, AKTC) & Tata Trusts 106-acre restoration + UNESCO Asia-Pacific Award of Distinction for stepwell revival. |
| **Paigah Tombs** | `At risk` | U.S. Ambassadors Fund for Cultural Preservation ($250,000 Jan 2023 grant) & AKTC/media documentation citing broken lime-stucco jali screens, peeling plaster, loosening stucco, and urban encroachment prior to and during restoration. |

---

## 4. Assumptions & Open Questions

1. **Serverpod permitted?** Yes — workspace is pre-configured with Serverpod 4.2.0 (`yget001_server`, `yget001_client`, `yget001_flutter`).
2. **Routing provider:** OSRM public demo server (`router.project-osrm.org`) with backend caching and explicit straight-line fallback. Production requires self-hosted OSRM or openrouteservice/Mapbox with an API key.
3. **Map tiles:** OpenStreetMap-based tiles via `flutter_map` with explicit `User-Agent` and attribution. Production requires a commercial/self-hosted provider (e.g., MapTiler or Stadia Maps dark style).
4. **LLM provider for Footsteps AI:** Optional `ANTHROPIC_API_KEY` environment variable on `yget001_server` calling Anthropic Messages API (`claude-3-5-haiku-latest` or env-configured `AI_MODEL`). When absent, the backend gracefully serves ranked sourced record excerpts so the entire app works deterministically out of the box.
5. **Emergency numbers:** India national numbers (`112`, `100`, `101`, `102`, `108`) included with a prompt to verify locally before public release.
6. **Government data access:** Represented via the role-gated Government Heritage Panel and exportable PDF summary; live agency sync requires an official MoU/API feed.

---

## 5. Continuous Demo Script (Judges Walkthrough)

1. Launch **Footsteps of Time** → watch the 2-second **Charminar** gold skyline splash.
2. Land on **Discover Home** → highlight coarse location, **Daily Time Capsule**, condition badge, and persistent **SOS** button.
3. Open **Charminar** → showcase hero parallax, 4 layer chips (Gold, Parchment, Violet, Cyan), and **Condition Card**.
4. Tap **Time Camera** → toggle **Time Reveal**, adjust overlay opacity, switch to **Side-by-Side**.
5. Open **Past vs Present** → scrub from **1880 (Lala Deen Dayal)** to **2008 reference** with haptic period ticks.
6. Tap a **Story**, inspect **Hidden Details**, and ask the **Time Orb (Footsteps AI)**: *"What changed between 1880 and today?"* → click a gold **Source Chip** to open the **Authenticity Center**.
7. Open **Nearby Help (SOS)** → show backend-cached live hospitals/police/fire stations with OSM attribution & last-updated timestamp, plus quick-dial & WhatsApp/SMS location share.
8. Open **Condition & Report Issue** → submit a sample crack report (shows status trail: *Submitted*).
9. Open the **Government Heritage Panel** side panel → view the incoming citizen report, sourced condition record, **Prevention Measures checklist**, historical comparison timeline, audit log, and **Export PDF**.
