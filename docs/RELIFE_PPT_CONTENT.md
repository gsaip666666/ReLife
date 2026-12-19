# RELIFE — Presentation Content & Slide Guide (PPT Document)

> **Project Title:** **RELIFE — Smart Electronics Component Recovery and Reuse Platform**  
> **Tech Stack:** Flutter · Dart · Serverpod 4.2 · PostgreSQL  
> **Prepared for:** Project Evaluation & Technical Presentation

---

## Slide 1: Title Slide

- **Title:** **RELIFE**
- **Subtitle:** *A Smart Electronics Component Recovery, Technical Compatibility Matching, and Local Reuse Platform*
- **Tagline:** *Give Functional Electronics a Second Life — Safely, Locally, and Intelligently.*
- **Visual Direction:** Clean white & peacock-blue palette (`#0B6B7C` peacock blue, `#0F2937` deep navy) with the RELIFE infinity-circuit logo and studio shots of DDR4 RAM, 12V SMPS, and 120mm PWM cooling fans.

---

## Slide 2: The Problem Statement

### Why Functional Electronic Components Become E-Waste
1. **Invisible Value in Unused Parts:** Students, makers, repair shops, and labs routinely discard working RAM sticks, laptop chargers, 12V/24V power supplies, cooling fans, batteries, displays, and microcontrollers simply because they upgraded or decommissioned a device.
2. **Hard to Verify Technical Compatibility:** Unlike generic secondhand items, electronic parts require **exact electrical and physical compatibility** (voltage, polarity, current/wattage headroom, DDR generation, connector pinout, mounting size). Guessing causes damaged hardware or electrical hazards.
3. **Fragmented Local Discovery:** People who need a single 12V 3A barrel adapter or an 8 GB DDR4 SO-DIMM module cannot easily locate someone 1–5 km away who already has a tested spare sitting in a drawer.
4. **Lack of Trust & Privacy in Peer-to-Peer Reuse:** Informal groups (chat groups, classifieds) mix unrelated junk, expose personal phone numbers publicly, and provide no verified exchange history or moderation.

> **Core Problem Summary:** Reusable electronic components end up as avoidable e-waste because users lack a dedicated platform that combines **structured technical specifications**, **electrical compatibility verification**, **location-aware discovery**, and **trusted peer-to-peer handoffs**.

---

## Slide 3: Our Solution — RELIFE

**RELIFE** is a full-stack mobile and web platform built exclusively in **Flutter, Dart, Serverpod, and PostgreSQL** that transforms unused electronic parts into locally discoverable, technically matched resources.

### Core Capabilities
- **Electronics-Only Taxonomy (10 Strict Categories):** Memory & Storage, Chargers & Adapters, Power Supplies, Batteries, Cooling Components, Circuit Boards & Controllers, Cables & Connectors, Displays & Peripherals, Sensors & Electronic Modules, and Other Electronic Components.
- **Structured Technical Specs & Dynamic Filters:** Every category collects and filters by real electrical/physical parameters (e.g., Output Voltage, Current, Wattage, Polarity, Connector Type, DDR Generation, Frequency, Fan Size, Battery Chemistry).
- **Intelligent Electrical Compatibility Matching:** Evaluates candidate listings against user requirements and classifies them transparently as **Exact Match**, **Potentially Compatible**, or **Not Compatible** — blocking electrically unsafe matches (e.g., voltage or polarity mismatches) from ever appearing as exact matches.
- **Camera Scan & Persistent Photo Storage:** Users capture or upload component photos, extract label specs (e.g., *"19V 3.42A 65W USB-C"*), review/edit details, and publish with persistent image storage.
- **Transparent INR Pricing & 7-Way Backend Sorting:** Supports Free, Fixed (INR), and Negotiable (INR) listings with backend pagination and sorting (Best Compatibility, Nearest, Lowest/Highest Price, Free First, Highest Rated, Newest).
- **Trusted Connections & Honest Reputation:** Contact details stay private until a provider accepts a connection request; both parties confirm exchange completion before verified 1–5 star ratings unlock.

---

## Slide 4: How We Approached Solving It

### Phased Engineering Methodology
1. **Phase 1 — Domain-First Architecture & UI Prototyping:**
   - Started by designing clean, decoupled Dart service interfaces separating Flutter UI and state management from data persistence.
   - Validated the core user journey (*Capture → List → Discover Nearby → Match → Connect*) early with rapid iteration.
