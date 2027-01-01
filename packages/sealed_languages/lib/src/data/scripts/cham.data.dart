part of "../../model/script/submodels/script.dart";

extension type const _ChamFactory._(ScriptCham _) implements ScriptCham {
  const new() : this._(const ScriptCham._());
}

/// A class that represents the Cham script.
@pragma("vm:deeply-immutable")
final class ScriptCham extends Script {
  /// {@template sealed_world.script_cham_constructor}
  /// Creates a instance of [ScriptCham] (Cham script).
  ///
  /// ISO 15924 Alpha-4 code: `Cham`, ISO 15924 Numeric code: `358`.
  /// {@endtemplate}
  const factory() = _ChamFactory;

  const new _()
    : super._(
        name: "Cham",
        code: "Cham",
        codeNumeric: "358",
        date: "2009-11-11",
        pva: "Cham",
      );
}
