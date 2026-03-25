# Astro Con Murena

Production-level Flutter Android app — strict Clean Architecture, feature-based structure, Riverpod, GoRouter.

## Stack

- **Flutter** + **Dart**
- **State management:** Riverpod
- **Routing:** GoRouter
- **Architecture:** Clean Architecture + feature-based modules

## Project structure

```
lib/
├── main.dart
├── core/
│   ├── constants/       # App & route constants
│   ├── contracts/       # Cross-cutting service contracts (AI, Payment, Notification)
│   ├── providers/       # App-wide Riverpod providers (e.g. theme)
│   ├── router/          # GoRouter configuration
│   ├── theme/           # Light & dark themes, colors
│   ├── utils/           # Logger, validators, helpers
│   └── widgets/         # Shared widgets (loading, error view, feature placeholder)
├── features/
│   ├── splash/          # presentation/
│   ├── auth/            # domain/ (entities, repository), data/ (datasources, repo impl), presentation/ (screens, providers)
│   ├── home/
│   ├── astrology/
│   ├── ai_questions/
│   ├── consultations/
│   ├── chat/
│   ├── payments/
│   ├── profile/
│   ├── settings/
│   ├── admin/
│   ├── courses/
│   └── books/
└── l10n/                # ARB files; generated code in l10n/generated/
```

### Clean Architecture (auth feature)

- **Domain:** `UserEntity` (single source of truth), `AuthRepository` (interface). No dependencies on other layers.
- **Data:** `AuthDataSource` (interface), `StubAuthDataSource`, `AuthRepositoryImpl` (depends only on `AuthDataSource`, returns `UserEntity`).
- **Presentation:** Screens and `auth_providers.dart` (exposes `AuthRepository` and `currentUserProvider`; depends on domain only for types).

App-wide contracts (AI, Payment, Notification) live in `core/contracts/`; implement them in feature data layers or dedicated modules.

## Run (Android)

```bash
cd astro_con_murena
flutter pub get
flutter run
```

## Next steps

1. **Auth:** Replace `StubAuthDataSource` in `features/auth/data/datasources/` with a real implementation (e.g. Firebase); keep using `AuthRepository` in UI via `auth_providers.dart`.
2. **Contracts:** Implement `AiService`, `PaymentService`, `NotificationService` from `core/contracts/` and register via Riverpod in the appropriate features.
3. **L10n:** Use `AppLocalizations.of(context)!` after `flutter gen-l10n`; set `localizationsDelegates` and `supportedLocales` on `MaterialApp.router`.
4. **Features:** Add domain + data + presentation for each feature using the auth feature as the template.

## Configuration

- **Theme:** `lib/core/theme/` — light/dark in `AppTheme` and `AppColors`.
- **Routes:** `lib/core/constants/route_names.dart` and `lib/core/router/app_router.dart`.
- **L10n:** `l10n.yaml` at project root; ARB files in `lib/l10n/`.
