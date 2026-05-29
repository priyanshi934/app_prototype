# Valkryia

**PMOS Prediction & Management** — a production-grade Flutter prototype by Biocanvas.

## Features

- Branded splash, welcome, auth (login/signup)
- 5-step onboarding with Provider state management
- Dashboard with health snapshot and quick actions
- PMOS risk score gauge screen
- AI health chat companion
- Bottom navigation: Home, Chat, Insights, Profile

## Getting started

```bash
flutter pub get
flutter run
```

## Design system

Colors, typography (DM Sans + Playfair Display via Google Fonts), and spacing live under `lib/theme/`.

## Navigation

Routes are defined in `lib/routes.dart` using `go_router`.
