# Footsteps of Time — Ideology & Product Philosophy

> *Hackathon Problem ET-03: Hidden in Plain Sight*  
> **Tagline:** *Every Place Has a Past. Follow the Footsteps of Time.*

---

## 1. Why Footsteps of Time Exists

Cities forget slowly. A stone gateway becomes a traffic roundabout. A royal necropolis disappears behind apartment walls. A 19th-century photograph sits locked in a digital archive while thousands walk past the same arch every afternoon without knowing what once stood there—or that the lime stucco above them is quietly flaking away.

**Footsteps of Time** turns real places into layered historical discovery experiences while giving citizens and government heritage departments a **shared, trustworthy view** of which monuments are safe, needing attention, or at risk.

### Two Centres of Gravity

- **Emotional Centre:** The **Time Camera** reveal and the **oldest-to-newest photo comparison**—standing in front of Charminar today and sliding effortlessly back to Lala Deen Dayal's 1880 albumen print.
- **Civic Centre:** The **Government Heritage Panel** (adaptive slide-over / persistent side panel) and the **Emergency & Nearby Help** safety layer—bridging citizen wonder with accountable preservation and safe exploration.

---

## 2. The Core Loop

```
Discover → Navigate → Reveal → Explore → Protect → Remember → Contribute
```

1. **Discover** heritage sites, hidden details, and lesser-known unmarked areas around you.
2. **Navigate** using real-time location, routes, and an always-reachable emergency safety layer.
3. **Reveal** the past with Time Camera overlays and honest oldest-to-newest timelines.
4. **Explore** four distinct layers per monument: **TIME**, **STORIES**, **MEMORIES**, and **HIDDEN DETAILS**.
5. **Protect** by checking sourced monument condition records, following conservation advisories, and reporting visible damage.
6. **Remember** by saving collections, walking curated journeys, and asking **Footsteps AI** grounded questions.
7. **Contribute** moderated community memories and newly marked lesser-known places for future generations.

---

## 3. What Actually Differentiates Us

We do **not** pretend that putting an old photograph on top of a camera feed is a brand-new invention. Footsteps of Time differentiates through:

1. **Four-Layer Place Architecture** — TIME (gold), STORIES (parchment), MEMORIES (violet), HIDDEN DETAILS (cyan).
2. **Honest Temporal Comparison** — real dated photographs with source explanations instead of spectacle filters.
3. **Total Provenance** — every image, narrative, condition status, and prevention checklist item carries its source, author/department, date, license, and verification status.
4. **Preservation Accountability** — sourced condition records, visitor "What you can do" rules, citizen damage reports with status trails, and an audit-logged Authority side panel.
5. **Deterministic Civic Safety** — real cached OpenStreetMap emergency facilities (hospitals, clinics, pharmacies, police, fire stations) queried by the backend, never AI-generated.
6. **Grounded Heritage AI (Time Guide)** — answers *only* from approved, published server records, cites clickable source chips, defends against prompt injection from community content, and cleanly says *"I don't have a sourced answer for that"* when records fall short.

---

## 4. Non-Negotiable Authenticity Manifesto

Trust is fragile in heritage tech. One fabricated year or mislabelled AI image invalidates the whole archive.

### Asset Badges (every image carries exactly one)
- `Authentic Archival Photograph`
- `Contemporary Reference Photograph`
- `Historical Illustration`
- `Digital Reconstruction`
- `AI-Generated Illustration`
- `Community Photograph`

### Content Verification Labels (every record carries one)
- `Verified Historical Record`
- `Editorial Story`
- `Community Memory`
- `Personal Recollection`
- `Unknown / Unverified`

### Hard Rules
1. Never present AI or reconstructed imagery as archival photography.
2. Never present unmoderated community memories or pins as verified fact.
3. Never invent dates, people, events, photographs, condition ratings, or official government statements. If a period has no verified open-license photograph, document the gap honestly instead of filling it with synthetic imagery.
4. Never claim automatic landmark recognition, spatial AR tracking, or computer-vision damage detection unless genuinely implemented and verified.
5. Never claim a monument is collapsing or unsafe unless a cited official or published source says so. Condition status defaults to **Unknown** when unsourced.
6. **Footsteps AI** is never used for emergency advice, structural-safety verdicts, or legal guidance.

---

## 5. Design Philosophy: Cinematic Glass

The photographs are the hero—never the UI chrome.

- Deep midnight substrates (`#0B0B14`, `#101525`, `#171827`) keep archival monochrome and warm heritage photography untouched and luminous.
- Glassmorphism and glossy specular highlights are used with strict restraint: thin 1 px inner borders, soft top-left sheen, and at most **3 active `BackdropFilter` blur layers per screen** for mid-range Android performance.
- **Rescue Red (`#EF4444`)** is reserved exclusively for Emergency / SOS UI.
- **Reduce Effects** and system **Reduce Motion** are first-class accessibility features, not afterthoughts.

---

## 6. Civic Impact & Long-Term Vision

In Phase 1 (Hyderabad Hackathon Pilot), Footsteps of Time demonstrates five iconic and vulnerable monuments—**Charminar**, **Golconda Fort**, **Osmania University Arts College**, **Qutb Shahi Tombs**, and the lesser-known **Paigah Tombs**. Long-term, the same provenance-first architecture can partner directly with ASI circles, State Archaeology & Heritage departments, INTACH chapters, and university history departments across India.
