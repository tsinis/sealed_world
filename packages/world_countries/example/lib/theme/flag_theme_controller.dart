// ignore_for_file: prefer-class-destructuring

import "package:flutter/widgets.dart";
import "package:world_countries/world_countries.dart";

/// Controller that holds a mutable [DecoratedFlagData] as [ChangeNotifier].
class FlagThemeController([var DecoratedFlagData _theme = _defaultTheme])
    extends ChangeNotifier {
  static const defaultBorder = BorderSide(
    strokeAlign: BorderSide.strokeAlignOutside,
  );

  // ignore: avoid-explicit-type-declaration, vs specify_nonobvious_property_types.
  static const BorderRadius defaultBorderRadius = BorderRadius.zero;
  static const _defaultTheme = DecoratedFlagData(
    decorationPosition: DecorationPosition.background,
    aspectRatio: FlagConstants.defaultAspectRatio,
    height: 18,
    decoration: BoxDecoration(
      borderRadius: defaultBorderRadius,
      border: Border.fromBorderSide(defaultBorder),
    ),
  );

  double get aspectRatio =>
      _theme.aspectRatio ?? FlagConstants.defaultAspectRatio;
  DecoratedFlagData get theme => _theme;

  void reset() => _setTheme();

  set aspectRatio(double? value) => _setTheme(
    _theme.copyWith(aspectRatio: value ?? _defaultTheme.aspectRatio),
  );

  void setDecoration(BoxDecoration? decoration) =>
      _setTheme(_theme.copyWith(decoration: decoration));

  void _setTheme([DecoratedFlagData newTheme = _defaultTheme]) {
    if (newTheme == _theme) return;
    _theme = newTheme;
    notifyListeners();
  }
}
