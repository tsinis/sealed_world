import "package:sealed_currencies/sealed_currencies.dart";

/// A fixed difference between the local time of a place and Coordinated
/// Universal Time (UTC).
///
/// It is a fixed offset, not a time zone: it knows nothing about daylight
/// saving time, or about offsets used in the past. Germany, for
/// example, has a single `UTC+01:00` offset, although its clocks show
/// `UTC+02:00` in summer. Use a time zone database for the exact local time.
///
/// Example usage:
///
/// ```dart
/// import 'package:sealed_countries/sealed_countries.dart';
///
/// void main() {
///   const offset = UtcOffset(hours: -3, minutes: -30);
///   assert(offset.inMinutes == -210);
///   assert(offset.duration == const Duration(minutes: -210));
///   assert(offset.toString() == 'UTC-03:30');
///   assert(const CountryInd().utcOffsets.first.inMinutes == 330);
/// }
/// ```
@pragma("vm:deeply-immutable")
final class const UtcOffset({int hours = 0, int minutes = 0})
    implements JsonEncodable<UtcOffset>, Comparable<UtcOffset> {
  /// Creates a new [UtcOffset] object, by default a zero one (`UTC+00:00`).
  ///
  /// Both `hours` and `minutes` of an offset west of Greenwich are negative:
  /// `UTC-03:30` is `UtcOffset(hours: -3, minutes: -30)`.
  this
    : assert(
        hours > -Duration.hoursPerDay && hours < Duration.hoursPerDay,
        "`hours` should be between -23 and 23!",
      ),
      assert(
        minutes > -Duration.minutesPerHour && minutes < Duration.minutesPerHour,
        "`minutes` should be between -59 and 59!",
      ),
      assert(
        hours == 0 || minutes == 0 || (hours < 0) == (minutes < 0),
        "`hours` and `minutes` should have the same sign!",
      ),
      // The analyzer rejects a conditional as a constant in the declaration.
      // ignore: initialize_in_field_declaration, see the comment above.
      inMinutes = hours == 0 && minutes == 0
          ? 0 // Not the sum, since `-1 * 0` is a negative zero on the web.
          : hours * Duration.minutesPerHour + minutes;

  /// The offset in minutes, negative for the places west of Greenwich.
  final int inMinutes;

  static const _utc = "UTC";
  static const _minus = "-";
  static final _pattern = RegExp(r"^UTC([+-])([01]\d|2[0-3]):([0-5]\d)$");

  /// Parses the output of [toString]: the `UTC±hh:mm` format (e.g.
  /// `UTC+05:30`, with hours from `00` to `23` and minutes from `00` to `59`)
  /// or a bare `UTC` (a zero offset). Returns `null` for any other [value].
  static UtcOffset? maybeFromString(String value) {
    if (value == _utc) return const UtcOffset();
    final match = _pattern.firstMatch(value);
    if (match == null) return null;
    final sign = match.group(1) == _minus ? -1 : 1;
    final hours = int.parse(match.group(2) ?? "");
    final minutes = int.parse(match.group(3) ?? "");

    return UtcOffset(hours: sign * hours, minutes: sign * minutes);
  }

  /// The offset as a [Duration], negative for the places west of Greenwich.
  ///
  /// Add it to the UTC time to get the local time at this offset:
  ///
  /// ```dart
  /// import 'package:sealed_countries/sealed_countries.dart';
  ///
  /// void main() {
  ///   const offset = UtcOffset(hours: 5, minutes: 30);
  ///   final local = DateTime.utc(2027).add(offset.duration);
  ///   assert(local == DateTime.utc(2027, 1, 1, 5, 30));
  /// }
  /// ```
  Duration get duration => Duration(minutes: inMinutes);

  /// Returns this offset in the `UTC±hh:mm` format, e.g. `UTC+05:30`. If
  /// [short] is `false`, returns the constructor call instead, e.g.
  /// `UtcOffset(hours: 5, minutes: 30)`.
  @override
  String toString({bool short = true}) {
    final hours = inMinutes ~/ Duration.minutesPerHour;
    final minutes = inMinutes.remainder(Duration.minutesPerHour);

    return short
        ? "$_utc${inMinutes.isNegative ? _minus : "+"}"
              "${_twoDigits(hours)}:${_twoDigits(minutes)}"
        : "UtcOffset(hours: $hours, minutes: $minutes)";
  }

  static String _twoDigits(int value) => value.abs().toString().padLeft(2, "0");

  @override
  String toJson({JsonCodec codec = const JsonCodec()}) =>
      codec.encode(toString());

  @override
  int compareTo(UtcOffset other) => inMinutes.compareTo(other.inMinutes);

  @override
  bool operator ==(Object other) => identical(this, other)
      ? true
      : other is UtcOffset && other.inMinutes == inMinutes;

  @override
  int get hashCode => inMinutes.hashCode;
}
