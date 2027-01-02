import "package:flutter/foundation.dart";
import "package:flutter/widgets.dart";
import "package:flutter_test/flutter_test.dart";
import "package:sealed_countries/sealed_countries.dart";
import "package:world_flags/src/helpers/extensions/basic_flag_extension_copy_with.dart";
import "package:world_flags/src/ui/country_flag.dart";

import "../../helpers/test_app.dart";

void main() => group("$CountryFlag", () {
  const value = CountryDeu();
  const flag = CountryFlag.custom(value, {}, orElse: FlutterLogo());

  test(
    "toStringShort",
    () => expect(flag.toStringShort(), "$CountryFlag(${value.emoji})"),
  );

  test(
    "custom constructor type check",
    () => expect(
      CountryFlag.custom(WorldCountry.fromCode(value.code), const {}),
      isA<CountryFlag>(),
    ),
  );

  test(
    "zero height",
    () => expect(
      () => CountryFlag.simplified(value, height: 0),
      throwsAssertionError,
    ),
  );
  test(
    "negative height",
    () => expect(
      () => CountryFlag.simplified(value, height: -1),
      throwsAssertionError,
    ),
  );
  test(
    "zero width",
    () => expect(
      () => CountryFlag.simplified(value, width: 0),
      throwsAssertionError,
    ),
  );
  test(
    "negative width",
    () => expect(
      () => CountryFlag.simplified(value, width: -1),
      throwsAssertionError,
    ),
  );
  test(
    "zero aspectRatio",
    () => expect(
      () => CountryFlag.simplified(value, aspectRatio: 0),
      throwsAssertionError,
    ),
  );
  test(
    "negative aspectRatio",
    () => expect(
      () => CountryFlag.simplified(value, aspectRatio: -1),
      throwsAssertionError,
    ),
  );

  test("debugFillProperties", () {
    final builder = DiagnosticPropertiesBuilder();
    expect(builder.properties.any((prop) => prop.name == "padding"), isFalse);

    flag.debugFillProperties(builder);
    expect(builder.properties.any((prop) => prop.name == "padding"), isTrue);
  });

  test("flagChild is null unless provided", () {
    expect(flag.flagChild, isNull);
    const withChild = CountryFlag.simplified(value, flagChild: FlutterLogo());
    expect(withChild.flagChild, isA<FlutterLogo>());
  });

  testWidgets("custom constructor", (tester) async {
    await tester.pumpWidget(const TestApp(home: flag));

    expect(find.byType(FlutterLogo), findsOneWidget);
  });

  testWidgets("simplified constructor", (tester) async {
    await tester.pumpWidget(const TestApp(home: CountryFlag.simplified(value)));

    expect(find.byType(FlutterLogo), findsNothing);
  });

  testWidgets("circle flag decoration", (tester) async {
    await tester.pumpWidget(
      TestApp(
        home: const CountryFlag.simplified(value).basicFlag
            ?.copyWith(decoration: const BoxDecoration(shape: BoxShape.circle)),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(FlutterLogo), findsNothing);
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is DecoratedBox &&
            widget.decoration is BoxDecoration &&
            // ignore: avoid-type-casts, it's just a test.
            (widget.decoration as BoxDecoration).shape == BoxShape.circle,
      ),
      findsOneWidget,
    );
  });
});
