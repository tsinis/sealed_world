part of "../../model/script/submodels/script.dart";

extension type const _SamrFactory._(ScriptSamr _) implements ScriptSamr {
  const new() : this._(const ScriptSamr._());
}

/// A class that represents the Samaritan script.
@pragma("vm:deeply-immutable")
final class ScriptSamr extends Script {
  /// {@template sealed_world.script_samr_constructor}
  /// Creates a instance of [ScriptSamr] (Samaritan script).
  ///
  /// ISO 15924 Alpha-4 code: `Samr`, ISO 15924 Numeric code: `123`.
  /// {@endtemplate}
  const factory() = _SamrFactory;

  const new _()
    : super._(
        name: "Samaritan",
        code: "Samr",
        codeNumeric: "123",
        date: "2009-06-01",
        pva: "Samaritan",
      );
}
