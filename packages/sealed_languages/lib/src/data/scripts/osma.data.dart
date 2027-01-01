part of "../../model/script/submodels/script.dart";

extension type const _OsmaFactory._(ScriptOsma _) implements ScriptOsma {
  const new() : this._(const ScriptOsma._());
}

/// A class that represents the Osmanya script.
@pragma("vm:deeply-immutable")
final class ScriptOsma extends Script {
  /// {@template sealed_world.script_osma_constructor}
  /// Creates a instance of [ScriptOsma] (Osmanya script).
  ///
  /// ISO 15924 Alpha-4 code: `Osma`, ISO 15924 Numeric code: `260`.
  /// {@endtemplate}
  const factory() = _OsmaFactory;

  const new _()
    : super._(
        name: "Osmanya",
        code: "Osma",
        codeNumeric: "260",
        date: "2004-05-01",
        pva: "Osmanya",
      );
}
