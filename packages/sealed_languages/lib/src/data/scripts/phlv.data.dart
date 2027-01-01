part of "../../model/script/submodels/script.dart";

extension type const _PhlvFactory._(ScriptPhlv _) implements ScriptPhlv {
  const new() : this._(const ScriptPhlv._());
}

/// A class that represents the Book Pahlavi script.
@pragma("vm:deeply-immutable")
final class ScriptPhlv extends Script {
  /// {@template sealed_world.script_phlv_constructor}
  /// Creates a instance of [ScriptPhlv] (Book Pahlavi script).
  ///
  /// ISO 15924 Alpha-4 code: `Phlv`, ISO 15924 Numeric code: `133`.
  /// {@endtemplate}
  const factory() = _PhlvFactory;

  const new _()
    : super._(
        name: "Book Pahlavi",
        code: "Phlv",
        codeNumeric: "133",
        date: "2007-07-15",
      );
}
