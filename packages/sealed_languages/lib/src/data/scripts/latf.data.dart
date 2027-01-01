part of "../../model/script/submodels/script.dart";

extension type const _LatfFactory._(ScriptLatf _) implements ScriptLatf {
  const new() : this._(const ScriptLatf._());
}

/// A class that represents the Latin (Fraktur variant) script.
@pragma("vm:deeply-immutable")
final class ScriptLatf extends Script {
  /// {@template sealed_world.script_latf_constructor}
  /// Creates a instance of [ScriptLatf] (Latin (Fraktur variant) script).
  ///
  /// ISO 15924 Alpha-4 code: `Latf`, ISO 15924 Numeric code: `217`.
  /// {@endtemplate}
  const factory() = _LatfFactory;

  const new _()
    : super._(
        name: "Latin (Fraktur variant)",
        code: "Latf",
        codeNumeric: "217",
        date: "2004-05-01",
      );
}
