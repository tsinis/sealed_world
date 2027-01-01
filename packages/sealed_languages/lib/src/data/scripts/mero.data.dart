part of "../../model/script/submodels/script.dart";

extension type const _MeroFactory._(ScriptMero _) implements ScriptMero {
  const new() : this._(const ScriptMero._());
}

/// A class that represents the Meroitic Hieroglyphs script.
@pragma("vm:deeply-immutable")
final class ScriptMero extends Script {
  /// {@template sealed_world.script_mero_constructor}
  /// Creates a instance of [ScriptMero] (Meroitic Hieroglyphs script).
  ///
  /// ISO 15924 Alpha-4 code: `Mero`, ISO 15924 Numeric code: `100`.
  /// {@endtemplate}
  const factory() = _MeroFactory;

  const new _()
    : super._(
        name: "Meroitic Hieroglyphs",
        code: "Mero",
        codeNumeric: "100",
        date: "2012-02-06",
        pva: "Meroitic_Hieroglyphs",
      );
}
