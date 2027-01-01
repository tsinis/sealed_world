part of "../../model/script/submodels/script.dart";

extension type const _MahjFactory._(ScriptMahj _) implements ScriptMahj {
  const new() : this._(const ScriptMahj._());
}

/// A class that represents the Mahajani script.
@pragma("vm:deeply-immutable")
final class ScriptMahj extends Script {
  /// {@template sealed_world.script_mahj_constructor}
  /// Creates a instance of [ScriptMahj] (Mahajani script).
  ///
  /// ISO 15924 Alpha-4 code: `Mahj`, ISO 15924 Numeric code: `314`.
  /// {@endtemplate}
  const factory() = _MahjFactory;

  const new _()
    : super._(
        name: "Mahajani",
        code: "Mahj",
        codeNumeric: "314",
        date: "2014-11-15",
        pva: "Mahajani",
      );
}
