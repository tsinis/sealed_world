part of "../../model/script/submodels/script.dart";

extension type const _RoroFactory._(ScriptRoro _) implements ScriptRoro {
  const new() : this._(const ScriptRoro._());
}

/// A class that represents the Rongorongo script.
@pragma("vm:deeply-immutable")
final class ScriptRoro extends Script {
  /// {@template sealed_world.script_roro_constructor}
  /// Creates a instance of [ScriptRoro] (Rongorongo script).
  ///
  /// ISO 15924 Alpha-4 code: `Roro`, ISO 15924 Numeric code: `620`.
  /// {@endtemplate}
  const factory() = _RoroFactory;

  const new _()
    : super._(
        name: "Rongorongo",
        code: "Roro",
        codeNumeric: "620",
        date: "2004-05-01",
      );
}