2. **Phase 2 — Full-Stack Serverpod + PostgreSQL Engineering:**
   - Generated a production-structured **Serverpod 4.2** backend (`relife_backend_server`) and strongly-typed Dart RPC client (`relife_backend_client`).
   - Modeled **12 normalized PostgreSQL tables** with unique indexes, transactional writes, and strict server-side validation.
   - Replaced all prototype mocks and non-electronics categories with real PostgreSQL queries, persistent `DatabaseCloudStorage` for component photos, and real electrical compatibility logic.
3. **Phase 3 — Trust, Security & End-to-End Verification:**
   - Implemented salted iterated HMAC-SHA256 password hashing (20,000 rounds), session tokens, email/phone OTP verification (strictly distinguished from identity verification), dual-party exchange confirmation, duplicate-review prevention, blocking, and role-based admin moderation.
   - Verified every workflow via automated **PostgreSQL integration tests** and **Flutter widget/unit tests**.

---

## Slide 5: Technology Stack

| Layer | Technology | Role in RELIFE |
| :--- | :--- | :--- |
| **Mobile & Web Frontend** | **Flutter 3.50 & Dart 3.14** | Cross-platform UI (Android, iOS, Web) using Material 3, white & peacock-blue theme, `ChangeNotifier` + `InheritedNotifier` state management |
| **Backend Framework** | **Serverpod 4.2 (Dart)** | Type-safe RPC endpoints (`Auth`, `Listing`, `Connection`, `Trust`), code-generated ORM, migrations, and unified Dart language across stack |
| **Database** | **PostgreSQL** | Persistent relational storage across 12 normalized tables with unique constraints, indexes, and ACID transactions |
| **Image Storage** | **Serverpod Cloud Storage (`DatabaseCloudStorage`)** | Persistent storage and retrieval of uploaded component photographs (plug-and-play switchable to S3/GCS in cloud deployment) |
| **Location & Camera** | **`geolocator` & `image_picker`** | Device GPS with Haversine distance calculations, adjustable radius filtering, manual locality fallback, and camera/gallery upload |
| **Security & Auth** | **Salted HMAC-SHA256 + Session Tokens + OTP** | Server-only credential tables, constant-time hash verification, contact OTP verification, ownership checks, and `user`/`admin` RBAC |

> **Key Architectural Advantage:** **Single-language full-stack Dart** — frontend models, RPC contracts, compatibility rules, and backend logic share consistent typing with zero serialization drift.

---

## Slide 6: System Architecture Diagram

```mermaid
flowchart LR
  subgraph Client["Flutter App (Android / iOS / Web)"]
    UI["7 Screens: Home, Discover, Scan, Post, Detail, Connect, Profile"]
    State["AppState (ChangeNotifier + AppScope)"]
    Device["Device Services (GPS Geolocator + Camera ImagePicker)"]
    Gateway["ServerpodBackendGateway (relife_backend_client)"]
    UI --> State
    State --> Device
    State --> Gateway
  end

  subgraph Server["Serverpod 4.2 Backend (Dart)"]
    AuthEP["AuthEndpoint (Register, SignIn, OTP, Profile)"]
    ListEP["ListingEndpoint (CRUD, Search, Sort, Scan, Photos)"]
    ConnEP["ConnectionEndpoint (Requests, Chat, Dual-Confirm)"]
    TrustEP["TrustEndpoint (Reviews, Reports, Block, Admin)"]
    MatchEng["CompatibilityEngine (Electrical & Spec Validation)"]
    Sec["SecurityHelper (PBKDF2-HMAC, Sessions, RBAC)"]
    AuthEP --> Sec
    ListEP --> MatchEng
    ListEP --> Sec
    ConnEP --> Sec
    TrustEP --> Sec
  end

  subgraph Data["Persistence Layer"]
    PG[("PostgreSQL (12 Normalized Tables)")]
    Storage[("Serverpod Cloud Storage (Component Photos)")]
  end

  Gateway <--> AuthEP
  Gateway <--> ListEP
  Gateway <--> ConnEP
  Gateway <--> TrustEP
  AuthEP --> PG
  ListEP --> PG
  ListEP --> Storage
  ConnEP --> PG
  TrustEP --> PG
```

---

## Slide 7: Database Schema Overview (PostgreSQL)

