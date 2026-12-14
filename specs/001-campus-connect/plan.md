# Implementation Plan: Campus Connect Demo

**Branch**: `001-campus-connect` | **Date**: 2026-12-14 | **Spec**: [spec.md](spec.md)

**Input**: Feature specification from `specs/001-campus-connect/spec.md`

## Summary

Build a single-screen-entry Flutter mobile demo named Campus Connect. The app
uses one shared Material 3 theme, hardcoded sample models, a `Scaffold` with a
`Drawer` on the home screen, and simple `Navigator.push` routes for Messages
and Profile. The UI stays intentionally local and readable so a beginner can
explain each widget and change sample data without learning an architecture
framework.

## Technical Context

**Language/Version**: Dart with the Flutter SDK version available in the workspace

**Primary Dependencies**: Flutter SDK plus the official standalone `material_ui` package required by Flutter 3.50; no other packages

**Storage**: N/A; hardcoded in-memory sample data

**Testing**: `flutter analyze`, `flutter test`, `dart format --output=none --set-exit-if-changed .`, plus manual mobile-sized walkthrough when a target is available

**Target Platform**: Android/iOS mobile layout; web/desktop launch is useful for smoke checks but not a product requirement

**Project Type**: Single Flutter mobile app

**Performance Goals**: Static screens and short lists should render without visible jank on a standard mobile target

**Constraints**: Offline-only, no backend/auth/network/database, responsive at narrow widths, readable with larger text, built-in Material widgets, beginner-friendly file structure

**Scale/Scope**: One home screen, one drawer, two destination screens, one sample profile, six sample conversations, and basic route/drawer interactions

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

- Beginner-readable implementation: PASS — one `lib/main.dart` file initially,
  small data classes, and direct widget composition.
- Material UI consistency: PASS — `ThemeData` with `useMaterial3`, a seeded
  `ColorScheme`, shared text styles, and standard Material components.
- Accessible interaction: PASS — tooltips on icon-only actions, explicit labels,
  adequate touch targets from Material buttons, and wrapped/scrollable content.
- Local sample data only: PASS — no non-UI packages, services, persistence, or
  network behavior are planned; `material_ui` is the official current Material
  widget package required by the installed Flutter toolchain.
- Verified, small changes: PASS — analyze, test, format, and manual route
  walkthrough are part of the validation plan.

## Research Summary

Official Flutter documentation supports the chosen patterns:

- `Scaffold.drawer` hosts a drawer and supports `Navigator.pop` to close it.
- The Material `Drawer` cookbook uses `ListView` and `ListTile` for scrollable
  labeled navigation content.
- `Navigator.push` with `MaterialPageRoute` and `Navigator.pop` is the simplest
  stack-based flow for these full-screen destinations.
- `ColorScheme.fromSeed` and `ThemeData` keep Material 3 colors and component
  styling consistent.
- `IconButton.tooltip` provides a text description for icon-only controls;
  `ListView` handles scrollable sample content; `CircleAvatar` represents users.

See [research.md](research.md) for source links and decisions.

## Design Rationale and Screen Layouts

### Concept

Campus Connect is a small academic “student hub” rather than a production
social app. The name makes the sample conversations and profile feel coherent,
while the limited scope keeps attention on Flutter widgets, layout, navigation,
and interactions.

### Visual system

- Palette: a seeded indigo/blue scheme with a warm near-white surface; the seed
  color gives Material 3 components a coherent family without custom color math.
- Type: the app-wide Material `TextTheme`; headings establish hierarchy,
  supporting copy uses body styles, and labels stay short.
- Spacing: an 8-point rhythm with 16–24 px screen padding and clear section gaps.
- Shape: modest rounded cards and containers, avoiding decorative gradients or
  excessive shadows.
- Accessibility: icon buttons have tooltips, labels are visible on destination
  rows, and content uses `Expanded`/wrapping rather than fixed-width text.

### Home screen

`Scaffold` → `AppBar` with automatic hamburger button and a profile
`IconButton` → scrollable body containing a welcome block, a “Quick access”
section, and two visible action cards/buttons for Messages and Profile → a
chat `FloatingActionButton` anchored at the bottom-right. The body keeps both
required actions discoverable even if the user does not inspect the drawer.

### Drawer

`Drawer` → `ListView(padding: EdgeInsets.zero)` → branded `DrawerHeader` with
avatar and app name → `ListTile` destinations for Home, Messages, and Profile.
Each tap calls `Navigator.pop(context)` to close the drawer, then pushes the
destination if needed. Home closes the drawer without adding a duplicate route.

### Messages screen

`Scaffold` with a back-enabled `AppBar` → `ListView.separated` of six local
`Conversation` rows. Each row uses `CircleAvatar`, an `Expanded` text column
for contact and preview, and a compact timestamp. Rows are display-only but
still have a visible `onTap` feedback message so there are no dead taps.

### Profile screen

`Scaffold` with a back-enabled `AppBar` → `ListView` containing a large
`CircleAvatar`, name, email, and biography card. The screen stays focused on
displaying the requested profile information and avoids a fake edit/save action.

## Project Structure

### Documentation (this feature)

```text
specs/001-campus-connect/
├── plan.md
├── research.md
├── data-model.md
├── quickstart.md
├── checklists/
│   └── requirements.md
└── tasks.md
```

### Source Code (repository root)

```text
README.md
pubspec.yaml
lib/
└── main.dart
test/
└── widget_test.dart
```

**Structure Decision**: Use a standard single Flutter project generated at the
repository root. Keep the first implementation in `lib/main.dart` so the
student can trace `main()` → `MaterialApp` → screens without cross-file
navigation indirection. Use small private widgets and two simple data classes
inside that file only when they improve readability. Add no generated backend,
service, or state-management layers.

## Complexity Tracking

No constitution violations or complexity exceptions require justification.
