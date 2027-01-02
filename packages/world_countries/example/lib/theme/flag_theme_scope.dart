import "package:flutter/widgets.dart";

import "flag_theme_controller.dart";

/// Inherited notifier providing access to [FlagThemeController]. Wrap a subtree
/// with this to allow updating the `FlagTheme` dynamically.
class const FlagThemeScope(
  FlagThemeController notifier, {
  required super.child,
  super.key,
}) extends InheritedNotifier<FlagThemeController> {
  this : super(notifier: notifier);

  static FlagThemeController? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<FlagThemeScope>()?.notifier;
}
