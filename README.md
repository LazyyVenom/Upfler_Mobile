# UpFler Mobile

> **This repo has moved.** UpFler now lives in one repo: [LazyyVenom/Upfler](https://github.com/LazyyVenom/Upfler), in the [`mobile`](https://github.com/LazyyVenom/Upfler/tree/main/mobile) folder. Please open issues and pull requests there.

The iPhone and Android apps for [UpFler](https://upfler.com), a social habit tracker, plus the Apple Watch companion. It covers habits with streaks and heatmaps, tasks, the focus timer and stopwatch with full-screen pet mode, learnings, the social feed, pets and progress analytics.

For the big picture (what UpFler is, how the repos fit together, and a quickstart for the whole stack) see the project index: [LazyyVenom/Upfler](https://github.com/LazyyVenom/Upfler).

## Tech stack

- Flutter (stable 3.47) and Dart 3.13
- Riverpod for state, go_router for navigation, dio for HTTP
- freezed and json_serializable for models (generated files are committed)
- flutter_secure_storage and shared_preferences for local storage
- Sign in with Apple, and Google sign-in through the API with flutter_web_auth_2
- fl_chart for charts, posthog_flutter for product analytics (optional)
- Apple Watch companion in SwiftUI (`ios/UpflerWatch`), with a complication and a shared Swift package (`ios/UpflerWatchKit`)

## Prerequisites

- [Flutter](https://docs.flutter.dev/get-started/install) on the stable channel, 3.47 or newer (Dart SDK `^3.13.5`, see `pubspec.yaml`)
- For iOS and the watch app: macOS with Xcode. The iOS project uses Swift Package Manager for plugins, so CocoaPods is not needed.
- For Android: Android Studio with the Android SDK, and JDK 17
- A running UpFler API. Run the [backend](https://github.com/LazyyVenom/Upfler_Backend) locally, see its README. Without `API_BASE_URL` the app talks to the production API at `https://api.upfler.com`.

## Local setup

1. Clone the repo and fetch packages:

   ```sh
   git clone https://github.com/LazyyVenom/Upfler_Mobile.git
   cd Upfler_Mobile
   flutter pub get
   ```

2. Start the backend locally and seed it, including the demo data (see the backend README).

3. Run the app against your local API with `--dart-define`:

   ```sh
   # iOS simulator
   flutter run --dart-define=API_BASE_URL=http://localhost:8000

   # Android emulator (10.0.2.2 is the host machine)
   flutter run --dart-define=API_BASE_URL=http://10.0.2.2:8000
   ```

   Debug builds allow plain `http`. Release builds require an `https` API URL.

4. Sign in. Tap "Sign in with password" and use the backend's `demo` user with the password printed by the demo seed, or any account you registered. Google and Apple sign-in need your own OAuth and Apple developer setup on the backend.

### Build-time options

All options are passed with `--dart-define`:

| Name | Default | What it does |
|---|---|---|
| `API_BASE_URL` | `https://api.upfler.com` | Base URL of the API |
| `POSTHOG_KEY` | UpFler's PostHog project key | PostHog project key. Pass an empty value (`--dart-define=POSTHOG_KEY=`) to turn analytics off. |
| `POSTHOG_HOST` | `https://us.i.posthog.com` | PostHog host |
| `APP_ENV` | `production` in release builds, `development` otherwise | Environment name attached to analytics events, for example `test` |

### Running on a real device

- iOS: open `ios/Runner.xcworkspace` in Xcode and pick your own development team (and, if needed, your own bundle identifiers) for the Runner and watch targets.
- Android: debug builds run without any signing setup. Release builds read signing details from `android/key.properties`, which is not in the repo.

### Apple Watch companion

The watch app is built from Xcode with the `UpflerWatch` scheme in `ios/Runner.xcworkspace`. It gets its session and API URL from the paired iPhone app, so start with the phone app signed in.

## Code generation

Models use freezed and json_serializable. After changing a model, regenerate and commit the generated `*.g.dart` and `*.freezed.dart` files:

```sh
dart run build_runner build --delete-conflicting-outputs
```

## Tests and lint

```sh
flutter analyze
dart format --output=none --set-exit-if-changed lib test
flutter test
```

`test/architecture/` contains rule tests that keep feature code on the shared UI library and theme tokens, so `flutter test` fails if they are broken.

Watch logic tests run on macOS:

```sh
swift test --package-path ios/UpflerWatchKit
```

The integration tour in `integration_test/` needs a running simulator or device and an account to sign in with:

```sh
flutter drive --driver=test_driver/integration_test.dart --target=integration_test/app_tour_test.dart \
  --dart-define=TOUR_USER=<username> --dart-define=TOUR_PASSWORD=<password>
```

## Project structure

```text
lib/
  main.dart           entry point
  app/                app widget, bootstrap, router, splash and error screens
  core/               API client, config (Env), session, storage, analytics, models, watch bridge
  features/<feature>/ habits, tasks, timer, learnings, feed, social, pets, gamification, progress, profile, ...
                      each with data/, models/, providers/, screens/ and widgets/ as needed
  shared/
    layout/           app shell, bottom navigation, nativeRoute()
    theme/            design tokens, colors, typography, accents
    widgets/          the UI library (Ui* widgets)
    utils/            shared helpers
  dev/                UI kit preview screen
test/                 unit, widget and architecture tests
integration_test/     integration tour
android/              Android project
ios/                  iOS project, Apple Watch app (UpflerWatch), complication and UpflerWatchKit package
assets/               fonts
```

## Contributing and security

- Read [CONTRIBUTING.md](CONTRIBUTING.md) before opening a pull request. It covers the routing and UI library conventions.
- Report vulnerabilities privately as described in [SECURITY.md](SECURITY.md). Please don't open public issues for them.

## License

UpFler Mobile is licensed under the [GNU Affero General Public License v3.0](LICENSE) (`AGPL-3.0-only`).
