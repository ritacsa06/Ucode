# _Ucode_ Development Report

Welcome to the documentation pages of _Ucode_!

This Software Development Report, tailored for LEIC-ES-2025-26, provides comprehensive details about _Ucode_, from high-level vision to low-level implementation decisions. It’s organised by the following activities. 

<div align="center">
    <img src="assets/icon/AppIcon.png" alt="App Icon" width="200">
    <p>
        <i>Ucode</i>
    </p>
</div>

* [Business modeling](#Business-Modelling) 
  * [Product Vision](#Product-Vision)
  * [Features and Assumptions](#Features-and-Assumptions)
  * [Elevator Pitch](#Elevator-pitch)
* [Requirements](#Requirements)
  * [User stories](#User-stories)
  * [Domain model](#Domain-model)
* [Architecture and Design](#Architecture-And-Design)
  * [Logical architecture](#Logical-Architecture)
  * [Physical architecture](#Physical-Architecture)
  * [Vertical prototype](#Vertical-Prototype)
* [Setup Development Environment](#setup-development-environment)
* [Testing](#testing)
* [AI collaboration](#ai-collabotration)
* [Development Process](#development-process)
    * [Definition of Ready (DoR)](#definition-of-ready)     
* [Project management](#Project-Management)
  * [Sprint 0](#Sprint-0)
  * [Sprint 1](#Sprint-1)
  * [Sprint 2](#Sprint-2)
  * [Sprint 3](#Sprint-3)
  * [Final Release](#Final-Release)

Contributions are expected to be made exclusively by the initial team, but we may open them to the community, after the course, in all areas and topics: requirements, technologies, development, experimentation, testing, etc.

Please contact us!

Thank you!

* Dário Amaral, dgamaral2006@gmail.com
* Gonçalo Pinto, goncalo.luis.pinto@gmail.com
* Nuno Carvalho, nunojpc10@gmail.com
* Rita Alves, ritacsa06@gmail.com
* Tiago Rocha, tiago.alves.rocha1223@gmail.com

---
## Business Modelling

Business modeling in software development involves defining the product's vision, understanding market needs, aligning features with user expectations, and setting the groundwork for strategic planning and execution.

### Product Vision
For children and educators who believe quality education should know no borders, **Ucode** is a gamified learning application that makes computational thinking genuinely accessible to everyone — one level at a time. 

While our Sprint 0 vision started as a conceptual framework, the final release materializes this goal into a robust, multi-language ecosystem. Unlike traditional, rigid programming resources, Ucode meets young learners where they are. By leveraging a dynamic PostgreSQL `JSONB` architecture, we built a highly flexible content delivery system capable of rendering evolving exercise types seamlessly. With an intuitive, snake-path progression, real-time reactive state management (Riverpod), and automated badge rewards, Ucode successfully turns complex computational concepts into an engaging, lightweight mobile experience that empowers the next generation of problem-solvers.

## Requirements Validation & Feedback Loop

To validate the final product against our target audience's real needs, we conducted **3 live product demonstrations** with potential users (students and tech educators). Their hands-on experience with the final Android APK provided crucial insights, allowing us to refine our Product Backlog (PBL) for future development cycles.

### 📊 Feedback Summary & Actions Taken
Based on the users' interactions, we identified areas of friction and high-value opportunities, translating them directly into new **Product Backlog Items (PBIs)**:

| User Type | Feedback Received | Action Taken / Impact on PBL |
| :--- | :--- | :--- |
| **Student** (12 yo) | *"I loved getting the C++ beginner badge, but when I failed an exercise, I wanted to see the correct answer right away to learn."* | 🆕 **Added PBI:** "As a user, I want an instant review breakdown of incorrect answers." (High Priority in Icebox). |
| **Educator** | *"The snake path is highly engaging for kids. However, for classroom use, a teacher dashboard would make this a killer app."* | 🆕 **Added PBI:** "As an educator, I want a classroom dashboard to track group metrics." (Added to Future Scope). |
| **Student** (15 yo) | *"Reaching Level 10 was cool, but there should be a grand finale celebration sound or animation when the language is 100% completed."* | 🔄 **Reordered Backlog:** Moved visual juice and audio effects feedback to the top of the next minor release backlog. |

### 🔍 Traceability in PBL
All refinements, new user stories, and re-prioritizations resulting from this final validation cycle have been logged into our project management board under the **"Future Scope / Icebox"** pipeline, ensuring the product's evolutionary lifecycle is fully documented.

### Features and Assumptions

#### Features 
 **Theoretical content** – For each topic covered, the user will find an explanation accompanied by examples such as code snippets, animations, and videos.

**Practical content** – After viewing the theoretical explanation, the user will have a set of exercises to complete in order to consolidate and apply the learning. These exercises may take different forms (fill-in-the-blank, true or false, multiple choice, matching, or short code snippets to write).

**Progress bar** – As the user completes lessons, the percentage of completed lessons will be displayed along with a progress bar.

**Flashcards** – After completing each lesson, the user can review flashcards covering the theoretical content addressed in that lesson.

**Individual profile** – Each user will have a customizable profile containing all the information related to their account.

**Avatar as profile picture** – The user can choose one of the avatars provided by the app as their profile image within the application.

**Life system** – To prevent cheating and optimize learning, the user “loses the round” if they answer 3 questions incorrectly, forcing them to repeat the entire content of that level.

**National / global leaderboard** – A national/global ranking based on weekly challenges, where users with the best answers can progressively move up the leaderboard.


#### Assumptions 

**Android Support** - The app requires Android 7.0 or higher. Devices running earlier versions are not supported. 

**IOS Support** - The app requires iOS 14.0 or higher. Devices running earlier versions are not supported.

**Keyborad dependecy** - Some exercises rely on the device's system keyboard for text input. Exercise behavior may vary depending on the keyboard installed on the user's device.

**Target Audience** - Ucode is designed for children aged 10–14 with no prior programming experience. Educators can also use the app as a facilitation tool, guiding students through the content and incorporating it into their teaching practice.



### Elevator Pitch
Ucode is an app that teaches children the basics of programming — because millions of kids grow up without access to quality coding education, not for lack of ability, but lack of the right tools. Through progressive, game-inspired levels, children aged 10–14 take their first real steps into coding at their own pace, while educators gain a powerful facilitator to bring computational thinking into the classroom. They can choose their language, track progress on a personal profile, and compete on a leaderboard — not to fuel rivalry, but to spark the drive to keep improving. With a lives system that adds just the right amount of stakes, Ucode turns learning the languages of the future into a daily habit.

## Requirements

### User Stories

- As a child learning programming, I want to earn medals and a final trophy by completing levels and languages so that I feel motivated and rewarded for my effort in studying.
- As a competitive child, I want to see my position in national and global rankings so that I can compare my progress with others and strive to reach the top.
- As a beginner programmer with no prior experience (registered user),I want access to levels featuring theoretical explanations followed by practical exercises so that I can learn programming gradually, at my own pace, building a solid theoretical foundation alongside hands-on practice.
- As a new or registered user, I want to be able to select a programming language from a dedicated screen and switch it whenever I want, so that the application shows me a personalized learning path and I have full control over my learning journey.
- As a beginner student, I want to take an interactive lesson with practical exercises so that I can learn a programming language step-by-step.
- As a beginner student, I want to complete an interactive lesson with practical exercises so that I can learn a programming language step-by-step.
- As an app user, I want to track my progress and levels achieved so that I can stay motivated and understand my evolution.
- As a child user of the application, I want to choose a predefined avatar as my profile picture so that I can personalize my account and feel represented and included.
- As a child user of the application, I want to be able to review flashcards about the content of lessons I have already completed so that I can recall the concepts previously covered and study them later.
- As a child using the programming app, I want to have X lives per practice session and lose them when I make a mistake,so that I feel a real challenge without getting discouraged by missing something I'm not expected to know yet, allowing me to learn through the process.
- As a registered app user, I want to access my profile to see my progress, achievements, and personal information so that I can track my evolution and feel proud of my learning journey.

<!-- 
In this section, you should describe all kinds of requirements for your module: functional and non-functional requirements.

For LEIC-ES-2024-25, the requirements will be gathered and documented as user stories. 

Please add in this section a concise summary of all the user stories.

**User stories as GitHub Project Items**
The user stories themselves should be created and described as items in your GitHub Project with the label "user story". 

A user story is a description of a desired functionality told from the perspective of the user or customer. A starting template for the description of a user story is *As a < user role >, I want < goal > so that < reason >.*

Name the item with either the full user story or a shorter name. In the “comments” field, add relevant notes, mockup images, and acceptance test scenarios, linking to the acceptance test in Gherkin when available, and finally estimate value and effort.

**INVEST in good user stories**. 
You may add more details after, but the shorter and complete, the better. In order to decide if the user story is good, please follow the [INVEST guidelines](https://xp123.com/articles/invest-in-good-stories-and-smart-tasks/).

**User interface mockups**.
After the user story text, you should add a draft of the corresponding user interfaces, a simple mockup or draft, if applicable.

**Acceptance tests**.
For each user story you should write also the acceptance tests (textually in [Gherkin](https://cucumber.io/docs/gherkin/reference/)), i.e., a description of scenarios (situations) that will help to confirm that the system satisfies the requirements addressed by the user story.

**Value and effort**.
At the end, it is good to add a rough indication of the value of the user story to the customers (e.g. [MoSCoW](https://en.wikipedia.org/wiki/MoSCoW_method) method) and the team should add an estimation of the effort to implement it, for example, using points in a kind-of-a Fibonnacci scale (1,2,3,5,8,13,20,40, no idea).

-->

### Domain model

<p align="center" justify="center">
  <img width="3198" height="1391" alt="Novo mural(6)" src="https://github.com/user-attachments/assets/9820a8d7-7c19-46b5-b6fb-2663a06766d9" alt="The diagram represents the structure of the Ucode learning app. 
       Users learn programming languages through levels, lessons, and exercises. 
       Their progress is tracked per level and language, and badges can be earned as achievements."/>
</p>

All the model representations were brought to the code inside the lib/model directory.

**Language**  
Represents a programming language available in the application, such as Python, C++, or HTML.  
Each language contains multiple levels and is also associated with the user through `user_languages`, where the user's accumulated experience in that language is stored.

**Level**  
Represents a stage of progression inside a language. Each level has an order, an experience reward, and a number of lives.  
A level contains multiple lessons and exercises, and it is also tracked per user through `user_levels`.

**Lesson**  
Represents a learning unit inside a level. Each lesson includes a title, educational content, and a difficulty value.  
Lessons provide the theoretical and practical structure that helps the user progress through the language.

**Exercise**  
Represents a practical task associated with a level. Each exercise has a problem statement, a solution, and a difficulty.  
Exercises are used to reinforce the concepts introduced throughout the learning path.

**User**  
Represents a child using the Ucode application. A user has a username and an avatar, and progresses through languages and levels over time.  
Users can also earn badges as they achieve milestones in the platform.

**UserLanguage**  
Represents the relationship between a user and a language. This entity stores the experience points (`xp`) accumulated by the user in a specific language.  
It allows the application to track language-specific progress independently.

**UserLevel**  
Represents the progress of a user in a specific level. It stores information such as score, percentage of completion, and whether the level is completed.  
This entity is responsible for tracking how far the user has progressed in each level.

**Badge**  
Represents an achievement available in the application. Badges are associated with the user through `user_badges` and work as rewards for important milestones.  
They reinforce motivation and encourage continuous learning.

**UserBadge**  
Represents the association between a user and a badge. It records when a badge was earned through the `earned_at` attribute.  
This entity allows the system to keep a history of the user's achievements.

<!-- 
To better understand the context of the software system, it is useful to have a simple UML class diagram with all and only the key concepts (names, attributes) and relationships involved of the problem domain addressed by your app. 
Also provide a short textual description of each concept (domain class). 

Example:
 <p align="center" justify="center">
  <img src="https://github.com/FEUP-LEIC-ES-2022-23/templates/blob/main/images/DomainModel.png"/>
</p>
-->


## Architecture and Design
<!--
The architecture of a software system encompasses the set of key decisions about its organization. 

A well written architecture document is brief and reduces the amount of time it takes new programmers to a project to understand the code to feel able to make modifications and enhancements.

To document the architecture requires describing the decomposition of the system in their parts (high-level components) and the key behaviors and collaborations between them. 

In this section you should start by briefly describing the components of the project and their interrelations. You should describe how you solved typical problems you may have encountered, pointing to well-known architectural and design patterns, if applicable.
-->


### Logical architecture
<!--
The purpose of this subsection is to document the high-level logical structure of the code (Logical View), using a UML diagram with logical packages, without the worry of allocating to components, processes or machines.

It can be beneficial to present the system in a horizontal decomposition, defining layers and implementation concepts, such as the user interface, business logic and concepts.

Example of _UML package diagram_ showing a _logical view_ of the Eletronic Ticketing System (to be accompanied by a short description of each package):

![LogicalView](https://user-images.githubusercontent.com/9655877/160585416-b1278ad7-18d7-463c-b8c6-afa4f7ac7639.png)
-->   

<img width="671" height="545" alt="packagesuml" src="https://github.com/user-attachments/assets/33486d05-0e55-43ae-a6f3-5bc75eb46cb2" />  


**User Interface** 
The top-level package responsible for the entire presentation layer of the application. It includes all screens (views), navigation between them, and reusable UI components. It is also the only point of direct contact with the final client and depends on every other package to get data and trigger actions. Contains no business logic, since it assigns everything to underlying packages. 

**Authentication** 
Manages the user's identity within the app. It is responsible for new user registration, the login process and session management. It provides the User package with the authenticated identity, serving as an entry point before any interaction with the user data. 

**User** 
Represents the central user data model. It contains three core entities: Users (profile data), UserLanguages (the languages the user is learning/has learned), and UserLevels (the user's current level in every language). It is the most referenced package across the system, serving as the basis for performance calculations and gamification logic.

**Performance Calculations** 
Responsible for all computation of user performance metrics. It produces three types of output: a progress overview (how far the user has advanced), detailed statistics (level scores, completed exercises, etc.), and rankings (the user's position relative to others). It consumes data from the User package and accesses the persistence layer through Data Access.

**Learning** 
The main educational content package of the application. It manages Level (difficulty levels), Exercises (individual exercises), Lessons (theoretical content), and Languages (the languages available on the platform). It is conusmed by the UI thorugh the User package to deliver content to the user, and feeds the Gamification package with progress events that trigger rewards.

**Gamification** 
Implements the motivation and reward system of the application. It manages Badges (unlockable achievements), Experience Points (points accumulated through activity), and Lives (a mechanism that limit consecutive errors). It receives events from Learning and User to update the user's state, persisting everything through Data Access.

**Data Access** 
The data persistence infrastructure layer. It is the only package that communicates directly with the database. It abstracts all other packages from storage details such as queries, ORM mappings, and transactions. Every package that needs to read or write data does so exclusively through this package, allowing the separation of concerns and making it possible to swap the underlying database technology without impacting the rest of the architecture.


### Physical architecture
<!--
The goal of this subsection is to document the high-level physical structure of the software system (machines, connections, software components installed, and their dependencies) using UML deployment diagrams (Deployment View) or component diagrams (Implementation View), separate or integrated, showing the physical structure of the system.

It should describe also the technologies considered and justify the selections made. Examples of technologies relevant for ESOF are, for example, frameworks for mobile applications (such as Flutter).

Example of _UML deployment diagram_ showing a _deployment view_ of the Eletronic Ticketing System (please notice that, instead of software components, one should represent their physical/executable manifestations for deployment, called artifacts in UML; the diagram should be accompanied by a short description of each node and artifact):

![DeploymentView](https://user-images.githubusercontent.com/9655877/160592491-20e85af9-0758-4e1e-a704-0db1be3ee65d.png)
-->  
<img width="771" height="321" alt="deploymentuml" src="https://github.com/user-attachments/assets/f13f36f6-bdd2-43c3-ad17-afc7b13be399" /> 

**«device» Mobile / Tablet (Android / iOS)** 
The client-side node represents the physical device on which the application runs, either a smartphone or tablet. This dual-platform support is made possible by the choice of Flutter as the development framework, which eliminates the need to maintain separate codebases for each operating system.

Within this device, the deployable unit is the **«artifact» Ucode App**, which packages five components: 
 * **UI Layer** - renders all screens and navigation, built using Flutter's widget tree;
 * **Lesson Engine** - controls the structure and order of the lessons, determining which content is presented to the user and in what order;
 * **Exercise Engine** - handles the execution of individual exercises, including input validation and answer evaluation;
 * **Progress Tracker** - maintains and updates the user's learning state locally, tracking the completed lessons, badges and experience pooints before synchronising with the backend;
 * **Cache Manager** - manages local data caching, reducing unnecessary network requests.



  **«server» Supabase (Cloud)** 
The server-side node is a managed cloud instance of Supabase. The choice of Supabase as the backend is justified by its ability to provide the three services the app requires - authentication, relational data storage and file storage - without having to build and maintain a custom backend. 

It contains three components: 
 * **Supabase Auth** - manages user authentication, registration, login and session token insurance and validation;
 * **Supabase Database** - database that contains all core application data: users, languages, lessons, exercises, progress records, gamification state and rankings;
 * **Supabase Storage** - an object storage service for binary assets such as audio files, images or any media content used within lessons and exercises.



The two nodes are connected via a single bidirectional HTTPS / Internet link. All communication between the Flutter client and the Supabase backend is conducted over this encrypted channel.

---

## Vertical Prototype

See all info on Release section on GitHub
            
  **Demo Presentation**
  


https://github.com/user-attachments/assets/69860654-9136-4d1a-a9f6-f57e805e3095

https://github.com/user-attachments/assets/c06c91b9-8509-4805-8114-4c9b3be3d3ac

https://github.com/user-attachments/assets/f77b3430-6acb-4250-9b13-47b4c693c946

---

## Setup Development Environment

### Tech Stack
- Flutter & Dart 
- Flutter Riverpod 
- Supabase
- SharedPreferences

check all the required version in pubspec.yaml

### How to run locally

- Download Flutter into your machine using this link: [Install Flutter](https://docs.flutter.dev/install)

- Create an account in Supabase and create all the tables the same way as we did: [Supabase](https://supabase.com/)

- Clone the repository into your machine:

```bash
git clone git@github.com:LEIC-ES-2025-26-2LEIC05/T3-Ucode.git
```

- Add the API keys to your .env. Use .env.example as a example to create yours:

```bash
cp .env.example .env
```

- Get all the dependencies:
```bash
flutter pub get
```

- Run project:
```bash
flutter run
```

### Recommendations
- VS Code or Android Studio
- Run locally on your mobile phone

---

## Testing

### 🤖 CI/CD and Quality Assurance
We implemented a robust **GitHub Actions Workflow** that triggers on every push to `main` and all Pull Requests. This ensures:
* **Automated Testing:** Execution of all Unit and Widget tests.
* **Static Analysis:** Code quality assessment using `flutter analyze` to enforce best practices and linting rules.
* **Build Validation:** Verification that the application compiles correctly for Android (Deployment Readiness).

---

## AI Collaboration
This project follows a collaborative development model with AI assistance. Detailed documentation of tools used, specific challenges solved, and PBI tracking can be found in the [AI Collaboration Log](docs/mockups/AI_collaboration.md).

All AI-assisted commits are labeled with `[MisterAI]`.      

---

## Development Process

We used the Scrum methodology for project management, organized into Sprints of 2 weeks. To ensure quality and a smooth workflow, we defined strict criteria before and after development:

### Definition of Ready (DoR)
For a task (*issue*) to be considered ready to enter a Sprint, it must comply with the following template that we applied on GitHub:
* [ ] **User Story:** Described in the format "As a [user], I want [feature] so that [benefit]".
* [ ] **Acceptance Criteria:** A clear list of expected behaviors (using BDD/Gherkin scenarios if applicable).
* [ ] **Dependencies:** Identified and resolved (or blocking-free).
* [ ] **Estimated Effort:** Estimated in *Story Points* / Hours by the team.

*(Note: We created a GitHub Issue Template to automate this process for every new task).*

#### Example of our issue template applied in the project
<img width="2560" height="1440" alt="Captura de ecrã 2026-05-25, às 09 58 47 (2)" src="https://github.com/user-attachments/assets/a56273a7-80c0-466e-9831-7b0ab3f4909c" />


### 🏁 Definition of Done (DoD)
* [ ] Code reviewed by another team member (Pull Request approved).
* [ ] Unit tests passing.
* [ ] Format and Lint passing.
* [ ] Feature successfully integrated into the main branch (`main`).


---

## Project Management

### Sprint 0

#### 📋 Sprint Planning & Backlog
We created our to track of all tasks.

<div align="center">
    <img width="1470" height="956" alt="Captura de ecrã 2026-04-06, às 21 28 30" src="https://github.com/user-attachments/assets/74a89170-ed18-41f2-9744-fd894a655381" />
    <p>
        <i>Global backlog</i>
    </p>
</div>

We also created views for each sprint.
<div align="center">
    <img width="1470" height="956" alt="Captura de ecrã 2026-04-06, às 21 30 16" src="https://github.com/user-attachments/assets/69c7841a-7370-4f8a-a16f-b1bf53f535ca" />
    <p>
        <i>Sprint 0 backlog</i>
    </p>
</div>

The final backlog reflects the result we obtained on our forms, where we focused on the potencial users of our app [See results of the forms](https://docs.google.com/spreadsheets/d/1DNWB9G9IQKqKmMNApiF2PQnkUz7eOrp6LIGEWV38gbk/edit?usp=sharing)

#### 🔄 Sprint 0 Retrospective
* **Did well:** Successful integration of **GitHub Actions** for CI/CD (Format + Linter + Tests).
    * High-fidelity UI implementation of the Level Path according to Figma mockups.
    * Clean architecture using Riverpod for scalable state management.
* **Do differently:** * We spent significant time debugging widget tests for specific screen sizes; in the next sprint, we will standardize the test resolution earlier. 
* **Puzzles:**  We are still evaluating if we should use cache for keeping the current Level of the user.
* **Improvements for Next Sprint:**  Implement the transition logic to open a specific level.
    * Start building the code execution simulator/engine.

#### 📦 Release Management
* **[v1.0.0-vertical-prototype](https://github.com/LEIC-ES-2025-26-2LEIC05/T3-Ucode/releases/tag/v1.0.0):** Includes the functional APK and the core navigation structure.

#### Sprint Review: Sprint 0 🚀

#### Overview

Sprint 0 aimed to establish the foundation of the project by setting up the technical base, aligning the team, and defining the essential requirements. We are pleased to report that **100% of the proposed objectives were successfully completed**, fully meeting all expectations for this initial phase.

---

#### Sprint Goals

For this initial cycle, the team committed to the following goals:

- **Architecture Definition:**  
  Structuring the project's foundation.

- **Environment Setup:**  
  Configuring Supabase, integrating it with Flutter, and setting up CI/CD tools.

- **Initial UI/UX:**  
  Designing the first critical interfaces (level path page).

- **Requirements Gathering:**  
  Detailing the main User Stories in the backlog.

---

#### Achieved Results

We overcame initial technical challenges and delivered:

- ✅ **Operational Database:**  
  User, level, and language tables configured in Supabase with Row Level Security (RLS) applied.

- ✅ **Riverpod Integration:**  
  Implementation of providers for global state management.

- ✅ **Functional Navigation:**  
  Navigate to level path page.

- ✅ **UI Componentization:**  
  Creation of reusable and styled widgets (custom buttons and inputs).

---

#### Conclusion

Sprint 0 was completed **with no pending items (carry-over)**. Delivering all planned requirements allows us to start Sprint 1 with a solid foundation, reducing technical risks and ensuring alignment with product needs.

---

#### 📌 Final Status
**Successfully Completed**

--- 

### Sprint 1

#### Sprint Review: Sprint 1 🚀

#### 1. Sprint Planning Summary

Sprint 1 began with an in-person planning session, with guidance from the professor. Based on the *Yesterday's Weather* from Sprint 0 and the availability of reusable widgets, the team (5 members) committed to a total estimate of **75 story points**. Issues were prioritized and distributed, maintaining the practice of pairing on critical tasks.

---

#### 2. Product Increment Status (Definition of Done)

We successfully delivered the core foundations of user access and the learning experience:

- ✅ **User Management:**  
  Login, Register, and Welcome Page fully functional and integrated.

- ✅ **Onboarding Flow:**  
  Automatic redirection to language selection after registration *(minor bugs identified for future fixes)*.

- ✅ **Learning Engine (Practice):** <br>
   Implementation of functional exercise pages by level.

---

#### 3. Flow Management and Velocity

- **Work in Progress (WiP):**  
  Strong control over workflow was maintained, ensuring no more than **5 Pull Requests (PRs)** were open simultaneously, in line with the policy of avoiding paused or scattered work.

- **Velocity vs. Delivery:**  
  Despite an optimistic plan of 75 points, the sprint ended with an overall delay. Items such as theory pages, lives logic, and progress persistence were not completed and will carry over to the next sprint.

---

#### 4. Sprint Retrospective (Critical Reflection)

During the internal discussion:

- **Problem Identification:**  
  The team formally acknowledged the delay in the schedule.

- **Analysis:**  
  While WiP was well controlled, the complexity of gamification logic (lives and progress) was underestimated.

- **Improvement Point:**  
  The need to accelerate execution was discussed, but no immediate corrective impact was achieved during this sprint. This will be the **top priority at the start of Sprint 2**.

---

#### 5. Metrics Status (Dashboard)

| Metric                     | Status        | Notes                                                                 |
|--------------------------|--------------|----------------------------------------------------------------------|
| Estimates                | Completed     | 75 total story points defined during Planning.                       |
| WiP Control              | ✅ Excellent  | Maximum of 5 active PRs for 5 team members.                          |
| Stakeholder Review       | ✅ Completed  | Demonstration of login and exercise pages.                           |
| Product Increment        | ⚠️ Partial    | User features completed; gamification features still pending.        |

---

#### 6. 🐞 Bug Report & Technical Impediments (Sprint 1)

During the development of core features, two critical issues were identified that impact both user experience and data integrity:

---

##### 1. Navigation Stack Management (Memory Leak / UX Issue)

Navigation between the language selection screen and the Home screen is currently handled using `Navigator.pushNamed`, which is unnecessarily stacking pages in the navigation stack.

- **Impact:**  
  Users are able to navigate back to configuration screens that should no longer be accessible, and it may also lead to unnecessary memory usage.

- **Proposed Solution:**  
  Replace current navigation calls with:
  - `Navigator.pushReplacementNamed`, or  
  - `Navigator.pushNamedAndRemoveUntil`  

  This ensures the navigation stack is properly cleared after the initial selection, keeping only the Home screen as the base.

---

#### 7. Product Backlog of Sprint 1
<img width="1470" height="956" alt="Captura de ecrã 2026-04-20, às 22 14 55" src="https://github.com/user-attachments/assets/409de67b-ae31-439a-b5db-e6ba9dd0491b" />

#### 📦 Release Management
* **[v2.0.0-vertical-prototype](https://github.com/LEIC-ES-2025-26-2LEIC05/T3-Ucode/releases/tag/v2.0.0):** Includes the functional APK and the core navigation structure.


### Sprint 2

#### Sprint Review: Sprint 2 🚀

#### 1. Sprint Planning Summary

In the Sprint 2 planning session, the team decided that this sprint would be lighter in estimated points so that the issues from Sprint 1 would not be repeated.
We also included the items that were not completed in Sprint 1, giving them higher priority in Sprint 2.
The new features planned for this sprint were:
- finishing onboarding with the addition of an avatar selection page
- starting the profile page (showing all information except badges, which are still not implemented)
- adding the option to change language at any time without losing progress
- adding a percentage widget to both the exercises page and the profile page to show the user's progress in the current level and in each language, respectively.

---

#### 2. Product Increment Status (Definition of Done)

We successfully delivered:

- ✅ **Avatar Choice:**  
  The user can now choose from a predefined set of avatars.

- ✅ **Current Language Change:**  
  A button on the main page redirects the user to the language selection page, where they can change the language they are learning.

- ✅ **Progress Visible:**  
  Progress bars are now shown on both the exercises page and the profile page.

- ✅ **Cached data:**
  The user can see their saved progress without an internet connection.

 - ✅ **Log Out Option:**
  The user can now log out of it's account any time from the profile page.

---

#### 3. Flow Management and Velocity

- **Work in Progress (WiP):**  
  Strong control over workflow was maintained, ensuring no more than **3 Pull Requests (PRs)** were open simultaneously, in line with the policy of avoiding paused or scattered work.

- **Velocity vs. Delivery:**  
   With a realistic plan of 55 points, the sprint ended with no delay whatsoever. Everything planned plus what was behind schedule was delievered and well done.

  During the sprint we added some issues as Tasks with the pourpose of solving bugs found along the development process making the total points get to 64.
  
---

#### 4. Sprint Retrospective (Critical Reflection)

During the internal discussion:

- **Problem Identification:**  
  The team formally acknowledged that lowering the target was beneficial, as we were able to complete everything left from the previous sprint and also everything proposed for this sprint, without major stress for team members.

- **Analysis:**  
  WiP was well controlled, as was the availability of team members during this sprint.

- **Improvement Point:**  
  Hold more in-person team meetings outside class, as that is when the team is most productive.

---

#### 5. Metrics Status (Dashboard)

| Metric                     | Status        | Notes                                                                 |
|--------------------------|--------------|----------------------------------------------------------------------|
| Estimates                | Completed     | 55 total story points defined during Planning.           |
| WiP Control              | ✅ Excellent  | Maximum of 3 active PRs for 5 team members.                          |
| Stakeholder Review       | ✅ Completed  | Demonstration of avatar selection and profile pages    |
| Product Increment        | ✅ Completed  | Everything pending from the past sprint and this print was completed |

---

#### 6. 🐞 Bug Report & Technical Impediments (Sprint 2) 

During this sprint, the team successfully resolved the technical impediments carried over from the previous iteration, along with registration issues identified during core feature integration:

---

##### 1. Nav bar on the loading screen  
The application currently renders the navigation bar immediately upon launch, before the necessary background data has been fully loaded.

- **Impact:**  
Users see a broken or empty UI for a split second (a "flash" of the nav bar), which feels unpolished. This creates a unprofessional experience instead of a smooth transition while the app initializes its core services.

- **Proposed Solution:**  
Implement a Shimmer effect (Skeleton Screen) to replace the immediate rendering of the Nav Bar and empty containers. 

This ensures a smoother, more premium user experience by visually preparing the user for the content that is about to load.


##### 2. Lives do not restore between levels
The application fails to reset the user's life count when transitioning to a new level. If a user loses lives in a previous stage, they begin the subsequent stage with the remaining balance instead of a full set.

- **Impact:**  
This creates an unintended increase in difficulty for the user, as the game's mechanics should provide a "fresh start" at the beginning of each new level.

- **Proposed Solution:**  
Update the level-transition logic to trigger a restoreLives() function or a state reset. Upon the successful completion of a level and the initialization of the next, the lives variable must be reset to its maximum value (3).


---

#### 7. Product Backlog of Sprint 2
**Beggining of the Sprint**
<img width="1920" height="1080" alt="sprint2-beggining" alt="backlog at the beggining of the sprint" src="https://github.com/user-attachments/assets/b50a83bc-faa1-4cce-a6f3-a1c46daee5f0" />

**Middle of the Sprint**
<img width="1920" height="1080" alt="Sprint2middle"  alt="backlog in the middle of the sprint" src="https://github.com/user-attachments/assets/bd6c9565-7aae-4d6f-8768-d734e2d5e13f" />

**End of the Sprint**
<img width="1920" height="1080" alt="Sprint2-final"  alt="backlog at the end of the sprint" src="https://github.com/user-attachments/assets/0ff0960f-17d4-4eae-90ad-b2428cf25cae" />


#### 📦 Release Management
* **[v3.0.0-vertical-prototype](https://github.com/LEIC-ES-2025-26-2LEIC05/T3-Ucode/releases/tag/v3.0.0):** Includes the functional APK and the core navigation structure.



### Sprint 3
#### Sprint Review: Sprint 3 🚀

#### 1. Sprint Planning Summary

In the Sprint 3 planning session, the team focused on expanding user personalization, settings management, and gamification elements through a ranking system. We also aimed to stabilize the application by addressing the bugs identified in the current sprint's board.
The new features planned for this sprint were:
- Implementing the complete badge logic and displaying earned badges on the user's profile page.
- Creating a settings page where users can update their profile information or add new details (such as bio, age, etc.).
- Adding a ranking page featuring a top 5 leaderboard filtered by language.
  
---

#### 2. Product Increment Status (Definition of Done)

We successfully delivered:

- ✅ **Badge System & Profile Integration:**  
  Users can now view their earned badges displayed directly on their profile page.

- ✅ **Settings Page:**  
  Users now can edit personal information or append new profile data like a personal bio, age, and other details.
  
- ✅ **Language-Specific Rankings:**  
  A ranking page is now available, showing the top 5 users leaderboard filtered by each programming language.

- ✅ **Congratulations Page:**  
  A congratulations page after ending succesfully each level with information about how much xp was added by that level and what badge has the user unlocked, if any,

---

#### 3. Flow Management and Velocity

- **Work in Progress (WiP):**  
  Strong control over workflow was maintained, ensuring no more than **3 Pull Requests (PRs)** were open simultaneously, in line with the policy of avoiding paused or scattered work.

- **Velocity vs. Delivery:**  
  As the last sprint, the plan of 46 points was what we had left to do.
  Everything planned plus bugs that appeared during the sprint were done and fixed.
---

#### 4. Sprint Retrospective (Critical Reflection)

During the internal discussion:

- **Problem Identification:**
 The team formally acknowledged that continuing the strategy from the previous sprint—maintaining a well-calibrated scope and strict WiP control—was highly beneficial.

- **Analysis:**  
  WiP was again well controlled, as was the availability of team members during this sprint.

- **Improvement Point:**  
  The in-person team meetings outside class worked really well and turned the finishing process faster.

---

#### 5. Metrics Status (Dashboard)

| Metric                     | Status        | Notes                                                                 |
|--------------------------|--------------|----------------------------------------------------------------------|
| Estimates                | Completed     | 46 total story points that envolve what was defined during Planning + Bugs              |
| WiP Control              | ✅ Excellent  | Maximum of 3 active PRs for 5 team members.                          |
| Stakeholder Review       | ✅ Completed  | Demonstration of the settings page, ranking top 5, and profile badges                    |
| Product Increment        | ✅ Completed  | All major planned features (Settings,Congratulations, Badges, and Rankings) delivered | |

---

#### 6. 🐞 Bug Report & Technical Impediments (Sprint 3) ALL FIXED✅

During this sprint, the team successfully resolved the technical impediments carried over from the previous iteration, along with registration issues identified during core feature integration:

---

#### 1. Nav bar on the loading screen   ✅ 
 As identified at the end of Sprint 2, the navigation bar was rendering prematurely on launch before the required background data finished loading.

- **Impact:**
    Created a brief "flash" of an unpolished, empty UI, leading to a sub-optimal initial user experience.

- **Proposed Solution:**
  Dots animation while pages are loading to tell the user that thw app is not broken and that data is comming.

#### 2. Lives do not restore between levels ✅ 
The application previously failed to reset the user's life count when transitioning between levels or sessions, causing users to carry over a depleted balance.

- **Impact:**
  Created an unintended and frustrating increase in difficulty, as users were penalized by starting new stages without their full set of lives.
  
- **Proposed Solution:** 
  Integrated proper lifecycle hooks during level transitions to ensure the hearts variable resets to its maximum capacity (3).

#### 3. Register Bug ✅
  An issue in the registration and onboarding flow occasionally prevented users from progressing past the initial setup screens. Specifically, it blocked users from moving past the language selection stage.

- **Impact:**
  High impact blocker for new users, as it effectively halted the registration funnel and left users unable to access the core application.
 
- **Proposed Solution:**
  Resolved the validation or state handling glitch within the language selection screen to ensure a seamless transition into the app main dashboard upon registration.
 

#### 4. Stay without lives bug ✅ 
When the user got to 0 lives the app would should an ampty screen.

- **Impact:**
The user when got to 0 lives would have to close and re-open the app to continue using it.
  
- **Proposed Solution:**
  Present the user to a widget where the user could choose between go back to theory pages of that level or going back to the home page.
  

##### 5. Change profile data in settings page✅ 
The newly implemented profile update service erroneously required every single text input field to be filled out in order to process an edit request.

- **Impact:**
  Created a poor user experience, as individuals were unable to update partial information (e.g., just updating their bio) without being forced to re-enter or supply all other optional profile fields.
  
- **Proposed Solution:**
  Refactored the form validation logic and API payload processing to treat inputs as optional, allowing partial profile updates to be successfully submitted and synchronized.

---

#### 7. Faculty Feedback & Process Adaptation (Sprint 3)
Following valuable feedback from our professor regarding task management best practices:
* **No early assignment:** Tasks in the **Ready** column are now left unassigned to preserve team flexibility and collective ownership.
* **Pull-on-demand:** Team members only assign themselves to an issue at the exact moment they move it to **In Progress** and begin active development.

We fully adopted this workflow adaptation starting this sprint, resulting in a cleaner board and a more accurate representation of our daily progress.

#### 8. Product Backlog of Sprint 3
**Beggining of the Sprint**
<img width="1470" height="956" alt="Captura de ecrã 2026-05-19, às 17 02 55" src="https://github.com/user-attachments/assets/e5cdc16a-7436-4317-868d-e717e13154b5" />

**End of the Sprint**
<img width="2560" height="1440" alt="Captura de ecrã 2026-05-24, às 23 45 20 (2)" src="https://github.com/user-attachments/assets/808114de-4536-4397-ba7e-d8a0ae955f00" />


#### 📦 Release Management
* **[v4.0.0-vertical-prototype](https://github.com/LEIC-ES-2025-26-2LEIC05/T3-Ucode/releases/tag/v4.0.0):** Includes the functional APK and the core navigation structure.

---

### Final Release

We are proud to present the final version of our application! After iterative development cycles through all sprints, the core system is fully implemented, stable, and ready.

#### 🎥 Product Demonstration
Since seeing is believing, here is a complete walkthrough of our final product:
* 🎬 **Watch our Final Video Demo here** — A comprehensive video showing all features working end-to-end.



https://github.com/user-attachments/assets/be721e15-fba6-4a33-ad11-3779a6a1e034


#### 🌟 Core Features Implemented
Here is a consolidated overview of what the application delivers in this final release:
* **Multi-Language Support:** Dynamic tracking of user experience (XP) across multiple languages.
* **Gamified Progression:** A system with customizable Levels, experience scaling, and automatic Badge awards based on milestones.
* **Dynamic Content:** Architecture powered by PostgreSQL `JSONB` to render diverse and flexible Exercise types and Lessons without rigid table layouts.
* **User Profiles:** Personalized profiles managing user data, country, bio, and visual avatars.

#### 🛡️ Code Quality & Testing Infrastructure
To ensure high internal quality, readability, and that the project is production-ready for future developers to scale, we implemented a highly modular architecture using Riverpod for State Management and clear separation of concerns.

* **Automated Testing Suite:** 100% of our testing environment (including robust widget/integration tests using `mocktail` to isolate Supabase) was developed to guarantee system stability.
* **How to run tests locally:**
  ```bash
  flutter test
  # To run integration tests:
  flutter test integration_test

#### 🛠️ To make the evaluation as simple and seamless as possible, you do not need to build the project from scratch. We have generated a production-ready installer:

* 📱 **[Download the Final APK from GitHub Releases](https://github.com/LEIC-ES-2025-26-2LEIC05/T3-Ucode/releases/tag/v4.0.0)**

**How to test it:**
1. Download the `.apk` file directly onto your Android device (or an Android emulator like BlueStacks).
2. Allow installation from unknown sources if prompted by your device.
3. Install and run the app instantly!

*(Note: If you still wish to explore the source code or run the development environment locally, please refer to our detailed guide in the **[How to Run Locally](#setup-development-environment)** section below).*
