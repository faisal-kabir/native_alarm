# CLAUDE.md — Eala (native_alerm)

Instructions for Claude working on this repo. They hold no matter which Claude account or computer is used.
**`README.md` is the mandatory blueprint: read it before any feature work.** Where `docs/flutter-clean-architecture-bloc-bangla.md` samples differ from README (manual `sl`, Navigator, Dio, hard-coded strings), README wins. When a new project-wide convention is introduced, update README.

## How to work with the user
- **Always reply in Bengali script (বাংলা লিপি)**, every reply and every bit of feedback. Never use romanized Banglish or English, even when the user writes that way. Code, file names and identifiers stay as they are.
- **Never `git commit` or `git push`**, and never offer a commit/PR button, even if a request says "commit". The user reviews, commits and pushes. Leave changes uncommitted and say so.
- Verify in the running app on the **iOS Simulator only**. Never launch the Android emulator (`flutter build apk` to check it compiles is fine).
- Make minimal changes and never break existing features, especially the native alarm channels (Android and iOS must stay identical). Don't refactor the older alarm pages unless asked.
- Don't start auth or subscription work unprompted. The user says when.

## Architecture (details in README)
- Feature-based Clean Architecture: data / domain / presentation. Domain is pure Dart. DataSources throw; RepositoryImpl converts to `Either<Failure, T>` (dartz). BLoC only calls UseCases.
- DI: get_it locator named `instance`, registrations by injectable (`dart run build_runner build --delete-conflicting-outputs`). Provide BLoCs as `instance<XBloc>()..add(InitEvent())`.
- Local-first with **drift** (never isar, hive or raw sqflite) + flutter_secure_storage. One `AppDatabase` in `lib/core/database/app_database.dart`. On any schema change, bump `schemaVersion` and add an `onUpgrade` step.
- UI: `AppColor`, `AppTheme` (`appTheme(context).textTheme...copyWith`), `AppConstant`, `Dimension`. ScreenUtil everywhere (`.r` for squares). All strings in `lib/l10n/app_en.arb` via `appLanguage(context)`. FlutterGen `Assets`. Targets Android + iOS only.
- **Routing:** go_router only. Every route uses `pageBuilder: (context, state) => appPage(state, const XPage())` (push right→left, pop left→right). Never a plain `builder:` and never a per-page transition.

## Reuse, size and clean code
- Reuse existing widgets and animations; extend them with an option, never write a parallel copy. Check README §13 and `lib/core/widgets/` first (e.g. `RiseIn`, `SlidingBorderScope`, `AnimatedSelectList`, `PillButton`, `showAppSheet`, `showChoiceSheet`, `showTextSheet`, `showAppAlert`, `ListGroup`).
- Add an asset only when a screen uses it; copy just the files the screen references. Keep one copy of each icon shape. Prefer SVG. Exception: keep `assets/logo.png` (launcher-icon source).
- Remove code that changes nothing (framework defaults, unused args, unsupported platforms, debug leftovers) on your own, unasked.
- Animations must be cheap: FadeTransition over Opacity, RepaintBoundary around per-frame painters, skip controllers under reduce-motion, dispose everything (README "Animation performance rules").

## Server data
- Content that lives in Supabase (areas of life, tones, voices, sounds, suggestions, their colours and icons) is **never hard-coded or mocked**: no enums, arb labels or bundled icons for it. Model it as plain data fields.
- Rows hold file **paths**, not URLs. Always build URLs through `mediaUrl(path)` (`lib/core/network/media_url.dart`, base = `AppConstant.baseUrl`).

## Never lose user data (very important)
- Anonymous → Google/Apple: only `linkIdentityWithIdToken` (keeps the UUID). Never `signInWithIdToken`/`signInWithOAuth` while anonymous. If the identity already belongs to another user, merge via `start_account_merge()` / `finish_account_merge(ticket)`. Never discard data.
- **Warn an anonymous user with a clear confirmation dialog before sign-out AND before "Delete account"**, offering Sign In first.
- auth.users triggers must update the SAME `user` row (matched by `auth_user_id`). Never run destructive SQL on user data without an explicit go-ahead.
- Test every auth flow for "same user.id before and after".

## Firebase
- Project `eala-01`: Crashlytics, Analytics, FCM + flutter_local_notifications. The FCM token is the global `fcmToken` (`lib/core/notification/fcm_token.dart`), written to the `user` row when it changes.
- `Runner.entitlements` is intentionally NOT in the project: don't add it back until the user finishes the Apple-side push steps.

## Design screens
The user sends Dart screens exported from the prototype at `~/StudioProjects/Backend/alarm-app`. Convert each one per README "Converting Design Code", reuse the common widgets, and check it on the simulator against the design. Ask when navigation or tap behaviour is unclear.
