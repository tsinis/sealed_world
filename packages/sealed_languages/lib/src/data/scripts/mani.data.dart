part of "../../model/script/submodels/script.dart";

extension type const _ManiFactory._(ScriptMani _) implements ScriptMani {
  const new() : this._(const ScriptMani._());
}

/// A class that represents the Manichaean script.
@pragma("vm:deeply-immutable")
final class ScriptMani extends Script {
  /// {@template sealed_world.script_mani_constructor}
  /// Creates a instance of [ScriptMani] (Manichaean script).
  ///
  /// ISO 15924 Alpha-4 code: `Mani`, ISO 15924 Numeric code: `139`.
  /// {@endtemplate}
  const factory() = _ManiFactory;

  const new _()
    : super._(
        name: "Manichaean",
        code: "Mani",
        codeNumeric: "139",
        date: "2014-11-15",
        pva: "Manichaean",
      );
}
