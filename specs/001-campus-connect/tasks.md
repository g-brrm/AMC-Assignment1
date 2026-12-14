# Tasks: Campus Connect Demo

**Input**: Design documents from `specs/001-campus-connect/`

**Prerequisites**: plan.md, spec.md, research.md, data-model.md, quickstart.md

**Tests**: Widget smoke tests are included because the brief explicitly
requires checking navigation and basic interactions.

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Create the standard Flutter project and keep the generated
platform scaffolding available for local runs.

- [X] T001 Initialize the Flutter project at the repository root with the standard mobile and local verification targets, creating `pubspec.yaml`, `lib/`, `test/`, and platform folders
- [X] T002 Replace the generated `README.md` with beginner setup notes, project structure, sample-data explanation, and official documentation links

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Establish the shared theme, local models, sample data, and route
helpers used by every user story.

- [X] T003 Configure the Material 3 `ThemeData`, seeded `ColorScheme`, typography, and shared spacing constants in `lib/main.dart`
- [X] T004 Define the local `Conversation` and `Profile` data classes and hardcoded sample records in `lib/main.dart`, following `data-model.md` fields `Conversation.name`, `Conversation.initials`, `Conversation.preview`, `Conversation.time`, `Conversation.avatarColor`, `Profile.name`, `Profile.email`, `Profile.initials`, `Profile.bio`, and `Profile.avatarColor`
- [X] T005 Add simple typed route-opening helpers using `Navigator.push` and `MaterialPageRoute` in `lib/main.dart`, keeping all navigation local and dependency-free

**Checkpoint**: Shared theme, sample data, and navigation primitives exist; no
user story work should introduce backend or state-management dependencies.

---

## Phase 3: User Story 1 - Explore the home screen and drawer (Priority: P1) 🎯 MVP

**Goal**: Launch into a polished home screen and demonstrate hamburger drawer
navigation.

**Independent Test**: Launch the app, open the drawer, verify labeled Home,
Messages, and Profile destinations, select each item, and close the drawer with
the scrim/back action.

### Implementation for User Story 1

- [X] T006 [US1] Implement the root `CampusConnectApp` and home `Scaffold` with `AppBar`, automatic hamburger button, welcome section, and responsive `ListView` content in `lib/main.dart`
- [X] T007 [US1] Implement the drawer as a `Drawer` containing `DrawerHeader` and labeled `ListTile` destinations for Home, Messages, and Profile in `lib/main.dart`; close it before pushing a destination
- [X] T008 [US1] Add the chat `FloatingActionButton`, profile `IconButton`, and visible quick-action cards that open the required destinations in `lib/main.dart`, including tooltips for icon-only controls

**Checkpoint**: User Story 1 is independently demonstrable from a fresh launch.

---

## Phase 4: User Story 2 - Review sample conversations (Priority: P2)

**Goal**: Provide a scrollable, readable sample messaging screen.

**Independent Test**: Open Messages from the home chat icon and drawer, verify at
least four rows with avatar/name/preview/time, scroll the list, tap a row for
visible feedback, and return with the app-bar back action.

### Implementation for User Story 2

- [X] T009 [US2] Implement `MessagesScreen` with an app-bar title, `ListView.separated`, and six hardcoded conversation rows in `lib/main.dart`
- [X] T010 [US2] Implement each conversation row with `CircleAvatar`, `Expanded` text content, timestamp, readable wrapping, and a visible `SnackBar` response on tap in `lib/main.dart`

**Checkpoint**: User Stories 1 and 2 both work from a fresh launch without a
backend or external data.

---

## Phase 5: User Story 3 - View the sample profile (Priority: P3)

**Goal**: Provide a structured profile screen with sample identity information.

**Independent Test**: Open Profile from the home user icon and drawer, verify
avatar, full name, email, biography, and back navigation, then tap the local
action for visible feedback.

### Implementation for User Story 3

- [X] T011 [US3] Implement `ProfileScreen` with a back-enabled app bar, large `CircleAvatar`, full name, email, and biography content in `lib/main.dart`, following `data-model.md` fields `Profile.name`, `Profile.email`, `Profile.initials`, `Profile.bio`, and `Profile.avatarColor`
- [X] T012 [US3] Keep Profile focused on readable display content in `lib/main.dart`, with no fake edit/save action, persistence, or authentication

**Checkpoint**: All required destination screens are independently reachable
and returnable.

---

## Phase 6: Polish & Cross-Cutting Concerns

**Purpose**: Verify accessibility, responsiveness, interactions, documentation,
and the complete feature against the quickstart.

- [X] T013 Add widget smoke tests for initial Home, drawer open/close, Messages navigation, Profile navigation, and required visible content in `test/widget_test.dart`
- [X] T014 Review `lib/main.dart` for narrow-width behavior, larger text wrapping, non-dead controls, tooltip labels, and absence of intentional horizontal overflow
- [X] T015 Run the commands in `specs/001-campus-connect/quickstart.md`—`flutter pub get`, `dart format --output=none --set-exit-if-changed .`, `flutter analyze`, and `flutter test`—then smoke-check the rendered Home and Drawer on Linux; cover chat, profile, back, and tap-feedback flows with widget tests
- [X] T016 Update `README.md` with the final screen layout, navigation flow, important widget explanations, sample data notes, presentation script, and likely instructor questions/answers based on the implemented behavior

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies; creates the Flutter project.
- **Foundational (Phase 2)**: Depends on Setup and blocks screen work.
- **User Stories (Phases 3–5)**: Depend on Foundational; execute in priority
  order for a simple classroom walkthrough.
- **Polish (Phase 6)**: Depends on all required screens being implemented.

### User Story Dependencies

- **User Story 1 (P1)**: Starts after Phase 2; provides the app shell and drawer.
- **User Story 2 (P2)**: Starts after Phase 2; uses navigation helpers from the
  foundation and is reachable from the US1 home actions.
- **User Story 3 (P3)**: Starts after Phase 2; uses navigation helpers from the
  foundation and is reachable from the US1 home actions.

### Parallel Opportunities

- There are no safe same-file implementation tasks to run in parallel in this
  intentionally small project.
- US2 and US3 are conceptually independent after Phase 2, but they share
  `lib/main.dart`, so one implementer should execute them sequentially to avoid
  file conflicts.
- Documentation and test review can happen independently after the app screens
  exist, but both depend on the final labels and interaction behavior.

## Implementation Strategy

### MVP First

1. Complete Setup and Foundational phases.
2. Complete User Story 1.
3. Run the app and verify the home/drawer flow.
4. Add Messages and Profile as incremental screens.
5. Finish with widget tests, static checks, and the documented walkthrough.

### Scope Guard

Do not add message composition, editing, accounts, remote images, persistence,
Firebase, databases, networking, authentication, or real-time behavior. Those
features would make the demonstration harder to explain and are explicitly
outside the specification.
