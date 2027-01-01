part of "../../model/script/submodels/script.dart";

extension type const _IndsFactory._(ScriptInds _) implements ScriptInds {
  const new() : this._(const ScriptInds._());
}

/// A class that represents the Indus (Harappan) script.
@pragma("vm:deeply-immutable")
final class ScriptInds extends Script {
  /// {@template sealed_world.script_inds_constructor}
  /// Creates a instance of [ScriptInds] (Indus (Harappan) script).
  ///
  /// ISO 15924 Alpha-4 code: `Inds`, ISO 15924 Numeric code: `610`.
  /// {@endtemplate}
  const factory() = _IndsFactory;

  const new _()
    : super._(
        name: "Indus (Harappan)",
        code: "Inds",
        codeNumeric: "610",
        date: "2004-05-01",
      );
}
