part of "../../model/script/submodels/script.dart";

extension type const _PiqdFactory._(ScriptPiqd _) implements ScriptPiqd {
  const new() : this._(const ScriptPiqd._());
}

/// A class that represents the Klingon (KLI pIqaD) script.
@pragma("vm:deeply-immutable")
final class ScriptPiqd extends Script {
  /// {@template sealed_world.script_piqd_constructor}
  /// Creates a instance of [ScriptPiqd] (Klingon (KLI pIqaD) script).
  ///
  /// ISO 15924 Alpha-4 code: `Piqd`, ISO 15924 Numeric code: `293`.
  /// {@endtemplate}
  const factory() = _PiqdFactory;

  const new _()
    : super._(
        name: "Klingon (KLI pIqaD)",
        code: "Piqd",
        codeNumeric: "293",
        date: "2015-12-16",
      );
}