```mermaid
erDiagram
  RELIFE_USER ||--o{ USER_VERIFICATION : verifies
  RELIFE_USER ||--o{ USER_SESSION : authenticates
  RELIFE_USER ||--o{ COMPONENT_LISTING : owns
  ELECTRONICS_CATEGORY ||--o{ COMPONENT_LISTING : categorizes
  COMPONENT_LISTING ||--o{ COMPONENT_SPEC : has_specs
  COMPONENT_LISTING ||--o{ COMPONENT_PHOTO : has_photos
  COMPONENT_LISTING ||--o{ CONNECTION_REQUEST : receives
  CONNECTION_REQUEST ||--o{ CONNECTION_MESSAGE : contains
  CONNECTION_REQUEST ||--o{ PROVIDER_REVIEW : unlocks
  RELIFE_USER ||--o{ MODERATION_REPORT : submits
  RELIFE_USER ||--o{ BLOCKED_USER : blocks
```

- **Privacy & Integrity Constraints:**
  - `relife_user`, `user_verification`, and `user_session` are marked `serverOnly: true` — password hashes, salts, and private contacts are never serialized to public API responses.
  - `provider_review` enforces a **unique composite index `(connectionId, reviewerId)`** in PostgreSQL to guarantee one verified review per participant per completed exchange.
  - `blocked_user` enforces bidirectional filtering across search, listing detail, and connection requests.

---

## Slide 8: End-to-End Application & Connection Workflow

### A. User Discovery & Compatibility Matching Flow
```mermaid
flowchart TD
  A["User Opens Home or Discover"] --> B["Select Electronics Category (1 of 10)"]
  B --> C["Apply Dynamic Category Specs + INR Price + Radius"]
  C --> D["Serverpod Queries PostgreSQL (Excludes Blocked/Inactive)"]
  D --> E["CompatibilityEngine Validates Voltage, Polarity, Current, DDR, Connector"]
  E --> F{"Electrically Safe?"}
  F -- "No (Mismatch)" --> G["Classified: Not Compatible (Score Capped)"]
  F -- "Yes + All Specs Match" --> H["Classified: Exact Match (Real Weighted %)"]
  F -- "Yes + Minor Variance" --> I["Classified: Potentially Compatible"]
  H --> J["7-Way Backend Sort & Paginated Results"]
  I --> J
  G --> J
```

### B. Secure Connection, Exchange & Verified Rating Flow
```mermaid
sequenceDiagram
  actor Requester
  participant Serverpod as Serverpod + PostgreSQL
  actor Provider

  Requester->>Serverpod: Send Connection Request (Pickup Window + Message)
  Serverpod-->>Requester: Status = PENDING (Provider contact hidden)
  Serverpod-->>Provider: Appears in Incoming Requests tab

  Provider->>Serverpod: Accept Request
  Serverpod-->>Provider: Status = ACCEPTED (Listing = PENDING)
  Serverpod-->>Requester: Authorized Contact Unlocked + Live Chat Enabled

  Requester->>Serverpod: Confirm Exchange Complete
  Serverpod-->>Requester: Waiting for Provider confirmation
  Provider->>Serverpod: Confirm Exchange Complete
  Serverpod-->>Provider: Status = COMPLETED (Listing = COMPLETED, Exchanges +1)

  Requester->>Serverpod: Submit 1-5 Star Review + Feedback
  Serverpod-->>Provider: Recalculates Real Average Rating & Review Count
```

---

## Slide 9: Where the Project Stands Now (Current Status)

### Completed & Verified Live
| Area | Current Status | Verification |
| :--- | :--- | :--- |
| **Flutter Frontend (7 Core Screens)** | Complete in white & peacock-blue UI with studio electronics images & responsive layouts | `flutter analyze` (0 errors, 0 warnings) & **7/7 Flutter tests passing** |
| **Electronics-Only System & Dynamic Filters** | Strictly 10 electronics categories with structured per-category spec schemas | Verified in unit tests & backend validation (rejects non-electronics) |
| **Serverpod 4.2 + PostgreSQL Backend** | Running live on port `8082` with embedded PostgreSQL on port `8090` & applied SQL migrations | Full 10-stage **PostgreSQL integration test passing** |
| **Electrical Compatibility Engine** | Validates voltage, polarity, current, wattage, DDR, fan size, chemistry, and connectors | Tested against exact match (12V 3A) vs incompatible (19V) cases |
| **INR Pricing, Filtering & 7-Way Sorting** | Free, Fixed INR, Negotiable INR + min/max price + 7 backend sort modes + pagination | Verified in backend search endpoint & live UI |
| **Trust, Verification & Moderation** | Salted auth, OTP contact verification, dual-party completion, verified reviews, report/block, admin queue | Verified end-to-end with RBAC & DB uniqueness constraints |
| **Live Deployment (Local Full-Stack)** | Web app live at `http://localhost:8080` connected to live Serverpod API at `http://localhost:8082` | Verified `200 OK` + CORS + live PostgreSQL category/listing responses |

