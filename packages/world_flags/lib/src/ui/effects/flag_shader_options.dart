import "dart:ui" show Offset;

import "package:flutter/foundation.dart";

import "flag_shader_surface.dart" show FlagShaderSurface;

/// Immutable configuration for waved-flag style shader delegates.
///
/// These options describe purely visual preferences (amplitude, turbulence,
/// highlights, etc.) and can be stored inside via `DecoratedFlagInterface` or
/// supplied to a [FlagShaderSurface]. They do *not* manage shader life-cycles,
/// tickers, or GPU resources.
///
/// ### Usage
///
/// ```dart
/// import 'package:sealed_countries/sealed_countries.dart';
/// import 'package:world_flags/world_flags.dart';
///
/// void main() {
///   const options = FlagShaderOptions(
///     waveAmplitude: 0.04,
///     turbulence: 0.6,
///   );
///   final surface = FlagShaderSurface(
///     const CountryUsa(),
///     options: options,
///   );
///   assert(surface.options.waveAmplitude == 0.04);
/// }
/// ```
///
/// ### Recommendations
/// - Works best for flags rendered at widths >= 320 logical pixels; extremely
///   small icons cannot showcase the cloth motion and may look blurry.
/// - Shader effects are relatively GPU intensive; avoid animating multiple
///   full-size flags simultaneously on low-end devices.
/// - Maintain sufficient padding/"breathing space" above and below the flag when
///   increasing [waveAmplitude] to minimize clipping artifacts.
@immutable
final class const FlagShaderOptions({
  /// Whether animation should advance automatically using a ticker.
  final bool animate = true,

  /// Multiplier applied to time advancement for slower/faster motion.
  final double animationSpeed = 1,

  /// Phase used when [animate] is `false`; determines frozen pose.
  final double frozenPhase = 0.25,

  /// Primary wave amplitude controlling displacement magnitude.
  final double waveAmplitude = 0.03,

  /// Primary wave frequency; higher values add more folds within the flag.
  final double waveFrequency = 2,

  /// Phase offset applied to the primary wave function.
  final double wavePhaseShift = 0,

  /// Secondary wave amplitude for layered, softer motion.
  final double secondaryAmplitude = 0.02,

  /// Secondary wave frequency for the supplemental wave layer.
  final double secondaryFrequency = 1.8,

  /// Pins the hoist (left) edge to the flag pole, reducing displacement there.
  final bool leftEdgePinned = true,

  /// Pins the fly (right) edge to dampen movement.
  final bool rightEdgePinned = false,

  /// Distance (0-1) over which the pinning mask eases in.
  final double pinSoftness = 0.15,

  /// Margin reserved near pinned edges where displacement should be minimal.
  final double poleMargin = 0.02,

  /// Enables lighting calculations (folds, shading, highlights).
  final bool shadingEnabled = true,

  /// Strength of the fold/jitter applied along the vertical axis.
  final double foldStrength = 0.4,

  /// Brightness boost applied on lit areas.
  final double highlightStrength = 0.3,

  /// Darkness applied to shadowed folds.
  final double shadowStrength = 0.3,

  /// Intensity of the silky sheen running across the fabric.
  final double sheenStrength = 0.1,

  /// Frequency of the sheen shimmer.
  final double sheenFrequency = 4,

  /// Fake perspective intensity (use small values, e.g. 0.1).
  final double perspective = 0.12,

  /// Seed that randomizes the noise/turbulence field.
  final double seed = 1,

  /// Global turbulence factor that adds organic irregularities.
  final double turbulence = 0.8,

  /// Default wave direction, normalized by the shader (so only its direction
  /// matters, not its length).
  final Offset waveDirection = const Offset(0.8, 0.3),

  /// Visibility of the procedural cloth texture (0 = off, 1 = fully visible).
  final double fabricVisibility = 0,

  /// Whether to clip shader output to flag bounds.
  final bool clipContent = false,

  /// Scale applied to the source flag before shader processing when
  /// [clipContent] is false, leaving headroom for overflow.
  final double overflowScale = 0.9,
}) {
  /// Creates a new set of shader options.
  this;

  @override
  String toString() =>
      "FlagShaderOptions(animate: $animate, "
      "animationSpeed: $animationSpeed, frozenPhase: $frozenPhase, "
      "waveAmplitude: $waveAmplitude, waveFrequency: $waveFrequency, "
      "wavePhaseShift: $wavePhaseShift, "
      "secondaryAmplitude: $secondaryAmplitude, "
      "secondaryFrequency: $secondaryFrequency, "
      "leftEdgePinned: $leftEdgePinned, rightEdgePinned: $rightEdgePinned, "
      "pinSoftness: $pinSoftness, poleMargin: $poleMargin, "
      "shadingEnabled: $shadingEnabled, foldStrength: $foldStrength, "
      "highlightStrength: $highlightStrength, shadowStrength: $shadowStrength, "
      "sheenStrength: $sheenStrength, sheenFrequency: $sheenFrequency, "
      "perspective: $perspective, seed: $seed, turbulence: $turbulence, "
      "waveDirection: $waveDirection, fabricVisibility: $fabricVisibility, "
      "clipContent: $clipContent, overflowScale: $overflowScale)";

  /// Returns a copy with selectively replaced fields.
  FlagShaderOptions copyWith({
    bool? animate,
    double? animationSpeed,
    double? frozenPhase,
    double? waveAmplitude,
    double? waveFrequency,
    double? wavePhaseShift,
    double? secondaryAmplitude,
    double? secondaryFrequency,
    bool? leftEdgePinned,
    bool? rightEdgePinned,
    double? pinSoftness,
    double? poleMargin,
    bool? shadingEnabled,
    double? foldStrength,
    double? highlightStrength,
    double? shadowStrength,
    double? sheenStrength,
    double? sheenFrequency,
    double? perspective,
    double? seed,
    double? turbulence,
    Offset? waveDirection,
    double? fabricVisibility,
    bool? clipContent,
    double? overflowScale,
  }) => FlagShaderOptions(
    animate: animate ?? this.animate,
    animationSpeed: animationSpeed ?? this.animationSpeed,
    frozenPhase: frozenPhase ?? this.frozenPhase,
    waveAmplitude: waveAmplitude ?? this.waveAmplitude,
    waveFrequency: waveFrequency ?? this.waveFrequency,
    wavePhaseShift: wavePhaseShift ?? this.wavePhaseShift,
    secondaryAmplitude: secondaryAmplitude ?? this.secondaryAmplitude,
    secondaryFrequency: secondaryFrequency ?? this.secondaryFrequency,
    leftEdgePinned: leftEdgePinned ?? this.leftEdgePinned,
    rightEdgePinned: rightEdgePinned ?? this.rightEdgePinned,
    pinSoftness: pinSoftness ?? this.pinSoftness,
    poleMargin: poleMargin ?? this.poleMargin,
    shadingEnabled: shadingEnabled ?? this.shadingEnabled,
    foldStrength: foldStrength ?? this.foldStrength,
    highlightStrength: highlightStrength ?? this.highlightStrength,
    shadowStrength: shadowStrength ?? this.shadowStrength,
    sheenStrength: sheenStrength ?? this.sheenStrength,
    sheenFrequency: sheenFrequency ?? this.sheenFrequency,
    perspective: perspective ?? this.perspective,
    seed: seed ?? this.seed,
    turbulence: turbulence ?? this.turbulence,
    waveDirection: waveDirection ?? this.waveDirection,
    fabricVisibility: fabricVisibility ?? this.fabricVisibility,
    clipContent: clipContent ?? this.clipContent,
    overflowScale: overflowScale ?? this.overflowScale,
  );

  @override
  int get hashCode => Object.hashAll([
    animate,
    animationSpeed,
    frozenPhase,
    waveAmplitude,
    waveFrequency,
    wavePhaseShift,
    secondaryAmplitude,
    secondaryFrequency,
    leftEdgePinned,
    rightEdgePinned,
    pinSoftness,
    poleMargin,
    shadingEnabled,
    foldStrength,
    highlightStrength,
    shadowStrength,
    sheenStrength,
    sheenFrequency,
    perspective,
    seed,
    turbulence,
    waveDirection,
    fabricVisibility,
    clipContent,
    overflowScale,
  ]);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    // ignore: avoid-complex-conditions, it's regular == override in big class.
    return other is FlagShaderOptions &&
        other.animate == animate &&
        other.animationSpeed == animationSpeed &&
        other.frozenPhase == frozenPhase &&
        other.waveAmplitude == waveAmplitude &&
        other.waveFrequency == waveFrequency &&
        other.wavePhaseShift == wavePhaseShift &&
        other.secondaryAmplitude == secondaryAmplitude &&
        other.secondaryFrequency == secondaryFrequency &&
        other.leftEdgePinned == leftEdgePinned &&
        other.rightEdgePinned == rightEdgePinned &&
        other.pinSoftness == pinSoftness &&
        other.poleMargin == poleMargin &&
        other.shadingEnabled == shadingEnabled &&
        other.foldStrength == foldStrength &&
        other.highlightStrength == highlightStrength &&
        other.shadowStrength == shadowStrength &&
        other.sheenStrength == sheenStrength &&
        other.sheenFrequency == sheenFrequency &&
        other.perspective == perspective &&
        other.seed == seed &&
        other.turbulence == turbulence &&
        other.waveDirection == waveDirection &&
        other.fabricVisibility == fabricVisibility &&
        other.clipContent == clipContent &&
        other.overflowScale == overflowScale;
  }
}
