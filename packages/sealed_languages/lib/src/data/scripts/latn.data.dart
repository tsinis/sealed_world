part of "../../model/script/submodels/script.dart";

extension type const _LatnFactory._(ScriptLatn _) implements ScriptLatn {
  const new() : this._(const ScriptLatn._());
}

/// A class that represents the Latin script.
@pragma("vm:deeply-immutable")
final class ScriptLatn extends Script {
  /// {@template sealed_world.script_latn_constructor}
  /// Creates a instance of [ScriptLatn] (Latin script).
  ///
  /// ISO 15924 Alpha-4 code: `Latn`, ISO 15924 Numeric code: `215`.
  /// {@endtemplate}
  const factory() = _LatnFactory;

  const new _()
    : super._(
        name: "Latin",
        code: "Latn",
        codeNumeric: "215",
        date: "2004-05-01",
        pva: "Latin",
      );
}
