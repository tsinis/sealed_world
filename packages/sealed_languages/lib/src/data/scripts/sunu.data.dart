part of "../../model/script/submodels/script.dart";

extension type const _SunuFactory._(ScriptSunu _) implements ScriptSunu {
  const new() : this._(const ScriptSunu._());
}

/// A class that represents the Sunuwar script.
@pragma("vm:deeply-immutable")
final class ScriptSunu extends Script {
  /// {@template sealed_world.script_sunu_constructor}
  /// Creates a instance of [ScriptSunu] (Sunuwar script).
  ///
  /// ISO 15924 Alpha-4 code: `Sunu`, ISO 15924 Numeric code: `274`.
  /// {@endtemplate}
  const factory() = _SunuFactory;

  const new _()
    : super._(
        name: "Sunuwar",
        code: "Sunu",
        codeNumeric: "274",
        date: "2021-12-03",
      );
}
