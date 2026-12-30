# SCORELY

Flutter mobile application (Android) built with Dart and a clean feature-first architecture.

## Tech Stack

- **Flutter** `3.50.4` / **Dart** `3.14.4`
- **State management:** `provider`
- **Navigation:** `go_router`
- **Local storage:** `shared_preferences`
- **Typography & icons:** `google_fonts`, `lucide_icons_flutter`
- **UI:** `material_ui` (Material 3, light & dark themes)

## Project Structure

```text
scorely/
├── android/                           # Android platform project (label: SCORELY)
├── assets/
│   ├── icons/                         # App & UI icons
│   └── images/                        # Static images
├── lib/
│   ├── main.dart                      # App bootstrap & SharedPreferences init
│   ├── app/
│   │   ├── app.dart                   # Root ScorelyApp (MultiProvider + MaterialApp.router)
│   │   ├── router/
│   │   │   ├── app_router.dart        # GoRouter configuration
│   │   │   └── app_routes.dart        # Route path constants
│   │   └── theme/
│   │       ├── app_colors.dart        # Brand & surface color tokens
│   │       └── app_theme.dart         # Light & dark Material 3 themes
│   ├── core/
│   │   ├── constants/
│   │   │   └── app_constants.dart     # App metadata, keys & layout tokens
│   │   ├── services/
│   │   │   └── storage_service.dart   # SharedPreferences wrapper
│   │   ├── utils/                     # Shared helpers
│   │   └── widgets/                   # Reusable UI components
│   └── features/
│       └── home/
│           ├── presentation/screens/
│           │   └── home_screen.dart   # Starter home screen with theme toggle
│           └── providers/
│               └── app_state_provider.dart
└── test/
    └── widget_test.dart               # Smoke test for ScorelyApp
```

## Common Commands

```powershell
flutter pub get
flutter analyze
flutter test
flutter run
```