---

## Slide 10: Key Advantages & Real-World Impact

### Technical & Platform Advantages
1. **Electrical Safety First:** Unlike generic marketplaces, RELIFE prevents dangerous electrical mismatches (wrong voltage, reversed polarity, insufficient amperage) from ever being flagged as exact matches.
2. **Zero Fake Trust Signals:** Every rating, review, and exchange count is computed strictly from completed PostgreSQL exchanges; contact verification is transparently separated from identity verification.
3. **Privacy-Preserving Exchanges:** Personal emails, phone numbers, and exact addresses are never exposed publicly — contact info unlocks only after an authorized connection is accepted.
4. **Unified Dart Full-Stack Architecture:** Sharing Dart across Flutter and Serverpod eliminates language-switching friction and guarantees compile-time type safety between client and server.
5. **High Circular-Economy Impact:** Directly reduces electronic waste in colleges, repair clinics, maker spaces, and households while lowering hardware prototyping costs for students and builders.

---

## Slide 11: Planned Future Improvements & Roadmap

1. **AI / Computer-Vision Component Recognition:** Upgrade the `Scan` pipeline with an on-device or server-side vision/OCR model to automatically read SMD markings, power brick labels, and RAM sticker specs directly from camera frames.
2. **Real-Time WebSocket Messaging & Push Notifications:** Upgrade connection chat from on-demand refresh to Serverpod streaming endpoints (`Session.messages`) + push alerts for incoming requests.
3. **Cloud Production Deployment:** Deploy Serverpod to Serverpod Cloud / AWS / GCP with managed PostgreSQL, S3 object storage for photos, HTTPS/TLS, and SMTP/SMS providers for live email/phone OTP delivery.
4. **Formal Identity Verification Workflow:** Integrate government/institutional ID verification (e.g., college/lab verification) backed by the existing `isIdentityVerified` field and admin approval workflow.
5. **Interactive Map & Campus/Repair-Hub Drop-Off Points:** Add map clustering and verified campus/repair-clinic drop-off lockers for safer, contactless component handoffs.
6. **Datasheet & Pinout Lookup Integration:** Link matched circuit boards, sensors, and power modules directly to pinout diagrams and technical datasheets.

---

## Slide 12: Conclusion

- **What RELIFE Achieves:** RELIFE bridges the gap between **unused functional electronics** and **people who need exact, compatible components nearby** — replacing guesswork and e-waste with structured engineering data and community trust.
- **Proven Full-Stack Execution:** Rather than stopping at static screens, RELIFE is a working end-to-end **Flutter + Serverpod + PostgreSQL** platform with real authentication, persistent storage, electrical compatibility validation, dual-party exchange tracking, and verified provider ratings.
- **Vision Forward:** By making local electronics recovery as easy, safe, and reliable as buying new components, RELIFE empowers students, engineers, and repair communities to build sustainably and cut preventable e-waste.

---

### Suggested Live Demo Script (3 Minutes During PPT Q&A)
1. **Sign In / Register (`AuthScreen`):** Show real PostgreSQL auth and explain contact vs. identity verification.
2. **Home & Discover (`DiscoverScreen`):** Show the 10 electronics categories, open **Filters** on *Chargers & Adapters* or *Memory & Storage* to show dynamic technical fields, and demonstrate INR price sorting.
3. **Electrical Matching Demo:** Post a request for a **12V 2.5A** charger → show how a **12V 3A** adapter scores as **Exact Match** while a **19V** charger is flagged **Not Compatible**.
4. **Scan & Post (`ScanScreen` → `CreateListingScreen`):** Type *"65W 20V 3.25A USB-C charger"*, click **Identify**, review auto-filled specs, and publish to PostgreSQL.
5. **Connect → Complete → Rate:** Show sending a request, accepting from the provider account (unlocking authorized contact info), confirming completion on both sides, and leaving a verified 5-star review.
