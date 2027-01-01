part of "submodels/script.dart";

/// A class that represents a writing system.
///
/// A writing system is a set of symbols used to represent the sounds of a
/// language. Examples of writing systems include the Latin alphabet, the
/// Cyrillic alphabet, the Chinese script, etc.
@pragma("vm:deeply-immutable")
final class WritingSystem implements Named<String> {
  /// Creates a new instance of [WritingSystem] with the specified name.
  ///
  /// The [name] parameter is a non-empty string that represents the name of
  /// the writing system.
  const new({required this.name})
    : assert(name.length > 0, "`name` should not be empty!");

  @override
  final String name;

  @override
  String toString({bool short = true}) => 'WritingSystem(name: "$name")';
}
