part of "../../model/script/submodels/script.dart";

extension type const _ThaiFactory._(ScriptThai _) implements ScriptThai {
  const new() : this._(const ScriptThai._());
}

/// A class that represents the Thai script.
@pragma("vm:deeply-immutable")
final class ScriptThai extends Script {
  /// {@template sealed_world.script_thai_constructor}
  /// Creates a instance of [ScriptThai] (Thai script).
  ///
  /// ISO 15924 Alpha-4 code: `Thai`, ISO 15924 Numeric code: `352`.
  /// {@endtemplate}
  const factory() = _ThaiFactory;

  const new _()
    : super._(
        name: "Thai",
        code: "Thai",
        codeNumeric: "352",
        date: "2004-05-01",
        pva: "Thai",
      );
}
