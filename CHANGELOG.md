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
- **Gamification:** Theory pages and lives system postponed to Sprint 2 due to implementation delays.

### 📦 Documentation
- Updated the domain model.

---
## [v3.0.0] - Sprint 2 (2026-05-11)

### 🚀 New Features (Added)
- **Avatar Choice:** New page of a predefined set of avatars to personalize their profile.
- **Current Language Change:** Added a button on the main page that allows users to switch their learning language at any time without progress loss.
- **Progress Indicators:** Implementation of progress bar widgets on both the exercises and profile pages to track level and language completion.
- **Cache Support:** Added data caching, allowing users to view their saved progress even without an internet connection.
- **Log Out Option** Added log out button to make the user able to log out of it's account
  
### 🛠️ Technical Improvements (Changed)
- **Avatar System Refinement:** Removal of the hardcoded predefined avatar in favor of a dynamic selection system.
- **Session Persistence:** Implemented logic to ensure the user's login persists across app restarts.
- **Progress Continuity:** Data architecture update to ensure learning progress is maintained when switching between different languages.
- **User Identity Display:** The profile now dynamically retrieves and displays the user's name and email from the database.

### 🐛 Known Issues / Bugs (Fixed/Known Issues)
- **Visual Initialization Glitch:** The navigation bar is rendering prematurely before data fetching is completed.
- **Lives do not restore between levels:** The application fails to reset the user's life count when transitioning to a new level.

### 📦 Documentation
- Updated the domain model.
