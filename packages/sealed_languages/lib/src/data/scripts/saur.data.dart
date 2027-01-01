part of "../../model/script/submodels/script.dart";

extension type const _SaurFactory._(ScriptSaur _) implements ScriptSaur {
  const new() : this._(const ScriptSaur._());
}

/// A class that represents the Saurashtra script.
@pragma("vm:deeply-immutable")
final class ScriptSaur extends Script {
  /// {@template sealed_world.script_saur_constructor}
  /// Creates a instance of [ScriptSaur] (Saurashtra script).
  ///
  /// ISO 15924 Alpha-4 code: `Saur`, ISO 15924 Numeric code: `344`.
  /// {@endtemplate}
  const factory() = _SaurFactory;

  const new _()
    : super._(
        name: "Saurashtra",
        code: "Saur",
        codeNumeric: "344",
        date: "2007-07-02",
        pva: "Saurashtra",
      );
}
