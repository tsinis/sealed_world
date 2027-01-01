part of "../../model/script/submodels/script.dart";

extension type const _OsgeFactory._(ScriptOsge _) implements ScriptOsge {
  const new() : this._(const ScriptOsge._());
}

/// A class that represents the Osage script.
@pragma("vm:deeply-immutable")
final class ScriptOsge extends Script {
  /// {@template sealed_world.script_osge_constructor}
  /// Creates a instance of [ScriptOsge] (Osage script).
  ///
  /// ISO 15924 Alpha-4 code: `Osge`, ISO 15924 Numeric code: `219`.
  /// {@endtemplate}
  const factory() = _OsgeFactory;

  const new _()
    : super._(
        name: "Osage",
        code: "Osge",
        codeNumeric: "219",
        date: "2016-12-05",
        pva: "Osage",
      );
}
