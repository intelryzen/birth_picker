# BirthPicker Flutter Package

[![pub package](https://img.shields.io/pub/v/birth_picker.svg)](https://pub.dartlang.org/packages/birth_picker)
[![Score](https://img.shields.io/pub/points/birth_picker?label=Score&logo=dart)](https://pub.dartlang.org/packages/birth_picker/score)
[![Platform](https://img.shields.io/badge/Platform-Android%20|%20iOS%20|%20macOS%20|%20Web%20|%20Windows%20|%20Linux%20-blue.svg?logo=flutter)](https://pub.dartlang.org/packages/birth_picker)
![GitHub stars](https://img.shields.io/github/stars/intelryzen/birth_picker)
![GitHub forks](https://img.shields.io/github/forks/intelryzen/birth_picker)
![GitHub issues](https://img.shields.io/github/issues/intelryzen/birth_picker)
![GitHub pull requests](https://img.shields.io/github/issues-pr/intelryzen/birth_picker)

A customizable date picker widget for Flutter applications, designed specifically for selecting birth dates. It offers a seamless user experience by supporting platform-specific date pickers (Cupertino for iOS and Material for Android) and customizable UI components.

![Simulator Screen Recording](https://github.com/intelryzen/birth_picker/blob/main/screenshots/demo.gif?raw=true)

| **Keyboard Input Example**              | **iOS Date Picker Example**               | **Android Date Picker Example**            |
|-----------------------------------------|------------------------------------------|-------------------------------------------|
| ![s1](https://github.com/intelryzen/birth_picker/blob/main/screenshots/keyboard-example.png?raw=true) | ![s2](https://github.com/intelryzen/birth_picker/blob/main/screenshots/ios-example.png?raw=true) | ![Screenshot3](https://github.com/intelryzen/birth_picker/blob/main/screenshots/android-example.png?raw=true) |

## Features
- Supports both **iOS-style** (Cupertino) and **Android-style** (Material) date pickers.
- Auto-formats date fields (**year**, **month**, **day**) and validates input.
- Supports **localization** with customizable date field order.
- **Flexible input options**:  
  - Allows users to enter the date directly using the keyboard.  
  - Provides an **icon button** to easily select the date using a platform-specific date picker.

## Installation
1. Add the following line to your `pubspec.yaml` under `dependencies`:
    ```yaml
    birth_picker: ^1.1.1
    ```
2. Run the following command to install the package:

    ```bash
    flutter pub get
    ```
3. Import it:
    ```dart
    import 'package:birth_picker/birth_picker.dart';
    ```
    
## Usage
Before using the `BirthPicker` widget, **initialize date formatting** by calling `initializeDateFormatting()` in your `main` function, as it depends on the **[intl](https://pub.dev/packages/intl)** package for handling localized date formats:

```dart
import 'package:birth_picker/birth_picker.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting(); // Important: Initialize date formatting
  runApp(const MyApp());
}
```

### Localization
`BirthPicker` localizes **both** the inline input fields and the platform calendar popup (`showDatePicker` / `CupertinoDatePicker`):
- Pass `locale` directly (e.g., `BirthPicker(locale: 'ru_RU')` or `'ko_KR'`) to force a specific locale on an individual widget.
- When `locale` is omitted, `BirthPicker` follows your app's `Localizations` locale (when `GlobalMaterialLocalizations.delegates` / `GlobalCupertinoLocalizations.delegates` and `supportedLocales` are configured on `MaterialApp` / `CupertinoApp`), or falls back to the device's system locale automatically.

## Props
| **Props**           | **Types**                               | **Default** | **Description**                                                                                      |
|---------------------|-----------------------------------------|-------------|------------------------------------------------------------------------------------------------------|
| `decorationBuilder` | `BoxDecoration? Function(bool)?`        |             | Builder for the widget container decoration; receives `isFocused`.                                   |
| `padding`           | `EdgeInsets?`                           |             | Padding for the entire widget.                                                                       |
| `focusColor`        | `Color?`                                |             | Background color of the active field when focused.                                                   |
| `focusPadding`      | `EdgeInsets?`                           |             | Padding around each field segment.                                                                   |
| `textStyle`         | `TextStyle?`                            |             | Text style for entered values and date separators.                                                   |
| `hintStyle`         | `TextStyle?`                            | `textStyle` | Text style for empty field hints (placeholders).                                                     |
| `yearHintText`      | `String?`                               |             | Custom hint text for the year field (overrides the localized year label).                            |
| `monthHintText`     | `String?`                               |             | Custom hint text for the month field (overrides the localized month label).                          |
| `dayHintText`       | `String?`                               |             | Custom hint text for the day field (overrides the localized day label).                              |
| `locale`            | `String?`                               |             | Locale for date formatting, field order, hints, and calendar popup (e.g., `"en_US"`, `"ko_KR"`).    |
| `autofocus`         | `bool`                                  | `false`     | Whether the first field should receive focus automatically on load.                                  |
| `unfocusOnFinish`   | `bool`                                  | `true`      | Whether to unfocus automatically once the last field is filled.                                      |
| `icon`              | `Widget?`                               |             | Custom icon displayed next to the input fields.                                                      |
| `iconColor`         | `Color?`                                |             | Color of the calendar icon button.                                                                   |
| `iconSize`          | `double`                                | `20`        | Size of the calendar icon button.                                                                    |
| `initialDate`       | `DateTime?`                             |             | Initial date displayed in the picker fields.                                                         |
| `minimumDate`       | `DateTime?`                             |             | Minimum selectable date.                                                                             |
| `maximumDate`       | `DateTime?`                             |             | Maximum selectable date.                                                                             |
| `onChanged`         | `void Function(DateTime?)?`             | `null`      | Callback triggered when the date changes. Passes `null` if the date is incomplete or out of range.   |

## Example
```dart
import 'package:birth_picker/birth_picker.dart';
...
BirthPicker(
  yearHintText: 'YYYY',
  monthHintText: 'MM',
  dayHintText: 'DD',
  hintStyle: const TextStyle(color: Colors.grey),
  onChanged: (dateTime) {
    if (dateTime != null) {
      print('Selected Date: ${dateTime.toIso8601String()}');
    } else {
      print('Invalid Date');
    }
  },
)
```

---
## Contributions
Contributions are welcome! Please open **[issues](https://github.com/intelryzen/birth_picker/issues)** and **[pull requests](https://github.com/intelryzen/birth_picker/pulls)** to improve this package.

---
