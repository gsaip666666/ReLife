# RELIFE — Smart Electronics Component Recovery & Reuse Platform

RELIFE is a full-stack electronics component discovery, technical compatibility matching, and trusted local exchange platform built exclusively with **Flutter, Dart, Serverpod 4.2, and PostgreSQL**.

## Architecture

- **Frontend (`lib/`)**: Flutter & Dart application with a white and peacock-blue visual identity (`#0B6B7C` peacock blue, `#0F2937` deep navy, `#16A3BA` cyan accents, crisp white surfaces).
  - **Home** (`DashboardScreen`): Welcome banner, search, camera scan CTA, 10 electronics categories, quick Offer/Request actions, nearby & recent listings.
  - **Discover** (`DiscoverScreen`): Live backend search, electronics-only categories, dynamic category-specific technical spec filters, INR price filters, 7-way backend sorting, adjustable distance radius, compatibility verdicts (`Exact Match`, `Potentially Compatible`, `Not Compatible`), pagination, and `Scan a component` CTA.
  - **Scan** (`ScanScreen`): Camera & gallery upload to persistent Serverpod storage + label/part-number spec extractor with user review before publishing.
  - **Post** (`CreateListingScreen`): Offering or Looking For listings with persistent photo uploads, dynamic structured technical specs, Free / Fixed INR / Negotiable INR pricing, condition, quantity, and location.
  - **Component Details** (`ComponentDetailScreen`): Persistent photos, structured specs table, electrical compatibility breakdown, INR pricing, honest provider verification & rating card, Connect request sheet, and Report/Block actions.
  - **Connect** (`ConnectionsScreen`, `ConnectionChatScreen`): Incoming, Sent, and Accepted/History tabs, provider accept/reject, authorized contact sharing only after acceptance, messaging, dual-party exchange completion confirmation, and post-completion verified 1–5 star ratings.
  - **Profile** (`ProfileScreen`, `ProviderPublicProfileScreen`): Contact OTP verification (distinct from identity verification), real average rating & review history, active listings, blocked users, and role-based Admin Moderation queue.
- **Backend (`relife_backend/relife_backend_server/`)**: Serverpod 4.2.0 Dart server connected to PostgreSQL (`relife_user`, `user_verification`, `user_session`, `electronics_category`, `component_listing`, `component_spec`, `component_photo`, `connection_request`, `connection_message`, `provider_review`, `moderation_report`, `blocked_user`) + persistent `DatabaseCloudStorage('public')` for component photographs.
- **Generated Client (`relife_backend/relife_backend_client/`)**: Strongly typed Dart RPC client consumed directly by Flutter via `ServerpodBackendGateway`.

## Running Locally

### 1. Start the Serverpod Backend + Embedded PostgreSQL (Port `8082`)
```powershell
cd c:\Users\Sai\Downloads\relife\relife_backend\relife_backend_server
dart bin/main.dart --apply-migrations
```

### 2. Run Backend PostgreSQL Integration Tests
```powershell
cd c:\Users\Sai\Downloads\relife\relife_backend\relife_backend_server
dart test -r expanded
```

### 3. Run Flutter Unit & Widget Tests
```powershell
cd c:\Users\Sai\Downloads\relife
flutter test -r expanded
```

### 4. Build & Serve Flutter Web (`http://localhost:8080`)
```powershell
cd c:\Users\Sai\Downloads\relife
flutter build web --release --no-web-resources-cdn
```
Serve `build/web` on `http://localhost:8080` (API runs on `http://localhost:8082`).

### Seeded Test Accounts (PostgreSQL)
- Standard Users: `maya@relife.in` / `Relife@123`, `rohan@relife.in` / `Relife@123`, `kabir@relife.in` / `Relife@123`
- Admin Account: `admin@relife.in` / `Admin@123`
- All accounts start with honest `0.0` ratings, `0` reviews, and `isIdentityVerified: false` until earned through real completed exchanges and verification.
