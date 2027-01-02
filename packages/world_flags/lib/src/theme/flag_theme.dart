import "package:flutter/foundation.dart";
import "package:flutter/widgets.dart";

import "../interfaces/decorated_flag_interface.dart";
import "decorated_flag_data.dart";

/// An inherited widget that defines the visual props for flags in its subtree.
///
/// This provides a widgets-level theme carrier for [DecoratedFlagInterface]
/// data, decoupled from the Material library.
final class const FlagTheme({
  /// The flag properties provided down the widget tree.
  // ignore: prefer-widget-private-members, it's a public API of the theme.
  required final DecoratedFlagInterface data,
  required super.child,
  super.key,
}) extends InheritedTheme implements DecoratedFlagInterface {
  /// Creates a [FlagTheme] with the given [data].
  ///
  /// - [data]: The flag properties to provide down the widget tree. To reuse
  ///   those of another [FlagTheme], pass its [data] and not the widget itself:
  ///   widgets are compared by identity, so flags would rebuild needlessly.
  /// - [child]: The widget subtree below this theme in the tree hierarchy.
  this;

  /// Returns the [DecoratedFlagInterface] from the closest [FlagTheme]
  /// instance that encloses the given context.
  ///
  /// If no [FlagTheme] is found, it returns a default all-null instance.
  static DecoratedFlagInterface of(BuildContext context) =>
      maybeOf(context) ?? const DecoratedFlagData();

  /// Returns the [DecoratedFlagInterface] from the closest [FlagTheme]
  /// instance that encloses the given context.
  ///
  /// Returns `null` if no [FlagTheme] is found.
  static DecoratedFlagInterface? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<FlagTheme>()?.data;

  @override
  double? get aspectRatio => data.aspectRatio;

  @override
  BoxDecoration? get decoration => data.decoration;

  @override
  DecorationPosition? get decorationPosition => data.decorationPosition;

  @override
  EdgeInsetsGeometry? get padding => data.padding;

  @override
  double? get height => data.height;

  @override
  double? get width => data.width;

  /// A widget to display in the foreground of the flags, unlike the [child],
  /// which is the widget subtree below this theme.
  @override
  Widget? get flagChild => data.flagChild;

  @override
  bool updateShouldNotify(FlagTheme oldWidget) => data != oldWidget.data;

  @override
  Widget wrap(BuildContext context, Widget child) =>
      FlagTheme(data: data, child: child);

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<DecoratedFlagInterface>("data", data));
  }
}
