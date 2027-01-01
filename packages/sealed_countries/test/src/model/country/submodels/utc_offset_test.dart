import "dart:convert";

import "package:sealed_countries/src/model/country/submodels/utc_offset.dart";
import "package:sealed_countries/src/model/country/submodels/world_country.dart";
import "package:test/test.dart";

import "../../../test_data.dart";

void main() => group("$UtcOffset", () {
  const value = UtcOffset(hours: 5, minutes: 30);
  const negative = UtcOffset(hours: -3, minutes: -30);

  test(
    "not equal to other types",
    () => expect(value == TestData.object, isFalse),
  );

  test("inMinutes and duration keep the sign", () {
    expect(const UtcOffset().inMinutes, isZero);
    expect(const UtcOffset().duration, Duration.zero);
    expect(value.inMinutes, 330);
    expect(value.duration, const Duration(hours: 5, minutes: 30));
    expect(negative.inMinutes, -210);
    expect(negative.duration, -const Duration(hours: 3, minutes: 30));
  });

  test("equality", () {
    final parsed = UtcOffset.maybeFromString("UTC+05:30");

    expect(parsed, isNot(same(value)));
    expect(parsed, value);
    expect(parsed.hashCode, value.hashCode);
    expect(value, isNot(negative));
    expect({value, negative, ?parsed}, hasLength(2));
  });

  test("countries do not list their daylight saving time", () {
    expect(const CountryJey().utcOffsets, const [UtcOffset()]);
    expect(const CountryTca().utcOffsets, const [UtcOffset(hours: -5)]);
    expect(
      const CountryFra().utcOffsets,
      isNot(contains(const UtcOffset(hours: 2))),
    );
  });

  test("compareTo sorts from west to east", () {
    const western = UtcOffset(hours: -12);
    const zero = UtcOffset();

    expect([value, zero, negative, western]..sort(), const [
      western,
      negative,
      zero,
      value,
    ]);
  });

  test("toString and toJson", () {
    expect(const UtcOffset().toString(), "UTC+00:00");
    expect(value.toString(), "UTC+05:30");
    expect(negative.toString(), "UTC-03:30");
    expect(const UtcOffset(minutes: -30).toString(), "UTC-00:30");
    expect(const UtcOffset(hours: 14).toString(), "UTC+14:00");
    expect(jsonDecode(value.toJson()), "UTC+05:30");
  });

  test("toString returns the constructor call if it's not short", () {
    expect(value.toString(short: false), "UtcOffset(hours: 5, minutes: 30)");
    expect(
      negative.toString(short: false),
      "UtcOffset(hours: -3, minutes: -30)",
    );
  });

  group("asserts", () {
    for (final (hours, minutes) in const [
      (24, 0),
      (-24, 0),
      (0, 60),
      (0, -60),
      (-3, 30),
      (3, -30),
    ]) {
      test(
        "hours: $hours, minutes: $minutes",
        () => expect(
          () => UtcOffset(hours: hours, minutes: minutes),
          throwsA(isA<AssertionError>()),
        ),
      );
    }

    test("accept the limits", () {
      const limit = UtcOffset(hours: -23, minutes: -59);
      expect(limit.toString(), "UTC-23:59");
      expect(UtcOffset.maybeFromString("UTC+23:59")?.inMinutes, 1439);
    });
  });

  group("maybeFromString", () {
    test("with a bare UTC", () {
      expect(UtcOffset.maybeFromString("UTC"), const UtcOffset());
      expect(UtcOffset.maybeFromString("UTC-00:00"), const UtcOffset());
    });

    // Can only fail on the web (`-p chrome`), where `-1 * 0` is `-0.0`.
    test("with a negative zero", () {
      const zero = UtcOffset();
      final negativeZero = UtcOffset.maybeFromString("UTC-00:00");

      expect("$negativeZero", "UTC+00:00");
      expect("${negativeZero?.duration}", "${zero.duration}");
      expect(negativeZero?.compareTo(zero), isZero);
    });

    test("with a negative offset", () {
      expect(UtcOffset.maybeFromString("UTC-03:30"), negative);
      expect(
        UtcOffset.maybeFromString("UTC-00:30"),
        const UtcOffset(minutes: -30),
      );
    });

    for (final malformed in const [
      "",
      "GMT",
      "GMT+01:00",
      "UTC+1",
      "UTC+-1:-5",
      "UTC+01x00",
      "UTC 01:00",
      "UTC+99:00",
      "UTC+01:60",
      " UTC+01:00",
      "UTC+01:00\n",
      "utc+01:00",
    ]) {
      test(
        "with malformed ${jsonEncode(malformed)}",
        () => expect(UtcOffset.maybeFromString(malformed), isNull),
      );
    }

    test("parses every string of the bundled countries back", () {
      for (final country in WorldCountry.list) {
        for (final offset in country.utcOffsets) {
          expect(UtcOffset.maybeFromString("$offset"), offset);
        }
      }
    });
  });
});
