part of "../../model/script/submodels/script.dart";

extension type const _EgypFactory._(ScriptEgyp _) implements ScriptEgyp {
  const new() : this._(const ScriptEgyp._());
}

/// A class that represents the Egyptian hieroglyphs script.
@pragma("vm:deeply-immutable")
final class ScriptEgyp extends Script {
  /// {@template sealed_world.script_egyp_constructor}
  /// Creates a instance of [ScriptEgyp] (Egyptian hieroglyphs script).
  ///
  /// ISO 15924 Alpha-4 code: `Egyp`, ISO 15924 Numeric code: `050`.
  /// {@endtemplate}
  const factory() = _EgypFactory;

  const new _()
    : super._(
        name: "Egyptian hieroglyphs",
        code: "Egyp",
        codeNumeric: "050",
        date: "2009-06-01",
        pva: "Egyptian_Hieroglyphs",
      );
}
