# Changelog - Ucode

## [v1.0.0] - Sprint 0 (Structural Foundation)

### 🚀 Interface & Navigation (Added)
- **Level Path Page:** Visual implementation of the learning path by levels.
- **Bottom Navigation Bar:** Main navigation structure of the application.
- **App Core Widgets:** Development of reusable global components such as AppBar and buttons.

### ⚙️ Backend & Infrastructure (Added)
- **Supabase Setup:** Database configuration and email/password authentication.
- **Architecture Setup:** State management implemented using Flutter Riverpod.

---

## [v2.0.0] - Sprint 1 (2026-04-20)

### 🚀 New Features (Added)
- **Authentication System:** Full implementation of Login and Register logic integrated with Supabase Auth.
- **Welcome Screen:** Styled Welcome Page interface with gradients and brand assets.
- **Language Selection:** New onboarding flow allowing users to choose between Python, C++, and HTML.
- **Exercises Screen:** Creation of UI for practical exercises (multiple choice or true or false).
- **Level Completed Logic** Added logic for UI and database update when finishing a level and unlock the next.

### 🛠️ Technical Improvements (Changed)
- **ID Migration:** Replacement of hardcoded IDs with dynamic `userId` retrieval via Supabase `currentUser`.
- **Componentization:** Creation of reusable widgets such as `LanguageButton` and `CustomButton` for visual consistency.

### 🐛 Known Issues / Bugs (Fixed/Known Issues)
- **Navigation Bug:** Page stacking issue identified (incorrect use of `pushNamed`). To be fixed in the next Sprint using `pushReplacement`.
- **Progress Persistence:** User progress across different languages shows synchronization issues.
- **Gamification:** Theory pages and lives system postponed to Sprint 2 due to implementation delays.

### 📦 Documentation
- Updated the domain model.
