part of "../../model/script/submodels/script.dart";

extension type const _KhojFactory._(ScriptKhoj _) implements ScriptKhoj {
  const new() : this._(const ScriptKhoj._());
}

/// A class that represents the Khojki script.
@pragma("vm:deeply-immutable")
final class ScriptKhoj extends Script {
  /// {@template sealed_world.script_khoj_constructor}
  /// Creates a instance of [ScriptKhoj] (Khojki script).
  ///
  /// ISO 15924 Alpha-4 code: `Khoj`, ISO 15924 Numeric code: `322`.
  /// {@endtemplate}
  const factory() = _KhojFactory;

  const new _()
    : super._(
        name: "Khojki",
        code: "Khoj",
        codeNumeric: "322",
        date: "2014-11-15",
        pva: "Khojki",
      );
}
