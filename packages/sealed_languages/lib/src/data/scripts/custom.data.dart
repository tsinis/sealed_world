part of "../../model/script/submodels/script.dart";

/// A class that represents the user-defined custom script.
@pragma("vm:deeply-immutable")
final class const ScriptCustom({
  super.code,
  super.codeNumeric,
  super.date,
  super.name,
  super.pva,
}) extends Script {
  /// Creates a custom instance of [Script] (non-standard, custom script).
  this : super._permissive();
}
