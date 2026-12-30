import 'package:birth_picker/birth_picker.dart';
import 'package:birth_picker/birth_picker_util.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting();
  });

  group('BirthPickerUtil.parseLocale', () {
    test('normalizes common underscore, hyphen, and script locale strings', () {
      expect(BirthPickerUtil.parseLocale('ru'), const Locale('ru'));
      expect(BirthPickerUtil.parseLocale('ru_ru'), const Locale('ru', 'RU'));
      expect(BirthPickerUtil.parseLocale('ru-RU'), const Locale('ru', 'RU'));
      expect(
        BirthPickerUtil.parseLocale('zh-hans-cn'),
        const Locale.fromSubtags(
          languageCode: 'zh',
          scriptCode: 'Hans',
          countryCode: 'CN',
        ),
      );
      expect(BirthPickerUtil.parseLocale(''), const Locale('en', 'US'));
      expect(BirthPickerUtil.parseLocale('C'), const Locale('en', 'US'));
    });
  });

  group('BirthPicker localization', () {
    testWidgets(
      'applies explicit widget.locale to both input fields and Material date picker even without app localizationsDelegates',
      (WidgetTester tester) async {
        debugDefaultTargetPlatformOverride = TargetPlatform.android;
        addTearDown(() => debugDefaultTargetPlatformOverride = null);

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: BirthPicker(
                locale: 'ru_RU',
                initialDate: DateTime(2000, 1, 15),
              ),
            ),
          ),
        );

        await tester.tap(find.byType(IconButton));
        await tester.pumpAndSettle();

        final dialogContext = tester.element(find.byType(DatePickerDialog));
        expect(Localizations.localeOf(dialogContext), const Locale('ru', 'RU'));
        final materialLoc = MaterialLocalizations.of(dialogContext);
        expect(materialLoc, isNot(isA<DefaultMaterialLocalizations>()));
        expect(find.text(materialLoc.okButtonLabel), findsOneWidget);

        debugDefaultTargetPlatformOverride = null;
      },
    );

    testWidgets(
      'applies explicit hyphenated widget.locale to both input fields and iOS CupertinoDatePicker',
      (WidgetTester tester) async {
        debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
        addTearDown(() => debugDefaultTargetPlatformOverride = null);

        await tester.pumpWidget(
          const MaterialApp(
            home: Scaffold(body: BirthPicker(locale: 'ru-RU')),
          ),
        );

        expect(find.text('Год'), findsOneWidget);
        expect(find.text('Месяц'), findsOneWidget);
        expect(find.text('День'), findsOneWidget);

        await tester.tap(find.byType(IconButton));
        await tester.pumpAndSettle();

        final pickerContext = tester.element(find.byType(CupertinoDatePicker));
        expect(Localizations.localeOf(pickerContext), const Locale('ru', 'RU'));
        final cupertinoLoc = CupertinoLocalizations.of(pickerContext);
        expect(
          find.descendant(
            of: find.byType(CupertinoDatePicker),
            matching: find.text(cupertinoLoc.datePickerMonth(1)),
          ),
          findsWidgets,
        );
        expect(
          find.descendant(
            of: find.byType(CupertinoDatePicker),
            matching: find.text('January'),
          ),
          findsNothing,
        );

        debugDefaultTargetPlatformOverride = null;
      },
    );

    testWidgets(
      'uses device platform locale for both input fields and calendar when MaterialApp has no localizationsDelegates',
      (WidgetTester tester) async {
        debugDefaultTargetPlatformOverride = TargetPlatform.android;
        tester.platformDispatcher.localeTestValue = const Locale('ko', 'KR');
        addTearDown(() {
          debugDefaultTargetPlatformOverride = null;
          tester.platformDispatcher.clearLocaleTestValue();
        });

        await tester.pumpWidget(
          const MaterialApp(home: Scaffold(body: BirthPicker())),
        );

        expect(find.text('연도'), findsOneWidget);
        expect(find.text('월'), findsOneWidget);
        expect(find.text('일'), findsOneWidget);

        await tester.tap(find.byType(IconButton));
        await tester.pumpAndSettle();

        final dialogContext = tester.element(find.byType(DatePickerDialog));
        expect(Localizations.localeOf(dialogContext), const Locale('ko', 'KR'));
        final materialLoc = MaterialLocalizations.of(dialogContext);
        expect(find.text(materialLoc.okButtonLabel), findsOneWidget);

        debugDefaultTargetPlatformOverride = null;
        tester.platformDispatcher.clearLocaleTestValue();
      },
    );

    testWidgets(
      'follows MaterialApp locale when GlobalMaterialLocalizations is configured and updates dynamically',
      (WidgetTester tester) async {
        debugDefaultTargetPlatformOverride = TargetPlatform.android;
        addTearDown(() => debugDefaultTargetPlatformOverride = null);

        final appLocale = ValueNotifier<Locale>(const Locale('fr', 'FR'));
        addTearDown(appLocale.dispose);

        await tester.pumpWidget(
          ValueListenableBuilder<Locale>(
            valueListenable: appLocale,
            builder: (BuildContext context, Locale locale, Widget? _) {
              return MaterialApp(
                locale: locale,
                localizationsDelegates: GlobalMaterialLocalizations.delegates,
                supportedLocales: const <Locale>[
                  Locale('en', 'US'),
                  Locale('fr', 'FR'),
                  Locale('de', 'DE'),
                ],
                home: const Scaffold(body: BirthPicker()),
              );
            },
          ),
        );

        expect(find.text('Année'), findsOneWidget);
        expect(find.text('Mois'), findsOneWidget);
        expect(find.text('Jour'), findsOneWidget);

        appLocale.value = const Locale('de', 'DE');
        await tester.pumpAndSettle();

        expect(find.text('Jahr'), findsOneWidget);
        expect(find.text('Monat'), findsOneWidget);
        expect(find.text('Tag'), findsOneWidget);

        await tester.tap(find.byType(IconButton));
        await tester.pumpAndSettle();

        final dialogContext = tester.element(find.byType(DatePickerDialog));
        expect(Localizations.localeOf(dialogContext), const Locale('de', 'DE'));

        debugDefaultTargetPlatformOverride = null;
      },
    );

    testWidgets(
      'updates input fields and calendar when widget.locale changes and gracefully falls back on invalid locale',
      (WidgetTester tester) async {
        debugDefaultTargetPlatformOverride = TargetPlatform.android;
        addTearDown(() => debugDefaultTargetPlatformOverride = null);

        final pickerLocale = ValueNotifier<String>('ko_KR');
        addTearDown(pickerLocale.dispose);

        await tester.pumpWidget(
          ValueListenableBuilder<String>(
            valueListenable: pickerLocale,
            builder: (BuildContext context, String locale, Widget? _) {
              return MaterialApp(
                home: Scaffold(body: BirthPicker(locale: locale)),
              );
            },
          ),
        );

        expect(find.text('연도'), findsOneWidget);

        pickerLocale.value = 'ja_JP';
        await tester.pump();
        expect(find.text('年'), findsOneWidget);
        expect(find.text('月'), findsOneWidget);
        expect(find.text('日'), findsOneWidget);

        pickerLocale.value = 'xx_YY';
        await tester.pump();
        expect(find.text('YYYY'), findsOneWidget);

        await tester.tap(find.byType(IconButton));
        await tester.pumpAndSettle();

        final dialogContext = tester.element(find.byType(DatePickerDialog));
        expect(Localizations.localeOf(dialogContext), const Locale('en', 'US'));

        debugDefaultTargetPlatformOverride = null;
      },
    );
  });
}
