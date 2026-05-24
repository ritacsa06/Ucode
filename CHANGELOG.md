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

## [v4.0.0] - Sprint 3 (2026-05-26)

### 🚀 New Features (Added)
- **Badge System & Profile Integration:** Added backend logic for achievements and a dedicated section on the profile page to display all earned badges.
- **Settings Page:** Introduced a new configuration interface allowing users to personalize their accounts by updating their bio, age, and other profile details.
- **Progress Indicators:** Implementation of progress bar widgets on both the exercises and profile pages to track level and language completion.
- **Language-Specific Rankings:** Implemented a leaderboard screen showing the top 5 users filtered dynamically by programming language.
- **Congratulations Page:** Added a dynamic completion screen at the end of each level that displays the gained experience (XP) and announces any newly unlocked badges.
  
### 🛠️ Technical Improvements (Changed)
- **Loading State Experience:** Replaced the layout priority initialization with an animated dots sequence to provide better visual feedback while background data is loading.

- **Level Completion & Reward Flow:** Implemented dynamic state-checking at the end of each level to calculate experience points (XP) and query unlocked badges before rendering the congratulations screen.

- **Failsafe Gameplay Redirection:** Rebuilt the game-over lifecycle to actively intercept the zero-lives state and seamlessly route the user to a fallback interface with homepage or theory review navigation.


### 🐛 Known Issues / Bugs (Fixed/Known Issues)
- **Visual Initialization Glitch:** Resolved the premature rendering of the navigation bar on launch by implementing a smooth loading dots animation sequence.
- **Progression Life Reset:** Fixed lifecycle triggers during level transitions to ensure the user's heart counter properly restores to full capacity (3) upon entering a new.
- **Registration Flow Block:** Cleared a validation state glitch on the language selection screen that previously prevented new users from completing the onboarding setup.
- **Zero-Lives Soft-Lock Handling:** Fixed the empty screen crash when a user ran out of lives by introducing a dedicated fallback widget offering redirections to theory review or the homepage.
- **Settings Data Persistence:** Fixed a validation bug in the settings page that rejected profile updates unless every single input field (such as bio, age, etc.) was filled out.

### 📦 Documentation
- Updated the domain model.

