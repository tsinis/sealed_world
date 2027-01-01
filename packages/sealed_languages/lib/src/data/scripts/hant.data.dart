part of "../../model/script/submodels/script.dart";

extension type const _HantFactory._(ScriptHant _) implements ScriptHant {
  const new() : this._(const ScriptHant._());
}

/// A class that represents the Han (Traditional variant) script.
@pragma("vm:deeply-immutable")
final class ScriptHant extends Script {
  /// {@template sealed_world.script_hant_constructor}
  /// Creates a instance of [ScriptHant] (Han (Traditional variant) script).
  ///
  /// ISO 15924 Alpha-4 code: `Hant`, ISO 15924 Numeric code: `502`.
  /// {@endtemplate}
  const factory() = _HantFactory;

  const new _()
    : super._(
        name: "Han (Traditional variant)",
        code: "Hant",
        codeNumeric: "502",
        date: "2004-05-29",
      );
}
