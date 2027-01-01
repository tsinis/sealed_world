part of "../../model/script/submodels/script.dart";

extension type const _MlymFactory._(ScriptMlym _) implements ScriptMlym {
  const new() : this._(const ScriptMlym._());
}

/// A class that represents the Malayalam script.
@pragma("vm:deeply-immutable")
final class ScriptMlym extends Script {
  /// {@template sealed_world.script_mlym_constructor}
  /// Creates a instance of [ScriptMlym] (Malayalam script).
  ///
  /// ISO 15924 Alpha-4 code: `Mlym`, ISO 15924 Numeric code: `347`.
  /// {@endtemplate}
  const factory() = _MlymFactory;

  const new _()
    : super._(
        name: "Malayalam",
        code: "Mlym",
        codeNumeric: "347",
        date: "2004-05-01",
        pva: "Malayalam",
      );
}
