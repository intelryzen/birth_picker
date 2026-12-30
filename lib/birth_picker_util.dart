import 'dart:ui';

import 'package:birth_picker/birth_picker_localization.dart';
import 'package:intl/intl.dart';

abstract class BirthPickerUtil {
  static bool isInteger(String value) {
    if (value.isEmpty) return false;
    return int.tryParse(value) != null;
  }

  static bool isValidDate(int year, int month, int day) {
    try {
      DateTime date = DateTime(year, month, day);
      return date.year == year && date.month == month && date.day == day;
    } catch (_) {
      return false;
    }
  }

  static (String, bool) checkDateFormat(String fieldType, String input) {
    bool moveNext = false;
    String correctedValue = input;
    int number = int.parse(input);

    if (fieldType == 'year') {
      moveNext = input.length >= 4;
      if (input == "0000") {
        correctedValue = "0001";
      }
    } else if (fieldType == 'month') {
      moveNext = input.length >= 2;

      if (input == "00") {
        correctedValue = "01";
      } else if (number > 1 && number < 10) {
        moveNext = true;
        correctedValue = "0$number";
      } else if (number > 12) {
        correctedValue = "12";
      }
    } else if (fieldType == 'day') {
      moveNext = input.length >= 2;

      if (input == "00") {
        correctedValue = "01";
      } else if (number > 3 && number < 10) {
        moveNext = true;
        correctedValue = "0$number";
      } else if (number > 31) {
        correctedValue = "31";
      }
    }

    return (correctedValue, moveNext);
  }

  static String _resolveIntlLocale(String locale) {
    final normalized = locale.trim().replaceAll('-', '_');
    final parts = normalized.split('_');
    if (parts.isNotEmpty && parts.first.toLowerCase() == 'nn') {
      return parts.length > 1 ? 'nb_${parts.sublist(1).join('_')}' : 'nb';
    }
    return normalized;
  }

  static List<String> getDateSeparator(String locale) {
    try {
      final dateFormat = DateFormat.yMd(_resolveIntlLocale(locale));
      final formattedDate = dateFormat.format(DateTime(2000, 1, 1));
      final separator = formattedDate.replaceAll(RegExp(r'[0-9]'), '').trim();
      switch (separator) {
        case '..':
          return ['.', '.', ''];
        case '...':
          return ['.', '.', '.'];
        case '. .':
          return ['. ', '. ', ''];
        case '. . .':
          return ['. ', '. ', '.'];
        case '--':
          return ['-', '-', ''];
        case '//':
        default:
          if (separator.startsWith('..')) {
            return ['.', '.', ''];
          }
          return ['/', '/', ''];
      }
    } catch (_) {}
    return ['/', '/', ''];
  }

  static List<String> getDateOrder(String locale) {
    try {
      String? pattern = DateFormat.yMd(_resolveIntlLocale(locale)).pattern;
      if (pattern != null) {
        List<MapEntry<String, int>> position = [
          MapEntry('year', pattern.indexOf('y')),
          MapEntry('month', pattern.indexOf('M')),
          MapEntry('day', pattern.indexOf('d')),
        ]..sort((a, b) => a.value.compareTo(b.value));

        return position.map((entry) => entry.key).toList();
      }
    } catch (_) {}
    return ["year", "month", "day"];
  }

  static Map<String, String> getLocalizedDateLabels(String locale) {
    List<String> labels = BirthPickerLocalization.getDateLabels(locale);
    return {'year': labels[0], 'month': labels[1], 'day': labels[2]};
  }

  static Locale parseLocale(String rawLocale) {
    final trimmed = rawLocale.trim();
    if (trimmed.isEmpty || trimmed == 'C' || trimmed == 'POSIX') {
      return const Locale('en', 'US');
    }

    final parts = trimmed
        .split(RegExp(r'[_-]'))
        .where((part) => part.isNotEmpty)
        .toList();
    if (parts.isEmpty) {
      return const Locale('en', 'US');
    }

    final languageCode = parts.first.toLowerCase();
    Locale locale = Locale(languageCode);

    if (parts.length == 2) {
      final second = parts[1];
      if (second.length == 4) {
        final scriptCode =
            '${second[0].toUpperCase()}${second.substring(1).toLowerCase()}';
        locale = Locale.fromSubtags(
          languageCode: languageCode,
          scriptCode: scriptCode,
        );
      } else if (second.length == 2 || second.length == 3) {
        locale = Locale.fromSubtags(
          languageCode: languageCode,
          countryCode: second.toUpperCase(),
        );
      }
    } else if (parts.length >= 3) {
      final second = parts[1];
      final third = parts[2];
      if (second.length == 4 && (third.length == 2 || third.length == 3)) {
        final scriptCode =
            '${second[0].toUpperCase()}${second.substring(1).toLowerCase()}';
        locale = Locale.fromSubtags(
          languageCode: languageCode,
          scriptCode: scriptCode,
          countryCode: third.toUpperCase(),
        );
      } else if (second.length == 2 || second.length == 3) {
        locale = Locale.fromSubtags(
          languageCode: languageCode,
          countryCode: second.toUpperCase(),
        );
      }
    }

    if (Intl.canonicalizedLocale(locale.toString()) != locale.toString()) {
      return Locale(languageCode);
    }
    return locale;
  }
}
