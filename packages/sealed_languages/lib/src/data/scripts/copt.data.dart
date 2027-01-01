part of "../../model/script/submodels/script.dart";

extension type const _CoptFactory._(ScriptCopt _) implements ScriptCopt {
  const new() : this._(const ScriptCopt._());
}

/// A class that represents the Coptic script.
@pragma("vm:deeply-immutable")
final class ScriptCopt extends Script {
  /// {@template sealed_world.script_copt_constructor}
  /// Creates a instance of [ScriptCopt] (Coptic script).
  ///
  /// ISO 15924 Alpha-4 code: `Copt`, ISO 15924 Numeric code: `204`.
  /// {@endtemplate}
  const factory() = _CoptFactory;

  const new _()
    : super._(
        name: "Coptic",
        code: "Copt",
        codeNumeric: "204",
        date: "2006-06-21",
        pva: "Coptic",
      );
}
