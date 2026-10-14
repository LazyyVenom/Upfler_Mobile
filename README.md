# Upfler mobile

Flutter client for Upfler.

## Run

```sh
flutter pub get
flutter run --dart-define=API_BASE_URL=http://localhost:8000
```

## Test

```sh
flutter analyze
dart format --output=none --set-exit-if-changed lib test
flutter test
```
