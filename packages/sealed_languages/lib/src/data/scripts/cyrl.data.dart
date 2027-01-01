part of "../../model/script/submodels/script.dart";

extension type const _CyrlFactory._(ScriptCyrl _) implements ScriptCyrl {
  const new() : this._(const ScriptCyrl._());
}

/// A class that represents the Cyrillic script.
@pragma("vm:deeply-immutable")
final class ScriptCyrl extends Script {
  /// {@template sealed_world.script_cyrl_constructor}
  /// Creates a instance of [ScriptCyrl] (Cyrillic script).
  ///
  /// ISO 15924 Alpha-4 code: `Cyrl`, ISO 15924 Numeric code: `220`.
  /// {@endtemplate}
  const factory() = _CyrlFactory;

  const new _()
    : super._(
        name: "Cyrillic",
        code: "Cyrl",
        codeNumeric: "220",
        date: "2004-05-01",
        pva: "Cyrillic",
      );
}
