abstract class BirthPickerLocalization {
  static const Map<String, List<String>> _dateLabels = {
    // English
    'en': ['YYYY', 'MM', 'DD'],

    // East Asia (preserved word units to match date separators cleanly)
    'ko': ['연도', '월', '일'],
    'ja': ['年', '月', '日'],
    'zh': ['年', '月', '日'],

    // Nordic
    'da': ['ÅÅÅÅ', 'MM', 'DD'],
    'sv': ['ÅÅÅÅ', 'MM', 'DD'],
    'nb': ['ÅÅÅÅ', 'MM', 'DD'],
    'nn': ['ÅÅÅÅ', 'MM', 'DD'],
    'no': ['ÅÅÅÅ', 'MM', 'DD'],
    'fi': ['VVVV', 'KK', 'PP'],
    'is': ['ÁÁÁÁ', 'MM', 'DD'],

    // Western & Southern Europe
    'fr': ['AAAA', 'MM', 'JJ'],
    'de': ['JJJJ', 'MM', 'TT'],
    'gsw': ['JJJJ', 'MM', 'TT'],
    'nl': ['JJJJ', 'MM', 'DD'],
    'af': ['JJJJ', 'MM', 'DD'],
    'it': ['AAAA', 'MM', 'GG'],
    'es': ['AAAA', 'MM', 'DD'],
    'ca': ['AAAA', 'MM', 'DD'],
    'gl': ['AAAA', 'MM', 'DD'],
    'eu': ['UUUU', 'HH', 'EE'],
    'pt': ['AAAA', 'MM', 'DD'],
    'el': ['ΕΕΕΕ', 'ΜΜ', 'ΗΗ'],
    'cy': ['BBBB', 'MM', 'DD'],
    'ga': ['BBBB', 'MM', 'LL'],

    // Central & Eastern Europe / Cyrillic
    'pl': ['RRRR', 'MM', 'DD'],
    'cs': ['RRRR', 'MM', 'DD'],
    'sk': ['RRRR', 'MM', 'DD'],
    'hu': ['ÉÉÉÉ', 'HH', 'NN'],
    'ro': ['AAAA', 'LL', 'ZZ'],
    'ru': ['ГГГГ', 'ММ', 'ДД'],
    'uk': ['РРРР', 'ММ', 'ДД'],
    'be': ['ГГГГ', 'ММ', 'ДД'],
    'bg': ['ГГГГ', 'ММ', 'ДД'],

    // Baltic & Balkans
    'et': ['AAAA', 'KK', 'PP'],
    'lv': ['GGGG', 'MM', 'DD'],
    'lt': ['YYYY', 'MM', 'DD'],
    'hr': ['GGGG', 'MM', 'DD'],
    'bs': ['GGGG', 'MM', 'DD'],
    'sr': ['ГГГГ', 'ММ', 'ДД'],
    'sr_latn': ['GGGG', 'MM', 'DD'],
    'sl': ['LLLL', 'MM', 'DD'],
    'mk': ['ГГГГ', 'ММ', 'ДД'],
    'sq': ['VVVV', 'MM', 'DD'],

    // Turkic & Central Asia
    'tr': ['YYYY', 'AA', 'GG'],
    'az': ['İİİİ', 'AA', 'GG'],
    'kk': ['ЖЖЖЖ', 'АА', 'КК'],
    'ky': ['ЖЖЖЖ', 'АА', 'КК'],
    'mn': ['ЖЖЖЖ', 'СС', 'ӨӨ'],

    // Semitic / RTL
    'ar': ['سنة', 'شهر', 'يوم'],
    'he': ['שנה', 'חודש', 'יום'],
    'iw': ['שנה', 'חודש', 'יום'],

    // South & Southeast Asia
    'hi': ['वर्ष', 'माह', 'दिन'],
    'bn': ['বছর', 'মাস', 'দিন'],
    'ur': ['سال', 'مہینہ', 'دن'],
    'th': ['ปปปป', 'ดด', 'วว'],
    'lo': ['ປປປປ', 'ດດ', 'ວວ'],
    'vi': ['NNNN', 'TT', 'NN'],
    'id': ['TTTT', 'BB', 'HH'],
    'in': ['TTTT', 'BB', 'HH'],
    'ms': ['TTTT', 'BB', 'HH'],
    'tl': ['YYYY', 'MM', 'DD'],
    'fil': ['YYYY', 'MM', 'DD'],

    // Caucasus & Africa
    'ka': ['წწწწ', 'თთ', 'დდ'],
    'hy': ['ՏՏՏՏ', 'ԱԱ', 'ՕՕ'],
    'am': ['ዓዓዓዓ', 'ወወ', 'ቀቀ'],
    'sw': ['YYYY', 'MM', 'DD'],
  };

  static List<String> getDateLabels(String locale) {
    final parts = locale
        .trim()
        .toLowerCase()
        .split(RegExp(r'[_-]'))
        .where((part) => part.isNotEmpty)
        .toList();
    if (parts.isEmpty) {
      return _dateLabels['en']!;
    }
    if (parts.length >= 2) {
      final subtagKey = '${parts[0]}_${parts[1]}';
      if (_dateLabels.containsKey(subtagKey)) {
        return _dateLabels[subtagKey]!;
      }
    }
    return _dateLabels[parts.first] ?? _dateLabels['en']!;
  }
}
