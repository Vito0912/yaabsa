# General

While developing, make sure you have a sperate process with the following command running to automatically generate code (for Providers and Database models):

```bash
dart run build_runner build; dart fix lib --apply; flutter gen-l10n; dart format lib
```

This is recommended as this will be checked if you open a pull request.

## Android

You need to build and run the app via the `auto` flavor. This can be done through the command line with `flutter run --flavor auto -d <device_id>` or through your IDE by selecting the correct flavor in the run configuration.

## Running/Building iOS

Install Flutter on your Mac: <https://docs.flutter.dev/get-started/install/macos/mobile-ios>

> [!NOTE]
> Note when installing cocoapods that you might want to use brew instead if you run into problems.

Then go into the ios directory and run `pod install`

## Web

To run and debug the web app locally, you need to first download the required SQLite3 WASM binary and the Drift Web Worker script.
Run the following commands from the project root to download them:

```bash
curl -L https://github.com/simolus3/drift/releases/latest/download/drift_worker.js -o web/drift_worker.js
curl -L https://github.com/simolus3/sqlite3.dart/releases/latest/download/sqlite3.wasm -o web/sqlite3.wasm
```

Afterward, you can run and debug the app via:

```bash
flutter run -d chrome --web-port 8080 --wasm
```

Or build the production-ready WebAssembly build:

```bash
flutter build web --wasm
```

Please note that you need to add `http://localhost:8080` to the list of allowed origins in ABS.

## Building

Building and packaging for the different platforms is done through GitHub Actions. Sadly, using fastforge was no longer possible because it had known issues that were not fixed for well over a year and, in general, it lacked some features, such as being able to run commands after pubb get, which were needed. Sadly, this means there is no easy way to build it, other than running the scripts respectivley. Always check them before running!

The files used to build and package the application, found in the packaging folders, are still heavily inspired by fastforge though.

## Translations

Translations use Flutter's built-in `gen_l10n` with `.arb` files stored in `l10n/` (`app_en.arb` is the template) and generated code in `lib/l10n/generated/`.

When adding or updating translations:
- Include `"@@locale"` in every `.arb` file (for example `"@@locale": "en"`).
- In translated files, `"@@locale"` is the only allowed key starting with `@`.
- In `app_en.arb`, add a clear `"description"` for every key explaining its meaning and UI context.
- In `app_en.arb`, define `"type"`, `"description"`, `"example"`, and `"format"` (when applicable) for every placeholder.
- Use ICU `plural` and `select` syntax inside `.arb` files instead of building singular/plural strings in Dart.
- Regenerate localization classes after editing `.arb` files:

```bash
flutter gen-l10n
```
