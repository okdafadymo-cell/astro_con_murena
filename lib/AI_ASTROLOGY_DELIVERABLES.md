# AI Astrology Assistant — Deliverables Summary

## 1. Folder Structure

```
lib/
├── core/
│   ├── api/
│   │   ├── ai_prompt_config.dart      # System prompt + max 60 tokens
│   │   └── claude_api_client.dart     # Claude API client (teaser-only)
│   ├── payments/
│   │   └── revenue_cat_service.dart   # RevenueCat wrapper
│   └── notifications/
│       └── fcm_service.dart           # FCM token + topics
├── features/
│   ├── ai_insights/
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   │   └── claude_teaser_remote.dart
│   │   │   └── repositories/
│   │   │       └── ai_insights_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   ├── cosmic_teaser.dart
│   │   │   │   └── locked_insight.dart
│   │   │   └── repositories/
│   │   │       └── ai_insights_repository.dart
│   │   └── presentation/
│   │       ├── cubit/
│   │       │   ├── ai_insights_cubit.dart
│   │       │   └── ai_insights_state.dart
│   │       ├── pages/
│   │       │   └── ai_insights_page.dart
│   │       └── ai_insights_feature.dart
│   ├── cosmic_score/
│   │   ├── data/repositories/cosmic_score_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── entities/cosmic_energy_score.dart
│   │   │   └── repositories/cosmic_score_repository.dart
│   │   └── presentation/cubit/
│   │       ├── cosmic_score_cubit.dart
│   │       └── cosmic_score_state.dart
│   ├── compatibility/
│   │   ├── data/repositories/compatibility_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── entities/compatibility_result.dart
│   │   │   └── repositories/compatibility_repository.dart
│   │   └── presentation/cubit/
│   │       ├── compatibility_cubit.dart
│   │       └── compatibility_state.dart
│   └── premium_unlock/
│       ├── domain/entities/offerings.dart
│       └── presentation/pages/paywall_page.dart
└── main.dart  # Routes: /ai-insights, /paywall; init RevenueCat + FCM
```

## 2. AI System Prompt (Claude)

Configured in `lib/core/api/ai_prompt_config.dart`:

- **System prompt:** Mystical astrology assistant; 2–3 short mysterious sentences only; never full interpretations; spark curiosity.
- **Max tokens per teaser:** 60.
- **Model:** `claude-sonnet-4-20250514`.

## 3. Configuration

- **Claude API key:** Pass to `buildAiInsightsFeature(claudeApiKey: 'your-key')` when opening `/ai-insights`. Empty key uses fallback teaser only.
- **RevenueCat:** In `main.dart`, call `RevenueCatService.instance.initialize(apiKeyIos: '...', apiKeyAndroid: '...')`. Empty keys skip configure (no crash).
- **FCM:** `FcmService.instance.initialize()` in main. Use `FirebaseMessaging.onMessageOpenedApp.listen` to navigate to `/ai-insights` or paywall when user taps a notification.

## 4. Monetization Flow

1. **Curiosity:** User opens "AI Cosmic Insights" → sees teaser + locked Love/Career/Financial/Personal sections.
2. **CTA:** "Unlock Full Cosmic Insight" → navigates to `/paywall`.
3. **Paywall:** Subscription ($4.99/mo, $29.99/yr) or one-time $2.99; "Book Astrology Consultation" → `/conmurena`.
4. **Server-side:** Enforce premium gates (e.g. Cloud Functions) before returning full AI content.

## 5. Push Notifications (Cosmic Events)

- Use FCM topics (e.g. `mercury_retrograde`) and send from your server.
- Payload example: `{ "route": "/ai-insights", "event_id": "mercury_retrograde" }`.
- In main, subscribe with `FcmService.instance.subscribeToTopic('cosmic_events')` and handle `onMessageOpenedApp` to push the route.

## 6. Next Steps (Optional)

- **Cosmic Score UI:** Add a screen that uses `CosmicScoreCubit` and shows daily score + locked sub-scores (Love/Career/Money) with "?" until unlocked.
- **Compatibility UI:** Add a screen with date picker for "other person", call `CompatibilityCubit.calculate`, show score; full explanation behind paywall.
- **Onboarding:** Collect time of birth and city of birth (in addition to date); pass to `loadTeaser(birthDate, birthTime, birthCity)` for personalized teasers.
- **Server-side premium check:** Before returning full insight text, verify RevenueCat entitlement in Cloud Functions or your backend.
