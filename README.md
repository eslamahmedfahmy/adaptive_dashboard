# Adaptive Dashboard

A finance dashboard UI built with Flutter that re-lays out for **mobile, tablet and desktop**. One codebase, three layouts, driven by width breakpoints.

[![Flutter CI](https://github.com/eslamahmedfahmy/adaptive_dashboard/actions/workflows/flutter.yml/badge.svg)](https://github.com/eslamahmedfahmy/adaptive_dashboard/actions/workflows/flutter.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

## Demo

https://github.com/eslamahmedfahmy/adaptive_dashboard/raw/main/docs/adaptive-demo.mp4

The clip is a web build whose browser window is resized from 1500 px down to 360 px and back. [`docs/adaptive-demo.mp4`](docs/adaptive-demo.mp4)

| Desktop (1440 px) | Tablet (1000 px) |
| --- | --- |
| ![Desktop](docs/screenshots/desktop.png) | ![Tablet](docs/screenshots/tablet.png) |

| Mobile (390 px) | Mobile drawer |
| --- | --- |
| <img src="docs/screenshots/mobile.png" width="300" alt="Mobile"> | <img src="docs/screenshots/mobile-drawer.png" width="300" alt="Mobile drawer"> |

## How the layout adapts

| Width | Layout | Navigation |
| --- | --- | --- |
| below 750 px | `MobileLayout`, single column | app bar with a drawer |
| 750 to 1499 px | `TabletLayout` | permanent side menu |
| 1500 px and up | `DesktopLayout` | permanent side menu, wide content |

`AdaptiveLayout` (`lib/common/widgets/adaptive_layout.dart`) picks the layout. Sizes and fonts scale through helpers in `lib/common/helpers/`, and the font scale is clamped to 80% to 120% so text stays readable.

## Features

- All Expenses cards (balance, income, expenses) with a period dropdown
- Quick Invoice form with a latest-transaction carousel
- Income and wallet charts (`fl_chart`)
- Drawer and side menu with state in `DrawerCubit`
- SVG icons through `flutter_svg`

All data is hard-coded demo data. There is no backend and no network access.

## Project structure

```
lib/
  common/        helpers, models, styles, shared widgets (AdaptiveLayout)
  features/
    dashboard/
      cubits/    ExpensesCubit, CardCubit, DrawerCubit, chart cubits
      layers/    mobile, tablet and desktop layouts
      views/     billing, wallet and drawer views
test/            unit and widget tests
```

State management is `flutter_bloc` (Cubits).

## Run it

```bash
flutter pub get
flutter run -d chrome      # or any device
flutter test
flutter analyze
```

## Verification

What was checked, and how:

- `flutter analyze`: no issues.
- `flutter test`: 16 tests pass. They cover the breakpoint logic (below 750, from 750, from 1500), the scale and font helpers, `ExpensesCubit`, `DrawerCubit`, and a smoke test that pumps the whole app at 420, 900 and 1700 px with the real Montserrat font loaded and expects no exceptions.
- `flutter build web --release` succeeds locally. The screenshots and the video come from that build, in Chrome.
- CI (`.github/workflows/flutter.yml`) runs analyze, test, a web build and a debug APK build on every push and pull request.

What was **not** verified:

- The app was not run on a physical Android or iOS device or an emulator. The Android build is only checked by CI.
- Windows, macOS and Linux builds were not built.
- The layouts were reviewed at the widths shown above, not at every possible size.

## Notes on the modernization

- Updated to current Flutter and refreshed dependencies (`flutter_bloc` 9, `fl_chart` 1.x), and fixed deprecation warnings.
- Android moved to Kotlin DSL Gradle files and a newer Gradle wrapper.
- Removed `device_preview`. Version 3.0.0 does not compile on current Flutter.
- The logo slot in the drawer shows a grey image placeholder by design of the original UI.

## License

[MIT](LICENSE)
