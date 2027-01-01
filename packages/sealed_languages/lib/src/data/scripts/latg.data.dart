part of "../../model/script/submodels/script.dart";

extension type const _LatgFactory._(ScriptLatg _) implements ScriptLatg {
  const new() : this._(const ScriptLatg._());
}

/// A class that represents the Latin (Gaelic variant) script.
@pragma("vm:deeply-immutable")
final class ScriptLatg extends Script {
  /// {@template sealed_world.script_latg_constructor}
  /// Creates a instance of [ScriptLatg] (Latin (Gaelic variant) script).
  ///
  /// ISO 15924 Alpha-4 code: `Latg`, ISO 15924 Numeric code: `216`.
  /// {@endtemplate}
  const factory() = _LatgFactory;

  const new _()
    : super._(
        name: "Latin (Gaelic variant)",
        code: "Latg",
        codeNumeric: "216",
        date: "2004-05-01",
      );
}
