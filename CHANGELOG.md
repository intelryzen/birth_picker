## 2.0.0

- **BREAKING**: Migrates from `package:flutter/material.dart` and `package:flutter/cupertino.dart` to standalone `package:material_ui` and `package:cupertino_ui` packages.
  If your app has not migrated yet, see [Using migrated dependencies in an unmigrated app](https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui#using-migrated-dependencies-in-an-unmigrated-app).
- **BREAKING**: Bumped minimum SDK requirements to Dart `^3.12.0` and Flutter `>=3.47.0` (minimum iOS deployment target is now 15.0).
- Fixed an issue where `locale` was applied only to the input fields while platform date pickers (`showDatePicker` and `CupertinoDatePicker`) remained in English ([#3](https://github.com/intelryzen/birth_picker/issues/3)).
- Added dynamic locale synchronization when `BirthPicker.locale` or the ancestor `Localizations` changes at runtime.
- Added `yearHintText`, `monthHintText`, `dayHintText`, and `hintStyle` parameters to customize field placeholders and their styling ([#1](https://github.com/intelryzen/birth_picker/issues/1)).
- Improved and expanded localized date format placeholders across 60+ locale tags while preserving East Asian (`ko`, `ja`, `zh`) unit labels ([#2](https://github.com/intelryzen/birth_picker/issues/2)).

## 1.2.0

- replaced `decoration` parameter with `decorationBuilder`.

## 1.1.3

- unfocusOnFinish parameter added.

## 1.1.2+1

- Hotfix onChanged

## 1.1.2

- Support initialDate, minimumDate, and maximumDate parameters.

## 1.1.1+1

- Update docs.

## 1.1.1

- Set `intl` version range to `>=0.18.0 <0.21.0` to ensure compatibility with various versions.

## 1.1.0

- Add support for Web

## 1.0.0+1

- Formatted code

## 1.0.0

- Add auto-formatting for date separators
- Remove deprecated `spacing` parameter

## 0.0.6

- Fix formatting

## 0.0.5

- Update Readme

## 0.0.4

- Incorrect Locale Error Handling
- Add comments for parameters

## 0.0.3

- Set minimum Dart SDK version to 3.0.0

## 0.0.2

- Update Readme

## 0.0.1

- Initial release