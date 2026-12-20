# RabTech Academy — Task 03: Responsive Mobile UI

A Flutter application for the **Responsive Mobile UI & Custom Component Architecture** task.

## Screens

1. Onboarding
2. Home Feed / Discover
3. Item Details
4. User Profile

## UI implementation

- Reusable widgets and a separated screen/theme structure
- Centralized theme configuration with light and dark appearances
- Profile-level dark-mode switch
- Responsive navigation layout for different available widths
- Animated screen transitions and interactive controls

## Project structure

```text
lib/
├── main.dart
├── screens/
│   ├── app_shell.dart
│   ├── onboarding_screen.dart
│   ├── home_screen.dart
│   ├── details_screen.dart
│   └── profile_screen.dart
├── theme/
│   └── app_theme.dart
└── widgets/
    ├── feature_card.dart
    └── section_heading.dart
docs/
└── DEVICE_TEST_MATRIX.md
screenshots/
```

## Run locally

Install Flutter, then run:

```bash
flutter pub get
flutter run
```

To enable/build the web target:

```bash
flutter create . --platforms web
flutter build web
```

The generated web output is in `build/web/`; it is normally excluded from source control.

## Verification record

- `flutter build web`: user reported successful output, `Built build\web`.
- `flutter analyze`: completed with 13 informational notices and no errors in the supplied terminal output.
- Onboarding, Home Feed, Item Details, Profile, and light/dark mode: user confirmed these checks passed.
- Automated tests (`flutter test`): not yet verified.
- Narrow mobile and tablet viewport checks: not yet verified.

See [DEVICE_TEST_MATRIX.md](docs/DEVICE_TEST_MATRIX.md) for the current test record and [screenshots/](screenshots/) for supplied UI evidence.

## Submission note

This repository should contain the complete Flutter source. Do not commit generated `.dart_tool/` or `build/` folders. Update the test matrix only after performing the corresponding checks.
