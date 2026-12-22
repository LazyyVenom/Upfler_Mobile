# Contributing to UpFler Mobile

Thanks for helping out. This repo holds the iPhone and Android apps and the Apple Watch companion. For how it fits with the API and the website, and where to open issues, see the [project index](https://github.com/LazyyVenom/Upfler).

## Set up

Follow the [local setup in the README](README.md#local-setup): install Flutter, run `flutter pub get`, start the backend locally, then `flutter run --dart-define=API_BASE_URL=http://localhost:8000`.

## Branches

- Branch off `master` and keep one change per branch.
- Use a short prefix that says what the branch is: `feat/`, `fix/`, `chore/`, `docs/`, `refactor/`, for example `feat/focus-fullscreen` or `fix/streak-badge`.

## Commits

- Short, plain, imperative subject lines, for example `Add theme tokens` or `Fix habit log sheet keyboard`.
- Keep each commit focused. Don't mix formatting-only changes with behavior changes.
- Never commit `.env` files, `android/key.properties`, keystores, keys or tokens.

## Conventions

### Routing

- Build pages with `nativeRoute()` from `lib/shared/layout/native_route.dart`, not a plain `GoRoute(builder: ...)`. `nativeRoute()` builds a `MaterialPage`, which keeps the native iOS swipe-back gesture working.
- Each feature exposes its routes from a `<feature>_routes.dart` file (for example `features/habits/habits_routes.dart`), and `lib/app/router.dart` wires them together.

### UI library and theme

- Feature, app and layout code uses the shared UI library in `lib/shared/widgets/` (`UiButton`, `UiInput`, `UiCard`, `UiCheckbox`, `UiSwitch`, `UiListRow`, `UiDivider`, `UiChip`, ...) instead of raw Material widgets such as `ElevatedButton`, `TextField`, `Card`, `ListTile` or `InkWell`.
- Use `showUiSheet` and `showUiConfirm` instead of `showDialog` and `showModalBottomSheet`.
- Colors come from the theme tokens (`context.ui.<token>` from `lib/shared/theme/`). Don't use `Colors.*`, `Color(0x...)` or ad-hoc `TextStyle(...)` in feature code. Raw color values belong only in `lib/shared/theme/`.
- Spacing and radii use the tokens too: no numeric literals in `EdgeInsets`, `SizedBox` heights and widths, or `BorderRadius.circular`.
- These rules are checked by `test/architecture/ui_library_rules_test.dart`, so `flutter test` fails when they are broken.
- No emojis and no gradients in the UI. Copy should match the website's wording.

### State, data and models

- State uses flutter_riverpod (`Notifier` and `AsyncNotifier`, without provider code generation). HTTP uses dio. Navigation uses go_router.
- Models use freezed and json_serializable. Run `dart run build_runner build --delete-conflicting-outputs` after changing one, and commit the generated `*.g.dart` and `*.freezed.dart` files.
- Feature folders follow `lib/features/<feature>/` with `data/`, `models/`, `providers/`, `screens/` and `widgets/` as needed.

### Code style

- Follow `analysis_options.yaml` (flutter_lints plus rules such as `prefer_const_constructors`, `prefer_final_locals`, `prefer_single_quotes`, `require_trailing_commas`, `avoid_print`, `unawaited_futures`).
- Use `const` constructors wherever possible. Don't use `print` or `debugPrint`.
- File names are snake_case, with one public widget per file where it makes sense.
- Prefer clear names over comments. Don't leave commented-out code.
- Add tests for your change: unit tests for logic, widget tests for widgets and screens.

## Before you open a pull request

Run the tests and lint, and make sure they all pass:

```sh
flutter analyze
dart format --output=none --set-exit-if-changed lib test
flutter test
```

If you changed the watch app or `ios/UpflerWatchKit`, also run:

```sh
swift test --package-path ios/UpflerWatchKit
```

## Pull requests

- Open the PR against `master`.
- Give it a short title and a description of what changed and why. Link the issue if there is one.
- For UI changes, add screenshots, in light and dark mode if the change affects both.
- Keep PRs small. Large changes are easier to review when split up.

## Reporting bugs and security issues

- Bugs and feature ideas: open an issue in this repo, or in the [index repo](https://github.com/LazyyVenom/Upfler/issues) if you're not sure which repo it belongs to.
- Security issues: don't open an issue. Follow [SECURITY.md](SECURITY.md).

By contributing, you agree that your contributions are licensed under the [AGPL-3.0](LICENSE).
