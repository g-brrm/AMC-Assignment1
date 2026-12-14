<!--
Sync Impact Report
- Version change: template → 1.0.0
- Modified principles: replaced all five template placeholders with project rules
- Added sections: UI and platform constraints; development workflow
- Removed sections: none
- Follow-up TODOs: none
-->

# Campus Connect Flutter Demo Constitution

## Core Principles

### I. Beginner-Readable Implementation

The app MUST favor clear, local Flutter code over abstractions that hide the
learning objective. Each screen and interaction MUST be understandable by a
beginner reading the project in sequence. Dependencies MUST remain limited to
the Flutter SDK unless a requirement cannot be met with built-in widgets.

### II. Material UI Consistency

The app MUST use Material 3 components and a shared theme for color, type,
shape, and spacing. Screens MUST establish one clear primary action, preserve a
predictable visual hierarchy, and reuse existing widgets before introducing a
custom component.

### III. Accessible Interaction

Every interactive control MUST perform a visible action or explain why it is
unavailable. Icon-only controls MUST include a tooltip or semantic label. Taps
MUST meet practical mobile target sizes, text MUST remain readable at larger
scale factors, and the UI MUST not rely on color alone to communicate state.

### IV. Local Sample Data Only

The demo MUST use hardcoded sample data and local navigation state. It MUST NOT
add a backend, database, Firebase, external API, authentication, or real-time
messaging behavior. Any feature beyond the requested home, drawer, chat, and
profile flows requires an explicit scope decision.

### V. Verified, Small Changes

Before a feature is reported complete, the project MUST pass formatting,
analysis, and available tests, and the core navigation flows MUST be exercised
manually when a Flutter target is available. Changes MUST stay within the
feature scope; known unverified areas and runtime limitations MUST be reported.

## UI and Platform Constraints

The implementation MUST target a standard Flutter mobile app using built-in
Material widgets such as `MaterialApp`, `Scaffold`, `AppBar`, `Drawer`,
`ListTile`, `ListView`, `CircleAvatar`, `IconButton`, and `Navigator`. Layouts
MUST be responsive for narrow mobile widths and MUST avoid intentional
horizontal overflow. The project MUST remain free of secrets and network
configuration.

## Development Workflow

Work MUST proceed through a written feature specification, implementation plan,
task list, implementation pass, and convergence review. Requirements and
design artifacts live under `specs/<feature>/`. Code changes MUST be focused and
reviewable, and each task MUST be marked complete only after its result is
verified.

## Governance

This constitution governs the feature artifacts and implementation. Any
exception MUST be documented in the relevant plan with its reason, scope, and
verification impact. Amendments MUST update the version and last-amended date;
major changes remove or redefine a principle, minor changes add or materially
expand guidance, and patch changes clarify wording without changing intent.

Reviews MUST check scope, accessibility, beginner readability, and the required
verification commands before completion.

**Version**: 1.0.0 | **Ratified**: 2026-12-14 | **Last Amended**: 2026-12-14
