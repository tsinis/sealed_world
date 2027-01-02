import "package:flutter/foundation.dart";
import "package:flutter/widgets.dart";
import "package:flutter_test/flutter_test.dart";
import "package:world_flags/src/helpers/extensions/decorated_flag_interface_extension.dart";
import "package:world_flags/src/helpers/extensions/world_flags_build_context_extension.dart";
import "package:world_flags/src/interfaces/decorated_flag_interface.dart";
import "package:world_flags/src/theme/decorated_flag_data.dart";
import "package:world_flags/src/theme/flag_theme.dart";

void main() {
  group("$FlagTheme", () {
    testWidgets("of returns fallback when nothing in scope", (tester) async {
      DecoratedFlagInterface? resolved;
      await tester.pumpWidget(
        Builder(
          builder: (context) {
            resolved = FlagTheme.of(context);

            return const SizedBox();
          },
        ),
      );

      expect(resolved, isA<DecoratedFlagData>());
      expect(resolved?.aspectRatio, isNull);
      expect(resolved?.height, isNull);
    });

    testWidgets("maybeOf returns null when nothing in scope", (tester) async {
      DecoratedFlagInterface? resolved;
      await tester.pumpWidget(
        Builder(
          builder: (context) {
            resolved = FlagTheme.maybeOf(context);

            return const SizedBox();
          },
        ),
      );

      expect(resolved, isNull);
    });

    testWidgets("finds ambient FlagTheme", (tester) async {
      const data = DecoratedFlagData(height: 50);
      DecoratedFlagInterface? resolved;

      await tester.pumpWidget(
        FlagTheme(
          data: data,
          child: Builder(
            builder: (context) {
              resolved = FlagTheme.of(context);

              return const SizedBox();
            },
          ),
        ),
      );

      expect(resolved?.height, 50);
    });

    test("implements $DecoratedFlagInterface with the values of its data", () {
      const data = DecoratedFlagData(
        aspectRatio: 1.5,
        decoration: BoxDecoration(color: Color(0xFF000000)),
        decorationPosition: DecorationPosition.background,
        padding: EdgeInsets.all(8),
        height: 100,
        width: 150,
        flagChild: Text("flag"),
      );
      const subtree = SizedBox();
      const theme = FlagTheme(data: data, child: subtree);

      expect(theme, isA<DecoratedFlagInterface>());
      expect(theme.toData(), data);
      expect(theme.flagChild, isNot(theme.child));
      expect(theme.child, subtree);
    });

    test("is a theme of another flag", () {
      const theme = FlagTheme(
        data: DecoratedFlagData.small(),
        child: SizedBox(),
      );
      const nested = FlagTheme(data: theme, child: SizedBox());

      expect(nested.toData(), const DecoratedFlagData.small());
    });

    testWidgets("updateShouldNotify triggers only on data change", (
      tester, // Dart 3.8 formatting.
    ) async {
      const startTheme = FlagTheme(
        data: DecoratedFlagData(height: 10),
        child: SizedBox(),
      );
      const updatedTheme = FlagTheme(
        data: DecoratedFlagData(height: 20),
        child: SizedBox(),
      );
      const equalTheme = FlagTheme(
        data: DecoratedFlagData(height: 10),
        child: SizedBox(),
      );

      expect(startTheme.updateShouldNotify(updatedTheme), isTrue);
      expect(startTheme.updateShouldNotify(equalTheme), isFalse);
    });

    testWidgets("wrap creates a new FlagTheme with same data", (tester) async {
      await tester.pumpWidget(const SizedBox());
      const theme = FlagTheme(
        data: DecoratedFlagData(height: 10),
        child: SizedBox(),
      );
      final wrapped = theme.wrap(
        tester.element(find.byType(SizedBox)),
        const Text("child"),
      );

      expect(wrapped, isA<FlagTheme>());
      if (wrapped is FlagTheme) {
        expect(wrapped.data.height, 10);
      }
    });

    testWidgets("debugFillProperties outputs data property", (tester) async {
      const data = DecoratedFlagData(height: 50);
      const theme = FlagTheme(data: data, child: SizedBox());

      final builder = DiagnosticPropertiesBuilder();
      theme.debugFillProperties(builder);
      final propertyNames = <String?>[
        for (final property in builder.properties) property.name,
      ];
      expect(propertyNames, contains("data"));
    });
  });

  group("WorldFlagsBuildContextExtension", () {
    testWidgets("context.flagTheme resolves ambient FlagTheme", (tester) async {
      const data = DecoratedFlagData(height: 50);
      DecoratedFlagInterface? resolved;

      await tester.pumpWidget(
        FlagTheme(
          data: data,
          child: Builder(
            builder: (context) {
              resolved = context.flagTheme;

              return const SizedBox();
            },
          ),
        ),
      );

      expect(resolved?.height, 50);
    });

    testWidgets("context.flagTheme returns null when no theme in scope", (
      tester,
    ) async {
      DecoratedFlagInterface? resolved;

      await tester.pumpWidget(
        Builder(
          builder: (context) {
            resolved = context.flagTheme;

            return const SizedBox();
          },
        ),
      );

      expect(resolved, isNull);
    });

    testWidgets("context.flagTheme resolves the closest one", (tester) async {
      DecoratedFlagInterface? resolved;

      await tester.pumpWidget(
        FlagTheme(
          data: const DecoratedFlagData(height: 35),
          child: FlagTheme(
            data: const DecoratedFlagData(height: 70),
            child: Builder(
              builder: (context) {
                resolved = context.flagTheme;

                return const SizedBox();
              },
            ),
          ),
        ),
      );

      expect(resolved?.height, 70);
    });
  });
}
