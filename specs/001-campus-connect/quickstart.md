# Quickstart: Campus Connect Demo

## Prerequisites

- Flutter SDK installed and available as `flutter`.
- A connected mobile device/emulator, or a desktop/web Flutter target for a
  smoke run.

## Setup and static validation

From the repository root:

```bash
flutter pub get
dart format --output=none --set-exit-if-changed .
flutter analyze
flutter test
```

Expected result: formatting exits 0 without changes, analysis reports no
issues, and the widget test suite passes.

## Manual acceptance walkthrough

1. Run `flutter run -d <available-device>`.
2. Confirm the home screen shows the Campus Connect title, welcome content,
   chat action, and profile action.
3. Tap the hamburger icon. Confirm a labeled drawer opens.
4. Tap Messages. Confirm the drawer closes and at least four rows show avatars,
   names, previews, and timestamps. Scroll the list and use the app-bar back
   action.
5. Tap the profile icon. Confirm the profile avatar, full name, email, and
   biography are visible, then use the app-bar back action to return Home.
6. Reopen the drawer and choose Profile. Confirm the same destination opens.
7. With the drawer open, tap the scrim or back action. Confirm it closes without
   changing the current screen.
8. Repeat at a narrow mobile width and with larger text scaling. Confirm no
   horizontal overflow or clipped required field.

## Scope check

The app should show only local sample data. No network request, sign-in flow,
database, Firebase service, or real-time message behavior should be needed to
complete the walkthrough.
