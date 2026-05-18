# SaveStreak — Gamified Personal Finance (Flutter)

A modern dark-themed Flutter app that turns saving money into a daily habit using streaks, badges, and XP. Includes an automated expense tracker that intercepts bank SMS notifications on Android.

## Features

- **Dashboard** — Daily savings goal, monthly target, circular progress indicator, "Mark as Saved" action that increments the streak and persists to SQLite.
- **Automated Expense Tracker (Android only)** — Native Kotlin `BroadcastReceiver` listens for incoming SMS, a regex-based parser pulls out amounts (keywords: *debited, spent, paid, Rs., INR, ₹*), and the data is forwarded to Flutter via `MethodChannel`.
- **Trip Estimator** — Compute fuel cost from distance, mileage and fuel price.
- **Rewards & Gamification** — Profile tab with streak counter, XP, and Bronze/Silver/Gold badges.
- **AI Chatbot Shell** — Floating action button opens a chat UI with mocked financial-coach responses.

## Tech Stack

- Flutter (Dart)
- Provider for state management
- `sqflite` for local storage
- Native Android Kotlin (`MainActivity.kt` + `SmsReceiver.kt`) bridged through `MethodChannel`

## Getting Started

```bash
flutter pub get
flutter run
```

> Open the project in **Android Studio** for first-time SMS permission setup. iOS does **not** support SMS interception — that feature is Android-only.

## Project Structure

```
savestreak/
├── pubspec.yaml
├── android/app/src/main/
│   ├── AndroidManifest.xml
│   └── kotlin/com/savestreak/app/
│       ├── MainActivity.kt
│       └── SmsReceiver.kt
└── lib/
    ├── main.dart
    ├── theme/app_theme.dart
    ├── models/
    ├── providers/
    ├── services/
    ├── screens/
    └── widgets/
```

## Permissions

The Android manifest requests:
- `RECEIVE_SMS`
- `READ_SMS`

These are requested at runtime via `permission_handler` before the SMS listener is registered.
