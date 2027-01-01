part of "../../model/geo/region.dart";

/// Represents the continent of Europe.
///
/// This class extends the [Continent] class and sets its [name]
/// property to "Europe".
///
/// Example:
///
/// ```dart
/// import 'package:sealed_countries/sealed_countries.dart';
///
/// void main() {
///   const europe = Europe();
///   assert(europe.name == 'Europe');
/// }
/// ```
@pragma("vm:deeply-immutable")
final class const Europe() extends Continent {
  /// Creates a new [Europe] instance.
  this : super(name: "Europe");
}

/// Represents the continent of Africa.
///
/// This class extends the [Continent] class and sets its [name] property to
/// "Africa".
///
/// Example:
///
/// ```dart
/// import 'package:sealed_countries/sealed_countries.dart';
///
/// void main() {
///   const africa = Africa();
///   assert(africa.name == 'Africa');
/// }
/// ```
@pragma("vm:deeply-immutable")
final class const Africa() extends Continent {
  /// Creates a new [Africa] instance.
  this : super(name: "Africa");
}

/// Represents the continent of the Americas.
///
/// This class extends the [Continent] class and sets its [name] property to
/// "Americas".
///
/// Example:
///
/// ```dart
/// import 'package:sealed_countries/sealed_countries.dart';
///
/// void main() {
///   const americas = Americas();
///   assert(americas.name == 'Americas');
/// }
/// ```
@pragma("vm:deeply-immutable")
final class const Americas() extends Continent {
  /// Creates a new [Americas] instance.
  this : super(name: "Americas");
}

/// Represents the continent of Asia.
///
/// This class extends the [Continent] class and sets its [name] property to
/// "Asia".
///
/// Example:
///
/// ```dart
/// import 'package:sealed_countries/sealed_countries.dart';
///
/// void main() {
///   const asia = Asia();
///   assert(asia.name == 'Asia');
/// }
/// ```
@pragma("vm:deeply-immutable")
final class const Asia() extends Continent {
  /// Creates a new [Asia] instance.
  this : super(name: "Asia");
}

/// Represents the continent of Antarctica.
///
/// This class extends the [Continent] class and sets its [name] property to
/// "Antarctica".
///
/// Example:
///
/// ```dart
/// import 'package:sealed_countries/sealed_countries.dart';
///
/// void main() {
///   const antarctica = Antarctica();
///   assert(antarctica.name == 'Antarctica');
/// }
/// ```
@pragma("vm:deeply-immutable")
final class const Antarctica() extends Continent {
  /// Creates a new [Antarctica] instance.
  this : super(name: "Antarctica");
}

/// Represents the continent of Oceania.
///
/// This class extends the [Continent] class and sets its [name] property to
/// "Oceania".
///
/// Example:
///
/// ```dart
/// import 'package:sealed_countries/sealed_countries.dart';
///
/// void main() {
///   const oceania = Oceania();
///   assert(oceania.name == 'Oceania');
/// }
/// ```
@pragma("vm:deeply-immutable")
final class const Oceania() extends Continent {
  /// Creates a new [Oceania] instance.
  this : super(name: "Oceania");
}
