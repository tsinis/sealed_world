part of "../../model/script/submodels/script.dart";

extension type const _SarbFactory._(ScriptSarb _) implements ScriptSarb {
  const new() : this._(const ScriptSarb._());
}

/// A class that represents the Old South Arabian script.
@pragma("vm:deeply-immutable")
final class ScriptSarb extends Script {
  /// {@template sealed_world.script_sarb_constructor}
  /// Creates a instance of [ScriptSarb] (Old South Arabian script).
  ///
  /// ISO 15924 Alpha-4 code: `Sarb`, ISO 15924 Numeric code: `105`.
  /// {@endtemplate}
  const factory() = _SarbFactory;

  const new _()
    : super._(
        name: "Old South Arabian",
        code: "Sarb",
        codeNumeric: "105",
        date: "2009-06-01",
        pva: "Old_South_Arabian",
      );
}
