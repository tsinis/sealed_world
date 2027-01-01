part of "../../model/script/submodels/script.dart";

extension type const _UgarFactory._(ScriptUgar _) implements ScriptUgar {
  const new() : this._(const ScriptUgar._());
}

/// A class that represents the Ugaritic script.
@pragma("vm:deeply-immutable")
final class ScriptUgar extends Script {
  /// {@template sealed_world.script_ugar_constructor}
  /// Creates a instance of [ScriptUgar] (Ugaritic script).
  ///
  /// ISO 15924 Alpha-4 code: `Ugar`, ISO 15924 Numeric code: `040`.
  /// {@endtemplate}
  const factory() = _UgarFactory;

  const new _()
    : super._(
        name: "Ugaritic",
        code: "Ugar",
        codeNumeric: "040",
        date: "2004-05-01",
        pva: "Ugaritic",
      );
}
