import "package:sealed_currencies/sealed_currencies.dart" show IsoObject, Named;

part "../../data/geo/continental_sections.data.dart";
part "../../data/geo/continents.data.dart";
part "submodels/continent.dart";
part "submodels/subregion.dart";

/// A class that represents a region of the world.
///
/// The region class is a class that represents a region of the
/// world. It consists of a [String] value that represents the name of the
/// region. The [name] field is required and must not be empty.
///
/// Base type shared by continent and subregion models.
///
/// {@template sealed_world.continent_example}
/// Example usage:
///
/// ```dart
/// import 'package:sealed_countries/sealed_countries.dart';
///
/// void main() {
///   final europe = Continent.fromName('Europe');
///   assert(europe.name == 'Europe');
///
///   final africa = Continent.maybeFromValue<String>('Africa');
///   assert(africa?.name == 'Africa');
///
///   final unknown = Continent.maybeFromValue<int>(42);
///   assert(unknown == null);
/// }
/// ```
/// {@endtemplate}
@pragma("vm:deeply-immutable")
final class Region implements Named<String> {
  /// Creates a new Region object with the given name.
  ///
  /// The [name] parameter is required and must not be empty.
  const new({required this.name});

  /// The name of the region.
  @override
  final String name;

  @override
  String toString({bool short = true}) => 'Region(name: "$name")';
}
