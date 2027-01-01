import "package:flutter/widgets.dart" show BuildContext;

import "../../interfaces/decorated_flag_interface.dart";
import "../../theme/flag_theme.dart";

/// This extension provides convenient access to the [DecoratedFlagInterface]
/// from the [BuildContext].
///
/// It allows you to easily retrieve the flag theme data associated with the
/// current context without having to explicitly call
/// `FlagTheme.maybeOf(context)`.
extension WorldFlagsBuildContextExtension on BuildContext {
  /// Retrieves the [DecoratedFlagInterface] of the closest [FlagTheme] from the
  /// current context, or `null` if there is none.
  DecoratedFlagInterface? get flagTheme => FlagTheme.maybeOf(this);
}
