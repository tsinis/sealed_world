import "dart:async" show unawaited;

import "package:flutter_test/flutter_test.dart";
import "package:material_ui/material_ui.dart";
import "package:world_countries/world_countries.dart";

void main() => group("$FlagTheme", () {
  const height = 42.0;
  const decoration = BoxDecoration(color: Color(0xFF0000FF));
  const picker = CountryPicker(
    countries: [CountryAfg()],
    maps: IsoMaps(
      countryFlags: smallSimplifiedFlagsMap,
      countryTranslations: {CountryAfg(): "Afghanistan"},
    ),
  );
  const data = DecoratedFlagData(decoration: decoration, height: height);

  const matchesData = (height, decoration);

  testWidgets("is used by the flags of a picker", (tester) async {
    await tester.pumpWidget(
      const FlagTheme(
        data: data,
        child: MaterialApp(home: Scaffold(body: picker)),
      ),
    );

    expect(tester.themedFlag, matchesData);
  });

  testWidgets("below the navigator is used by a modal picker", (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: FlagTheme(
          data: data,
          child: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () =>
                    unawaited(picker.showInModalBottomSheet(context)),
                child: const Text("open"),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text("open"));
    await tester.pumpAndSettle();

    expect(tester.themedFlag, matchesData);
  });

  testWidgets("is overridden by the theme of pickers", (tester) async {
    await tester.pumpWidget(
      FlagTheme(
        data: const DecoratedFlagData(height: 10),
        child: MaterialApp(
          home: const Scaffold(body: picker),
          theme: ThemeData(
            extensions: const [PickersThemeData(flagTheme: data)],
          ),
        ),
      ),
    );

    expect(tester.themedFlag, matchesData);
  });
});

extension on WidgetTester {
  /// The size and decoration that the first flag was built with.
  (double?, Decoration) get themedFlag {
    final flag = find.byType(BasicFlag).first;
    final sizedBox = find.descendant(of: flag, matching: find.byType(SizedBox));
    final box = find.descendant(of: flag, matching: find.byType(DecoratedBox));

    return (
      widget<SizedBox>(sizedBox.first).height,
      widget<DecoratedBox>(box.first).decoration,
    );
  }
}
