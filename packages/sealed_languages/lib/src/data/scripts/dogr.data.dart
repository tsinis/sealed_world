part of "../../model/script/submodels/script.dart";

extension type const _DogrFactory._(ScriptDogr _) implements ScriptDogr {
  const new() : this._(const ScriptDogr._());
}

/// A class that represents the Dogra script.
@pragma("vm:deeply-immutable")
final class ScriptDogr extends Script {
  /// {@template sealed_world.script_dogr_constructor}
  /// Creates a instance of [ScriptDogr] (Dogra script).
  ///
  /// ISO 15924 Alpha-4 code: `Dogr`, ISO 15924 Numeric code: `328`.
  /// {@endtemplate}
  const factory() = _DogrFactory;

  const new _()
    : super._(
        name: "Dogra",
        code: "Dogr",
        codeNumeric: "328",
        date: "2016-12-05",
        pva: "Dogra",
      );
}
