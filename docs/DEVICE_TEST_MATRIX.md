# Device Test Matrix — RabTech Task 03

Only mark a test as passed after performing it on the stated environment.

| Test | Environment / action | Status | Evidence / notes |
|---|---|---|---|
| Onboarding screen | Chrome, supplied screenshot | Passed (shown) | `screenshots/05_onboarding.webp` |
| Home Feed | Opened Home Feed | Passed (user-confirmed; screenshot supplied) | `screenshots/04_home_feed.webp` |
| Item Details | Opened Item Details | Passed (user-confirmed; screenshot supplied) | `screenshots/03_item_details.webp` |
| Profile | Opened Profile | Passed (user-confirmed; screenshot supplied) | Profile screenshots |
| Dark mode | Enabled in Profile | Passed (shown) | `screenshots/01_profile_dark_mode.webp` |
| Light mode | Disabled dark mode | Passed (shown) | `screenshots/02_profile_light_mode.webp` |
| Web build | `flutter build web` | Passed (user-reported) | Terminal output: `Built build\web` |
| Static analysis | `flutter analyze` | Completed; 13 info notices, no errors shown | Notices include import deprecation and const suggestions |
| Automated tests | `flutter test` | Not yet verified | Run from project root |
| Mobile viewport | Narrow phone viewport | Not yet verified | Capture screenshot and check overflow |
| Tablet viewport | Tablet-width viewport | Not yet verified | Capture screenshot and check navigation/layout |
| Page transitions | Navigate between screens | Not yet verified | Observe transitions on target device |
| Micro-interactions | Exercise interactive controls | Not yet verified | Record actual behavior |

## Responsive verification procedure

1. Open the app in Chrome and enable DevTools device emulation.
2. Test a narrow phone width (for example, 360–390 CSS pixels).
3. Test a tablet width (for example, 768 CSS pixels).
4. Check for horizontal scrolling, clipped text, overlapping controls, and unreachable navigation.
5. Capture screenshots at each width and add them to `screenshots/`.
6. For Android-device verification, connect a physical device or emulator and run `flutter devices` followed by `flutter run -d <device-id>`.
