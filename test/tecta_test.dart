import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tecta_ui/tecta_ui.dart';

void main() {
  test('verify tecta_ui color palette is loaded', () {
    expect(TcColors.primaryMain, isNotNull);
    expect(TcColors.primaryMain.toARGB32(), 0xFF0F2B5C);
  });

  test('verify tecta_ui shadows are loaded', () {
    expect(TcShadows.z8, isNotEmpty);
    expect(TcShadows.primary, isNotEmpty);
  });

  group('TcColorScheme Tests', () {
    test('light factory uses default colors', () {
      final scheme = TcColorScheme.light();
      expect(scheme.primaryMain, TcColors.primaryMain);
      expect(scheme.successMain, TcColors.successMain);
    });

    test('dark factory resolves semantic colors to light variants', () {
      final scheme = TcColorScheme.dark();
      expect(scheme.successMain, TcColors.successLight);
      expect(scheme.warningMain, TcColors.warningLight);
      expect(scheme.infoMain, TcColors.infoLight);
    });

    test('copyWith override color', () {
      final scheme = TcColorScheme.light();
      final overridden = scheme.copyWith(primaryMain: const Color(0xFF112233));
      expect(overridden.primaryMain, const Color(0xFF112233));
      expect(overridden.secondaryMain, TcColors.secondaryMain);
    });

    test('lerp blends colors correctly', () {
      final start = TcColorScheme.light(primaryColor: const Color(0xFF000000));
      final end = TcColorScheme.light(primaryColor: const Color(0xFFFFFFFF));
      final half = start.lerp(end, 0.5);
      expect(half.primaryMain.toARGB32(), Color.lerp(const Color(0xFF000000), const Color(0xFFFFFFFF), 0.5)!.toARGB32());
    });
  });

  group('Widget Semantics Tests', () {
    testWidgets('TcButton has correct Semantics label', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TcButton(
              label: 'Submit',
              onPressed: () {},
            ),
          ),
        ),
      );

      final buttonFinder = find.byType(TcButton);
      expect(buttonFinder, findsOneWidget);
      expect(
        tester.getSemantics(buttonFinder),
        matchesSemantics(
          label: 'Submit',
          isButton: true,
          isEnabled: true,
          hasEnabledState: true,
        ),
      );
    });

    testWidgets('TcSwitch has correct Semantics attributes', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TcSwitch(
              value: true,
              onChanged: (val) {},
              label: 'Toggle Me',
            ),
          ),
        ),
      );

      final switchFinder = find.byType(TcSwitch);
      expect(switchFinder, findsOneWidget);
      expect(
        tester.getSemantics(switchFinder),
        matchesSemantics(
          label: 'Toggle Me',
          isToggled: true,
          hasToggledState: true,
          isEnabled: true,
          hasEnabledState: true,
        ),
      );
    });

    testWidgets('TcRating has correct Semantics attributes', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TcRating(
              rating: 3.5,
              maxRating: 5,
              onRatingChanged: (val) {},
            ),
          ),
        ),
      );

      final ratingFinder = find.byType(TcRating);
      expect(ratingFinder, findsOneWidget);
      expect(
        tester.getSemantics(ratingFinder),
        matchesSemantics(
          label: 'Rating',
          value: '3.5 dari 5 bintang',
          isEnabled: true,
          hasEnabledState: true,
        ),
      );
    });

    testWidgets('TcGradientText renders correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: TcGradientText(
              'Gradient Text Demo',
              colors: [Colors.blue, Colors.purple],
            ),
          ),
        ),
      );

      final textFinder = find.text('Gradient Text Demo');
      expect(textFinder, findsOneWidget);
    });

    testWidgets('TcChoiceChip renders and triggers callback', (WidgetTester tester) async {
      bool? selectedState;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TcChoiceChip(
              label: 'Choice A',
              selected: false,
              onSelected: (val) {
                selectedState = val;
              },
            ),
          ),
        ),
      );

      final chipFinder = find.byType(TcChoiceChip);
      expect(chipFinder, findsOneWidget);
      expect(find.text('Choice A'), findsOneWidget);

      await tester.tap(chipFinder);
      await tester.pump();
      expect(selectedState, true);
    });

    testWidgets('TcChoiceChipGroup single-select works', (WidgetTester tester) async {
      List<String> selection = ['Option 1'];
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TcChoiceChipGroup<String>(
              options: const ['Option 1', 'Option 2', 'Option 3'],
              labelBuilder: (item) => item,
              selectedValues: selection,
              onSelectionChanged: (newVal) {
                selection = newVal;
              },
            ),
          ),
        ),
      );

      expect(find.text('Option 2'), findsOneWidget);
      await tester.tap(find.text('Option 2'));
      await tester.pump();
      expect(selection, ['Option 2']);
    });

    testWidgets('TcDateTimePicker renders tabbed layout and switches tabs', (WidgetTester tester) async {
      final initialDate = DateTime(2026, 10, 15, 14, 30);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TcDateTimePicker(
              initialDateTime: initialDate,
              onDateTimeChanged: (val) {},
            ),
          ),
        ),
      );

      expect(find.byType(TcDateTimePicker), findsOneWidget);
      expect(find.byType(TcCalendar), findsOneWidget);
      expect(find.text('15 Oct 2026'), findsOneWidget);
      expect(find.text('14:30'), findsOneWidget);

      // Switch to Time tab
      await tester.tap(find.text('14:30'));
      await tester.pumpAndSettle();

      expect(find.byType(TcTimePicker), findsOneWidget);
    });

    testWidgets('showTcDateTimePicker opens dialog properly', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) {
              return Scaffold(
                body: ElevatedButton(
                  onPressed: () {
                    showTcDateTimePicker(
                      context: context,
                      initialDateTime: DateTime(2026, 5, 20, 10, 0),
                    );
                  },
                  child: const Text('Open Picker'),
                ),
              );
            },
          ),
        ),
      );

      await tester.tap(find.text('Open Picker'));
      await tester.pumpAndSettle();

      expect(find.byType(Dialog), findsOneWidget);
      expect(find.byType(TcDateTimePicker), findsOneWidget);
    });
  });
}
