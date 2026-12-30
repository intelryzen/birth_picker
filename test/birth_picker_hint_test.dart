import 'package:birth_picker/birth_picker.dart';
import 'package:birth_picker/birth_picker_localization.dart';
import 'package:birth_picker/birth_picker_util.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting();
  });

  group('BirthPickerLocalization.getDateLabels', () {
    test('preserves East Asian word labels for ko, ja, and zh', () {
      expect(BirthPickerLocalization.getDateLabels('ko'), ['연도', '월', '일']);
      expect(BirthPickerLocalization.getDateLabels('ko_KR'), ['연도', '월', '일']);
      expect(BirthPickerLocalization.getDateLabels('ko-KR'), ['연도', '월', '일']);
      expect(BirthPickerLocalization.getDateLabels('ja'), ['年', '月', '日']);
      expect(BirthPickerLocalization.getDateLabels('zh-Hans-CN'), [
        '年',
        '月',
        '日',
      ]);
    });

    test('returns localized format placeholders across supported locales', () {
      expect(BirthPickerLocalization.getDateLabels('en_US'), [
        'YYYY',
        'MM',
        'DD',
      ]);
      expect(BirthPickerLocalization.getDateLabels('da-DK'), [
        'ÅÅÅÅ',
        'MM',
        'DD',
      ]);
      expect(BirthPickerLocalization.getDateLabels('sv'), ['ÅÅÅÅ', 'MM', 'DD']);
      expect(BirthPickerLocalization.getDateLabels('nb'), ['ÅÅÅÅ', 'MM', 'DD']);
      expect(BirthPickerLocalization.getDateLabels('nn-NO'), [
        'ÅÅÅÅ',
        'MM',
        'DD',
      ]);
      expect(BirthPickerLocalization.getDateLabels('no'), ['ÅÅÅÅ', 'MM', 'DD']);
      expect(BirthPickerLocalization.getDateLabels('fi'), ['VVVV', 'KK', 'PP']);
      expect(BirthPickerLocalization.getDateLabels('de_DE'), [
        'JJJJ',
        'MM',
        'TT',
      ]);
      expect(BirthPickerLocalization.getDateLabels('fr-CA'), [
        'AAAA',
        'MM',
        'JJ',
      ]);
      expect(BirthPickerLocalization.getDateLabels('pt-BR'), [
        'AAAA',
        'MM',
        'DD',
      ]);
      expect(BirthPickerLocalization.getDateLabels('hu'), ['ÉÉÉÉ', 'HH', 'NN']);
      expect(BirthPickerLocalization.getDateLabels('ro'), ['AAAA', 'LL', 'ZZ']);
      expect(BirthPickerLocalization.getDateLabels('et'), ['AAAA', 'KK', 'PP']);
      expect(BirthPickerLocalization.getDateLabels('pl'), ['RRRR', 'MM', 'DD']);
      expect(BirthPickerLocalization.getDateLabels('cs'), ['RRRR', 'MM', 'DD']);
      expect(BirthPickerLocalization.getDateLabels('ru'), ['ГГГГ', 'ММ', 'ДД']);
      expect(BirthPickerLocalization.getDateLabels('uk'), ['РРРР', 'ММ', 'ДД']);
      expect(BirthPickerLocalization.getDateLabels('sr'), ['ГГГГ', 'ММ', 'ДД']);
      expect(BirthPickerLocalization.getDateLabels('sr-Latn-RS'), [
        'GGGG',
        'MM',
        'DD',
      ]);
      expect(BirthPickerLocalization.getDateLabels('sq'), ['VVVV', 'MM', 'DD']);
      expect(BirthPickerLocalization.getDateLabels('el'), ['ΕΕΕΕ', 'ΜΜ', 'ΗΗ']);
      expect(BirthPickerLocalization.getDateLabels('tr'), ['YYYY', 'AA', 'GG']);
      expect(BirthPickerLocalization.getDateLabels('th'), ['ปปปป', 'ดด', 'วว']);
      expect(BirthPickerLocalization.getDateLabels('id'), ['TTTT', 'BB', 'HH']);
      expect(BirthPickerLocalization.getDateLabels('vi'), ['NNNN', 'TT', 'NN']);
      expect(BirthPickerLocalization.getDateLabels('ar'), [
        'سنة',
        'شهر',
        'يوم',
      ]);
      expect(BirthPickerLocalization.getDateLabels('he'), [
        'שנה',
        'חודש',
        'יום',
      ]);
    });

    test('falls back to English placeholders for unknown or empty locales', () {
      expect(BirthPickerLocalization.getDateLabels(''), ['YYYY', 'MM', 'DD']);
      expect(BirthPickerLocalization.getDateLabels('zz_ZZ'), [
        'YYYY',
        'MM',
        'DD',
      ]);
    });
  });

  group('BirthPickerUtil separators and order', () {
    test('resolves separators and field orders for newly added locales', () {
      expect(BirthPickerUtil.getDateSeparator('ko_KR'), ['. ', '. ', '.']);
      expect(BirthPickerUtil.getDateOrder('ko_KR'), ['year', 'month', 'day']);

      expect(BirthPickerUtil.getDateSeparator('nn-NO'), ['.', '.', '']);
      expect(BirthPickerUtil.getDateOrder('nn-NO'), ['day', 'month', 'year']);

      expect(BirthPickerUtil.getDateSeparator('cs'), ['. ', '. ', '']);
      expect(BirthPickerUtil.getDateSeparator('lv'), ['.', '.', '.']);
      expect(BirthPickerUtil.getDateSeparator('bg'), ['.', '.', '']);
      expect(BirthPickerUtil.getDateSeparator('sv'), ['-', '-', '']);
    });
  });

  group('BirthPicker custom hintText and hintStyle', () {
    testWidgets('renders Korean default hint as 연도. 월. 일.', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: BirthPicker(locale: 'ko_KR')),
        ),
      );

      expect(find.text('연도'), findsOneWidget);
      expect(find.text('월'), findsOneWidget);
      expect(find.text('일'), findsOneWidget);
      expect(find.text('. '), findsNWidgets(2));
      expect(find.text('.'), findsOneWidget);
    });

    testWidgets('overrides all or subset of field hints with custom text', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: BirthPicker(
              locale: 'ko_KR',
              yearHintText: 'YYYY',
              dayHintText: 'DD',
            ),
          ),
        ),
      );

      expect(find.text('YYYY'), findsOneWidget);
      expect(find.text('월'), findsOneWidget);
      expect(find.text('DD'), findsOneWidget);
      expect(find.text('연도'), findsNothing);
      expect(find.text('일'), findsNothing);
    });

    testWidgets(
      'applies hintStyle to empty fields and switches to textStyle once filled',
      (WidgetTester tester) async {
        const inputStyle = TextStyle(fontSize: 18, color: Color(0xFF111111));
        const customHintStyle = TextStyle(
          fontSize: 16,
          color: Color(0xFF999999),
        );

        await tester.pumpWidget(
          const MaterialApp(
            home: Scaffold(
              body: BirthPicker(
                locale: 'en_US',
                textStyle: inputStyle,
                hintStyle: customHintStyle,
                yearHintText: 'YEAR',
                monthHintText: 'MON',
                dayHintText: 'DAY',
              ),
            ),
          ),
        );

        expect(tester.widget<Text>(find.text('MON')).style, customHintStyle);
        expect(tester.widget<Text>(find.text('DAY')).style, customHintStyle);
        expect(tester.widget<Text>(find.text('YEAR')).style, customHintStyle);
        for (final slashWidget in tester.widgetList<Text>(find.text('/'))) {
          expect(slashWidget.style, inputStyle);
        }

        // Enter month in first TextField (en_US order: month, day, year)
        await tester.enterText(find.byType(TextField).first, '05');
        await tester.pump();

        expect(find.text('MON'), findsNothing);
        final renderedMonthText = tester.widget<Text>(
          find.byWidgetPredicate(
            (Widget widget) => widget is Text && widget.data == '05',
          ),
        );
        expect(renderedMonthText.style, inputStyle);
        expect(tester.widget<Text>(find.text('DAY')).style, customHintStyle);
        expect(tester.widget<Text>(find.text('YEAR')).style, customHintStyle);
      },
    );

    testWidgets(
      'updates displayed hints dynamically when hint props change at runtime',
      (WidgetTester tester) async {
        final yearHint = ValueNotifier<String?>('생년');
        addTearDown(yearHint.dispose);

        await tester.pumpWidget(
          ValueListenableBuilder<String?>(
            valueListenable: yearHint,
            builder: (BuildContext context, String? hint, Widget? _) {
              return MaterialApp(
                home: Scaffold(
                  body: BirthPicker(locale: 'ko_KR', yearHintText: hint),
                ),
              );
            },
          ),
        );

        expect(find.text('생년'), findsOneWidget);
        expect(find.text('연도'), findsNothing);

        yearHint.value = 'YYYY';
        await tester.pump();
        expect(find.text('YYYY'), findsOneWidget);

        yearHint.value = null;
        await tester.pump();
        expect(find.text('연도'), findsOneWidget);
      },
    );
  });
}
