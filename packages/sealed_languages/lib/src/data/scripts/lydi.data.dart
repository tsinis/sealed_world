part of "../../model/script/submodels/script.dart";

extension type const _LydiFactory._(ScriptLydi _) implements ScriptLydi {
  const new() : this._(const ScriptLydi._());
}

/// A class that represents the Lydian script.
@pragma("vm:deeply-immutable")
final class ScriptLydi extends Script {
  /// {@template sealed_world.script_lydi_constructor}
  /// Creates a instance of [ScriptLydi] (Lydian script).
  ///
  /// ISO 15924 Alpha-4 code: `Lydi`, ISO 15924 Numeric code: `116`.
  /// {@endtemplate}
  const factory() = _LydiFactory;

  const new _()
    : super._(
        name: "Lydian",
        code: "Lydi",
        codeNumeric: "116",
        date: "2007-07-02",
        pva: "Lydian",
      );
}
