part of "../../model/script/submodels/script.dart";

extension type const _ArmnFactory._(ScriptArmn _) implements ScriptArmn {
  const new() : this._(const ScriptArmn._());
}

/// A class that represents the Armenian script.
@pragma("vm:deeply-immutable")
final class ScriptArmn extends Script {
  /// {@template sealed_world.script_armn_constructor}
  /// Creates a instance of [ScriptArmn] (Armenian script).
  ///
  /// ISO 15924 Alpha-4 code: `Armn`, ISO 15924 Numeric code: `230`.
  /// {@endtemplate}
  const factory() = _ArmnFactory;

  const new _()
    : super._(
        name: "Armenian",
        code: "Armn",
        codeNumeric: "230",
        date: "2004-05-01",
        pva: "Armenian",
      );
}
