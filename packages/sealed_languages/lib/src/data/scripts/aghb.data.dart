part of "../../model/script/submodels/script.dart";

extension type const _AghbFactory._(ScriptAghb _) implements ScriptAghb {
  const new() : this._(const ScriptAghb._());
}

/// A class that represents the Caucasian Albanian script.
@pragma("vm:deeply-immutable")
final class ScriptAghb extends Script {
  /// {@template sealed_world.script_aghb_constructor}
  /// Creates a instance of [ScriptAghb] (Caucasian Albanian script).
  ///
  /// ISO 15924 Alpha-4 code: `Aghb`, ISO 15924 Numeric code: `239`.
  /// {@endtemplate}
  const factory() = _AghbFactory;

  const new _()
    : super._(
        name: "Caucasian Albanian",
        code: "Aghb",
        codeNumeric: "239",
        date: "2014-11-15",
        pva: "Caucasian_Albanian",
      );
}
