# Research: Campus Connect Demo

## Environment note: Flutter 3.50 Material package migration

- **Decision**: Import Material widgets from the official standalone
  `package:material_ui/material_ui.dart` package and declare it in `pubspec.yaml`.
- **Rationale**: The installed Flutter 3.50.3 toolchain formally deprecates the
  bundled `package:flutter/material.dart` library. Flutter's official migration
  guide says the Material 3 widgets now live in `material_ui`; this keeps the
  implementation on the current supported path while preserving the same
  beginner-friendly widget names.
- **Source**:
  - [Flutter: Migrate to standalone material_ui and cupertino_ui packages](https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui)

## Decision 1: Use `Scaffold` with a `Drawer` for the hamburger menu

- **Decision**: Put the drawer on the home screen's `Scaffold`, populate it
  with a scrollable `ListView`, a header, and labeled `ListTile` items.
- **Rationale**: This is the official Flutter cookbook pattern for a compact
  mobile navigation surface. `Scaffold` owns the drawer presentation and the
  drawer can be closed with `Navigator.pop(context)` after an item is tapped.
  It directly demonstrates the requested widgets without an abstraction layer.
- **Alternatives considered**: `NavigationDrawer` is the Material 3 variant and
  is appropriate for a more persistent destination rail. For this teaching
  example, the classic `Drawer` keeps the explicit hamburger behavior visible
  and matches the requested widget list.
- **Sources**:
  - [Flutter cookbook: Add a drawer to a screen](https://docs.flutter.dev/cookbook/design/drawer)
  - [Flutter API: Drawer](https://api.flutter.dev/flutter/material/Drawer-class.html)
  - [Flutter API: Scaffold.drawer](https://api.flutter.dev/flutter/material/Scaffold/drawer.html)

## Decision 2: Use simple imperative route navigation

- **Decision**: Open Messages and Profile with
  `Navigator.push<void>(context, MaterialPageRoute<void>(...))`; rely on the
  destination `Scaffold` app bar back button and `Navigator.pop` where an
  explicit close is useful.
- **Rationale**: The app has only three full-screen destinations and a stack is
  easy for a beginner to trace. Flutter's API documentation describes
  `Navigator.push`/`pop` as the straightforward route stack for mobile pages.
- **Alternatives considered**: Named routes and a declarative `Navigator.pages`
  model are useful for larger apps, but add ceremony without teaching anything
  required by this activity.
- **Sources**:
  - [Flutter API: Navigator](https://api.flutter.dev/flutter/widgets/Navigator-class.html)
  - [Flutter API: Navigator.push](https://api.flutter.dev/flutter/widgets/Navigator/push.html)

## Decision 3: Use a shared Material 3 theme generated from a seed color

- **Decision**: Configure `ThemeData(useMaterial3: true)` with
  `ColorScheme.fromSeed`, and let Material components inherit the app-wide
  `TextTheme` and color roles.
- **Rationale**: A shared theme keeps typography and color consistent while
  `ColorScheme.fromSeed` provides a coherent Material 3 palette. It is enough
  visual design for the assignment without introducing a design system package.
- **Alternatives considered**: Hand-authored colors on every widget would make
  the UI inconsistent and harder to explain. A third-party typography package
  would add an unnecessary dependency for a static demo.
- **Sources**:
  - [Flutter cookbook: Use themes](https://docs.flutter.dev/cookbook/design/themes)
  - [Flutter: Migrate to Material 3](https://docs.flutter.dev/release/breaking-changes/material-3-migration)

## Decision 4: Use `ListView`, `CircleAvatar`, and labeled icon buttons

- **Decision**: Render sample conversations with `ListView.separated`, identify
  contacts with `CircleAvatar`, and give every icon-only `IconButton` a tooltip.
- **Rationale**: `ListView` provides the required scrolling behavior,
  `CircleAvatar` is designed for user identity or initials, and the
  `IconButton.tooltip` text supports discoverability and accessibility.
- **Alternatives considered**: A `Column` would risk overflow as soon as the
  sample list grows. Network images and remote avatars would violate the
  offline-only scope, so initials and color are the reliable fallback.
- **Sources**:
  - [Flutter API: ListView](https://api.flutter.dev/flutter/widgets/ListView-class.html)
  - [Flutter API: CircleAvatar](https://api.flutter.dev/flutter/material/CircleAvatar-class.html)
  - [Flutter API: IconButton](https://api.flutter.dev/flutter/material/IconButton-class.html)
  - [Flutter API: IconButton.tooltip](https://api.flutter.dev/flutter/material/IconButton/tooltip.html)

## Decision 5: Treat accessibility and manual interaction as acceptance criteria

- **Decision**: Keep tap targets at Material defaults, add text labels/tooltips,
  preserve readable wrapping, and combine a visual Home/Drawer smoke check with
  widget coverage for Home → Drawer → Messages → Profile route behavior.
- **Rationale**: Flutter's accessibility guidance calls out active interactions,
  screen-reader descriptions, contrast, 48×48 tap targets, and larger scale
  factors. These checks map directly to a UI demonstration where visual polish
  and explainability matter.
- **Sources**:
  - [Flutter accessibility guidance](https://docs.flutter.dev/ui/accessibility)
  - [Flutter accessibility UI design and styling](https://docs.flutter.dev/ui/accessibility/ui-design-and-styling)
