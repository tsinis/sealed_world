part of "../../model/script/submodels/script.dart";

extension type const _PhagFactory._(ScriptPhag _) implements ScriptPhag {
  const new() : this._(const ScriptPhag._());
}

/// A class that represents the Phags-pa script.
@pragma("vm:deeply-immutable")
final class ScriptPhag extends Script {
  /// {@template sealed_world.script_phag_constructor}
  /// Creates a instance of [ScriptPhag] (Phags-pa script).
  ///
  /// ISO 15924 Alpha-4 code: `Phag`, ISO 15924 Numeric code: `331`.
  /// {@endtemplate}
  const factory() = _PhagFactory;

  const new _()
    : super._(
        name: "Phags-pa",
        code: "Phag",
        codeNumeric: "331",
        date: "2006-10-10",
        pva: "Phags_Pa",
      );
}
