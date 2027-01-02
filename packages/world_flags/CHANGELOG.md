## 4.0.0

🎉 New major release without Material!

BREAKING CHANGES

- The deprecated `child` of all flags, `DecoratedFlagInterface` and `DecoratedFlagWidget` (the parameter of their constructors and `copyWith` methods, and the getter) was removed, use `flagChild`.
- The deprecated `FlagThemeData` (the Material `ThemeExtension`) was removed with `toThemeData()`, use `FlagTheme` with `DecoratedFlagData` and `toData()`. Flags no longer read anything from the `ThemeData.extensions`.
- `FlagTheme.fallbackResolvers` and `FlagTheme.debugResetFallbackResolvers` were removed, so `context.flagTheme`, `FlagTheme.of` and `FlagTheme.maybeOf` only return the data of the closest `FlagTheme`.
- The deprecated `StarFlag`, `MoonFlag`, `EllipseFlag`, `RectangleFlag`, `TriangleFlag` and `MultiElementFlag` were removed, use `BasicFlag`.
- The deprecated `SimpleShieldPainter.withDividers`, `SimpleShieldPainter.outlinedWithDividers` and `UnionJackPainter.halfWithDividers` were removed. No flag of the package used them.
- `DecoratedFlagData`, `FlagProperties`, `ColorsProperties`, `CustomElementsProperties` and `FlagShaderOptions` are now `final`, so they can no longer be extended or implemented. New fields can be added to them without a breaking change now.
- The package no longer depends on [material_ui](https://pub.dev/packages/material_ui). If you use it in your app, add it to your own `pubspec.yaml`.
- Includes the breaking changes of the underlying Dart packages, see the changelogs of [`sealed_countries`](https://pub.dev/packages/sealed_countries/changelog) 4.0.0, [`sealed_currencies`](https://pub.dev/packages/sealed_currencies/changelog) 4.0.0, [`sealed_languages`](https://pub.dev/packages/sealed_languages/changelog) 4.0.0 and [`l10n_countries`](https://pub.dev/packages/l10n_countries/changelog) 3.0.0 (their new features and fixes are listed there too).

**Migration:**

Update the package and run `dart fix --apply`, it:

- renames `child` to `flagChild`;
- replaces `FlagThemeData` with `DecoratedFlagData` and `toThemeData` with `toData`;
- replaces `StarFlag` and the other flags of a single shape with `BasicFlag`;
- replaces the painters with dividers with the ones without them;
- applies the fixes of the underlying packages.

The rest has to be migrated manually:

- Move the theme of flags from the `extensions` of your `ThemeData` to a `FlagTheme` above your app. If you had different ones in `theme` and `darkTheme`, choose the `data` of `FlagTheme` by the brightness:

```dart
// Before:
MaterialApp(
  theme: ThemeData(
    extensions: const [FlagThemeData(height: 18, child: Text("Flag"))],
  ),
  home: const Home(),
);

// After:
const FlagTheme(
  data: DecoratedFlagData(height: 18, flagChild: Text("Flag")),
  child: MaterialApp(home: Home()),
);
```

- Replace `Theme.of(context).extension<FlagThemeData>()` with `context.flagTheme`. `dart fix` only renames its type, so it compiles, but always returns `null`.
- Remove `hide FlagThemeData` from your imports of `world_flags`, if you have it.
- `MaterialApp` animated `FlagThemeData` when its theme changed, `FlagTheme` applies the new data at once. Use `DecoratedFlagData.lerp` if you need the animation.
- `dart fix` of Dart 3.14 skips a removed class or constructor right after an explicit `const` or `new`, so replace them yourself: `const StarFlag(` with `const BasicFlag(`, `const FlagThemeData(` with `const DecoratedFlagData(` and so on. Run `dart fix --apply` once more afterwards, it renames their `child`.
- `BasicFlag` chooses the painter by the `baseElementType` of its `FlagProperties`. If you have your own properties without it (or with another one), set it or pass the painter: `BasicFlag(properties, elementsBuilder: StarPainter.new)`.
- `DecoratedFlagData.aspectRatio` is `null` if it's not provided, `FlagThemeData.aspectRatio` was calculated from its `height` and `width`. Use `calculatedAspectRatio` for that.
- The painters without dividers don't paint the lines between the quarters of a shield. Paint them yourself (i.e. with a `foregroundPainter`) if you need them.
- In your own subclasses of flags replace `super.child` with `super.flagChild`, and remove the `child` getter from your own implementations of `DecoratedFlagInterface`.
- Replace `FlagTheme.fallbackResolvers` with a `FlagTheme` that gets its data from your own theme.
- Replace a subclass of a class that is now `final` with its instance, or keep it as a field of your own class if you need additional data.
- For the changes of the underlying packages, see the changelogs linked above.

NEW FEATURES

- `FlagTheme` implements `DecoratedFlagInterface`, so it can be passed everywhere a theme of flags is expected. Its `child` is still the widget subtree, the foreground of flags is `flagChild`.
- `DecoratedFlagData.small()` has the defaults of small flags with rounded corners (a height of 18 and a border radius of 4), as `FlagThemeData.small()` had.

DOCUMENTATION

- The README, the agent skill and the code samples use only `package:flutter/widgets.dart`, no design library.

CHORE

- Updated `sealed_countries` dependency to v4.0.0.
- Removed the [material_ui](https://pub.dev/packages/material_ui) dependency.

## 3.7.0

> Last non-breaking release: deprecated members will be removed in the next version (December 2026).

Requires Dart 3.14 and Flutter 3.50, respects reduced motion, and the example app no longer depends on Material.

NEW FEATURES

- Richer flags: Christmas Island (the map of the island in the golden disc and the golden bosun bird), Macau (the lotus, the bridge and the water) and Slovenia (the coat of arms) are no longer simplified, and the Cocos (Keeling) Islands have a real palm tree in the golden disc. Their artwork follows the public domain Wikimedia Commons SVGs: the emblem of Macau is built from the circles and bars of its construction sheet into one smooth path, and the stars are still painted with the star shape. These painted parts are custom elements now, so the flags of the Cocos (Keeling) Islands and of Christmas Island need their painters (`CckPainter` and `CxrPainter`, as in `smallSimplifiedFlagsMap`): a `BasicFlag` built from their properties alone shows an empty disc (and no bird).
- Egypt, Moldova and the U.S. Virgin Islands share one redrawn shield eagle, taking off (raised wings, spread legs and a fanned tail), each in the colors of its flag and with the emblem of its flag on the shield: the aurochs head of Moldova and the white pale of Egypt. The eagle of Egypt always stays inside the white stripe. `SimpleBirdPainter.vir` paints the eagle of the U.S. Virgin Islands, sized from its element.
- The seal of Guam is filled with the sky, the palm crown, the sea and the sand, so it looks closer to the original at small sizes.
- `CustomElementsPainter.proportionalBounds` takes an optional `element`, for flags that paint more than one badge.
- `FlagShaderSurface` doesn't animate its own (internal) delegate when the platform asks to reduce motion or to disable animations (`MediaQueryData.reduceMotion` of Flutter 3.50 and `MediaQueryData.disableAnimations`): the flag rests at `FlagShaderOptions.frozenPhase`. Wrap it in a `MediaQuery` to override this, a delegate provided via `shader` is used as is.

IMPROVEMENTS

- The waved flag shader is simpler and does less work per pixel: the wave and its slope share one noise pass (2 noise lookups less per pixel) and the edge masks are computed once. The output is pixel-identical.
- The waved flag shader skips the noise of the secondary ripple if `FlagShaderOptions.secondaryAmplitude` is zero.
- `FlagShaderSurface` creates and disposes its shader delegate and painter only when its dependencies or the widget change, no longer during the build. Another flag (i.e. item) no longer recreates its own delegate, unless a `delegateBuilder` gets the flag.
- The docs of `BasicFlag`, `flagPropertiesMap` and `WorldCountry.flagProperties` explain that the properties alone don't paint custom elements (i.e. a coat of arms), and the simple example uses `CountryFlag.simplified` instead.
- The palettes (`CustomElementsProperties.otherColors`) of the redrawn flags are laid out for their new artwork, see the docs of each painter: `AlmondPainter.gum` (the sky, the palm crown, the sea and the sand), `MacPainter` (the stars), `SimpleBirdPainter`, `SvnPainter` (the blue, the white and the stars) and `VirPainter` (the letters are its third other color). Flags with own palettes for these painters have to follow them.

FIX

- `ElementsPainter.paintChild` doesn't paint a child into bounds without extent (i.e. a parent with a zero `heightFactor`), which used to fail an assertion in debug mode.

CHORE

- Requires Dart 3.14 and Flutter 3.50.
- Golden tests use [gleon](https://pub.dev/packages/gleon) v0.6.2 from pub.dev instead of a git dependency.
- The waved flag shader (`shaders/waved_flag.frag`) is restructured, with named constants. Its unused animation speed uniform is removed and the wave direction is one `vec2` uniform, so the uniforms after the time moved one index down (there are 24 floats now, 0 to 23, instead of 25). `WavedFlagShaderDelegate.configureShader` is the place to customize them: an override of it always sets the uniforms of this package's shader, so it has to use the new `setFloat` indices. If you copied the shader, keep the `setFloat` indices of your copy in line with its uniforms: switch to the new indices only once your copy adopts the new uniform layout, a copy that keeps the old layout has to keep the old indices.
- The flag maps (`smallSimplifiedFlagsMap` and others) are declared in the `src` folder instead of the library file, and are exported as before.
- Uses `List.unmodifiableOf` (Dart 3.13) instead of the soon deprecated `List.unmodifiable`.
- Updated [material_ui](https://pub.dev/packages/material_ui) dependency to v1.11.0. Material is no longer a part of Flutter SDK since 3.50, and this package only needs it for the deprecated `FlagThemeData`, so the dependency will be removed together with it.
- Code samples in the docs, the README and the agent skill import `package:material_ui/material_ui.dart` instead of the deprecated `package:flutter/material.dart`.
- The example app is built with the widgets layer only (`WidgetsApp` and own list rows, slider, switch, icons and toast) and looks the same as before. On wide (landscape) screens the settings page shows the flag preview next to the settings instead of overflowing, and the Cupertino emoji shader of the example is simplified (a cosine wave, a light gradient across the width, a soft outline and a bevel on the bottom and left edges, see `shaders/cupertino_emoji_flag.frag`) and looks closer to the iOS emoji flags.

## 3.6.0

> Last big update before the year-end major release: flag semantics, working shaders and many painting fixes.

NEW FEATURES

- `semanticLabel` for `BasicFlag` and `IsoFlag` (so all ISO flags), to describe a flag to screen readers.
- `CountryFlag.copyWith` returns a `CountryFlag`.
- `BadgeArtworkPainter` mixin and the exported `BadgeArtwork` to build badge painters.
- `CustomElementsPainter.customColor` and `lastCustomColor`, falling back to the main color.
- `ElementsPainter.variant`, so named painter constructors (e.g. `UnionJackPainter.full` and `.half`) repaint.
- `textDirection` for `StripesPainter` and `ShaderStripesPainter`, plus `backgroundPainter`, `foregroundPainter` and `decoration` for `ShaderStripesPainter`.

FIX

- The `shader` parameter of ISO flags was ignored.
- Waved shader: `animationSpeed` was applied twice, translucent colors were darkened, sampling was pixelated, and the shader couldn't be loaded in tests of dependent apps.
- Waved shader was upside down on the OpenGLES backend (e.g. Android): Flutter 3.47 flips GLES coordinates itself, so the old manual flip was removed.
- Shader loading errors go to `onError` instead of being thrown, and a failed load is retried.
- `FlagShaderSurface` keeps animating with a new delegate, updates on `map` and `alternativeMap` changes, and isolates its repaints.
- `AnimatedFlagShaderDelegate` no longer skips the first frames or jumps after a pause, and pauses its ticker while `animate` is `false`.
- `StripesPainter` and `ElementsPainter` repaint for new flag properties, `ShaderStripesPainter` for a new pixel ratio.
- Painting: seams of diagonal stripes (e.g. Namibia), holes in overlapping badge layers (British Indian Ocean Territory), the off-center shield of Eswatini, `DualFlagClipper` at 0° and 180°, right-to-left border radius, zero-size flags, and custom painters with fewer `otherColors` than they use.

IMPROVEMENTS

- Cached moon paths, badge palettes and windings, and the waved shader logs each error once.

TEST

- Golden tests use [gleon](https://github.com/gleon-rs/flutter) with platform-aware goldens.

CHORE

- Updated `sealed_countries` dependency to v3.4.2.
- Updated `material_ui` dependency to v1.7.0 (fixes PANA warnings).

## 3.5.1

CHORE

- Updated [material_ui](https://pub.dev/packages/material_ui) dependency to v1.4.0 (v1.3.0 was retracted by Google).

## 3.5.0

DEPRECATIONS

- **`FlagThemeData`**: Deprecated in favor of `DecoratedFlagData` and `FlagTheme(data: ...)`. Will be removed in the next major release to eliminate `package:flutter/material.dart` dependencies (see the **Migration** section of 4.0.0).
- **`child` Property**: Deprecated across flag interfaces and constructors in favor of `flagChild` (resolves naming conflict with `InheritedTheme.child`).
- **Shield Dividers**: Deprecated `SimpleShieldPainter.outlinedWithDividers`, `SimpleShieldPainter.withDividers`, and `UnionJackPainter.halfWithDividers`. Use the corresponding `*WithoutDividers` and `*WithoutOutline` constructors instead.

TLDR: Here what the new `FlagTheme` usage looks like:

```diff
+ FlagTheme( // <-- Here:
+   data: FlagThemeData(), // <-- Ideally use `DecoratedFlagData()`, same API
    child: MaterialApp(
-     theme: ThemeData(extensions: [FlagThemeData()]), // <-- Move this.
      home: ...,
    ),
+ )
```

NEW FEATURES

- **Widgets-level `FlagTheme` & Material Decoupling**:
  - Introduced `DecoratedFlagData` as the core data contract for flags.
  - Added `FlagTheme` (`InheritedTheme`) as a standalone widgets-only theme carrier with `maybeOf`, `of`, `fallbackResolvers`, and `FlagThemeData.lerpStatic`.
  - Introduced `flagChild` across all flag interfaces, models, and constructors to replace `child`.
- **Dedicated Badge & Emblem Painters**:
  - Added 12 dedicated badge painters replacing generic shield fallbacks: Anguilla (`AIA`), Andorra (`AND`), Bermuda (`BMU`), Ecuador (`ECU`), Fiji (`FJI`), Falkland Islands (`FLK`), British Indian Ocean Territory (`IOT`), Jersey (`JEY`), Montserrat (`MSR`), Pitcairn (`PCN`), South Georgia (`SGS`), and Turks and Caicos (`TCA`).
  - Added missing emblem painters for Gibraltar (`GIB`), Dominica (`DMA`), Zimbabwe (`ZWE`), Cayman Islands (`CYM`), and Kyrgyzstan (`KGZ`), including related currency and language dual flags (`GIP`, `ZWG`, etc.).
- **Proportional Bounds**: Added `CustomElementsPainter.proportionalBounds` to preserve fixed aspect ratio artwork during flag scaling.

IMPROVEMENTS

- **Rendering Performance**:
  - Reduced draw calls across the catalogue by ~35% and clips by ~29%, removing all offscreen `saveLayer` passes.
  - Converted 24 complex hand-written emblems into cached `BadgeArtwork` polygon tables built once per size.
  - Batched same-color paths into single draw calls (e.g. US stripes and stars, Cook Islands ring, Union Jack, and Korean trigrams).
- **Flag Artwork & Accuracy**:
  - Aligned badge colors and geometry with official construction sheets (e.g. Montserrat, Pitcairn, Jersey, Bermuda, Turks & Caicos, Falkland Islands, South Georgia).
  - Moved badge positioning and scaling entirely into flag data properties.
  - Removed `isSimplified: true` from `AIA`, `FJI`, `JEY`, `MSR`, `KGZ` and `TCA`.
- **API & Painter Cleanups**: Added `RectanglePainter.rectangleBounds`, eliminated cross-platform golden test skips by replacing rasterizer-sensitive clip paths with cubic fills, and resolved painter TODOs in `DavidStarPainter`, `AlmondPainter`, and `TaegukgiPainter`.

FIX

- Fixed symmetric equality check in `FlagThemeData.operator ==` where `specifiedAspectRatio` was compared against `aspectRatio`.
- Corrected South Korea (`KOR`) taeguk hairline rendering seam caused by adjacent half-disc fills.
- Corrected Zimbabwe (`ZWE`) bird scale relative to the star.
- Fixed edge clipping on shader paths for elements overhanging the flag body (e.g. Bosnia and Herzegovina).

TEST

- Added `flag_draw_ops_test.dart` to enforce per-flag canvas command budgets recorded in `flag_draw_ops.json`.
- Added unit tests for `SimpleShieldPainter`, `ElementsPainter.calculateSize`, and `BadgeArtwork`.
- Added performance benchmarks and driver tests for scrolling flag lists and grids (`flag_list_perf_test.dart`).

CHORE

- Dart SDK bumped to v3.13.4.
- Added [material_ui](https://pub.dev/packages/material_ui) dependency.

DOCUMENTATION

- Added a bundled agent skill (`skills/world-flags-widgets`), compliant with the [Agent Skills specification](https://agentskills.io), installable via `dart run skills@ get`.
- Replaced the README's inline LLM agent instructions with a pointer to that skill.

INHERITED

Inherited from `sealed_countries` 3.4.0:

- `NRU`/`NR` is now named "Naoero" ("Republic of Naoero" officially), following the [United Nations' update of the country's name](https://www.un.org/en/about-us/member-states/naoero). This package re-exports `sealed_countries`, so any flag list, picker, or label showing `name.common` will display the new name. Flag artwork and all codes are unchanged.

IMPROVEMENTS

Inherited from `sealed_countries` 3.4.0:

- `availableLocales` is now built on first read instead of in the constructor, making a `localize()` call (mapper construction included) around 15% faster. Mappers are single-use, so every call previously paid for materializing the full locale set even when it was never read.

## 3.3.0

FIX

- Fixed an issue where the decoration (like border radius) provided to `DualFlag` was only applied to the background flag and not the foreground flag. Now both flags in `DualFlag` correctly receive the decoration.

REFACTOR

- Added `@pragma("vm:deeply-immutable")` optimization to `Capital`, `CapitalInfo`, `Gini`, `LatLng`, `Maps`, and `PostalCode` classes.
- Deprecated sub-classing `Region`, `LanguageFamily` and `WritingSystem` via `@Deprecated.subclass(...)` to prepare for making them `final` in the next major version.

CHORE

- The Dart SDK was bumped to v3.12.0.

TEST

- Integrated `dartdoc_test` validation for code samples in documentation comments.

DOCUMENTATION

- Fixed documentation code sample (code examples) issues.

## 3.2.0

NEW FEATURES

- Added new conversion methods for enum-to-object and object-to-enum mappings. New `fromEnums` and `toEnums` extension methods are added to `SealedWorldNullableIterableIsoExtension` to facilitate mapping between ISO objects and enums.

TEST

- Added new tests for the enum mapping methods, ensuring correct functionality and coverage.

## 3.1.0

NEW FEATURES

- Introduced `DualFlag` widget — displays two flags split by a configurable angle (default 45°) for a given ISO item. When both primary and secondary flags exist, renders a split view; otherwise falls back to a single flag.
- Added `CurrencyFlag` widget — renders a country flag for a given `FiatCurrency`, with built-in default mappings for all fiat currencies to their primary country flags. Also provides secondary country flag mappings for dual-flag display.
- Added `LanguageFlag` widget — renders a country flag for a given `NaturalLanguage`, with built-in default mappings for all natural languages to their primary country flags (including constructed languages). Also provides secondary country flag mappings for dual-flag display.
- Added `DualFlagClipper` — a `CustomClipper` that clips along a line through the center at any angle, supporting horizontal, vertical, and diagonal splits.
- Added `MaybeWidget` — a utility widget for conditionally wrapping or building widgets.
- Added `copyWith` extensions for `FlagProperties`, `ElementsProperties`, and `CustomElementsProperties`.
- All `copyWith` methods across the ecosystem now support resetting nullable fields to `null` via domain-invalid sentinel values (see underlying packages for details). In this package: pass a negative value for positive-only `double?`/`int?` fields (`height`, `width`, `aspectRatio`, `widthFactor`, `angle`), and an empty list for `List?` fields (`elementsProperties`).

REFACTOR

- `BasicFlag` now auto-resolves the elements painter from `FlagProperties.baseElementType` when no explicit `elementsBuilder` is provided. This means `BasicFlag(properties)` is now sufficient for all standard flag types (star, rectangle, ellipse, moon, triangle, multi-element) — the correct painter is selected automatically at build time.
- Deprecated `StarFlag`, `MoonFlag`, `EllipseFlag`, `RectangleFlag`, `TriangleFlag`, and `MultiElementFlag` — use `BasicFlag(properties)` instead. These subclasses will be removed in the next major version.
- Replaced all internal usages of the deprecated flag subclasses with `BasicFlag` in all flag maps.
- Added missing `baseElementType`s to `flagChlProperties`, `flagChnProperties`, `flagDjiProperties`, `flagEthProperties`, and `flagEurProperties`.
- Reorganized ISO flag widgets (`IsoFlag`, `CurrencyFlag`, `LanguageFlag`, `DualFlag`) into a dedicated `flags/iso/` subdirectory.
- Moved `MaybeWidget` from `world_countries` to `world_flags` package.
- Optimized Flutter imports with explicit `show` clauses.

CHORE

- Updated `sealed_countries` to v3.1.0 — added RTL support for phone code formatting (`isRtl` parameter in `phoneCode()`).

## 3.0.1

REFACTOR

- Added `item` comparison to `FlagShaderSurface` change detection logic to ensure proper updates when the item changes.
- Adjusted Nepal flag (`NplPainter`) stroke paint configuration by explicitly setting `strokeMiterLimit` to prevent miter-to-bevel fallback on acute angles. This ensures the triangle apexes render as sharp points regardless of the flag's aspect ratio.

DOCUMENTATION

- Added `platforms` section to `pubspec.yaml` to explicitly declare support for **all official Flutter platforms**.
- Added LLM agent instructions to the README.
- Added FOSSA status badge.

## 3.0.0

🎉 Third anniversary and new major release!

NEW FEATURES

- Animated shader delegate system (`AnimatedFlagShaderDelegate`, `StaticFlagShaderDelegate`).
- Pixel ratio support in flag shaders.
- New `namesCommonNative` method on ISO (`IsoTranslated`) classes, returning the native name for the given locale as a single string.
- Enhanced locale parsing to support three-letter codes.

BREAKING CHANGES

- **Moon shape API change**: The `Moon` class now uses `offsetDx` and `offsetDy` parameters instead of `Offset offset` to enable `@pragma("vm:deeply-immutable")` optimization.

**Migration Guide:**

If you're using the `Moon` shape directly in your code:

```dart
// Before
const moon = Moon(radius: 0.8, offset: Offset(0.25, 0));

// After
const moon = Moon(radius: 0.8, offsetDx: 0.25, offsetDy: 0);
```

If you're accessing the offset field:

```dart
// Before
final offsetX = moon.offset.dx;
final offsetY = moon.offset.dy;

// After
final offsetX = moon.offsetDx;
final offsetY = moon.offsetDy;
```

This change improves performance by allowing the Dart VM to optimize `Moon` instances as deeply immutable, which was previously blocked by the `Offset` type (from the `dart:ui` library).

BREAKING CHANGES (in underlying Dart packages)

- L10N values and `namesNative` are now provided in sentence case.
- `JsonObjectMap` - no longer nullable.
- `List<TranslatedName> get translations` was removed (was previously deprecated), refer to `.l10n.translatedNames({this})` instead.
- Finalized base classes (`WorldCountry`, `FiatCurrency`, `NaturalLanguage`, etc.) instances - sealed classes with private constructors, you can create your own instances via `CountryCustom` for example:

```dart
const custom = CountryCustom(code: "XTL", codeShort: "XT"); // Custom country.
```

Changes from underlying L10N packages:

Previously, localized strings were provided in mixed lowercase (e.g., "islas Malvinas", in Spanish for `FLK` code) and sentence case. They are now unified and provided in sentence case only (e.g., "Islas Malvinas", in Spanish for `FLK` code) to preserve capitalization context for proper nouns and ensure immediate compatibility with independent UI labels.

**Justification:**
Capitalization is context-sensitive and cannot be reliably reconstructed from lowercase source strings. By providing values in sentence case, we ensure high-fidelity data for headers and labels. This was also part of [discussion in the past](https://github.com/tsinis/sealed_world/discussions/325).

**Migration:**

- If you use these values as standalone labels, no action is required (you can also remove your `formatter` callback, if not needed).
- If you require mid-sentence (inline) text, use the `formatter` callback to strictly adapt the casing, rather than relying on direct string manipulation.

```dart
final localized = mapper.localize(
  isoCodes,
  mainLocale: locale,
  formatter: (_, l10n) => l10n.toLowerCase(), // <-- e.g., inline usage
);
```

CHORE

- Corrected latitude for Bouvet Island.
- Updated Indonesian country translations.
- Updated Argentine peso symbol.
- All deprecated APIs from previous versions have been removed.
- The Dart SDK was bumped to v3.10.8.

## 2.9.1

NEW FEATURES

- This version introduces named (Dart 3.10 dot-shorthand compatible) constructors for ISO classes, refactoring the ISO data files to use a factory constructor pattern with extension types. The changes transform the direct constructor calls into a more structured factory-based approach while maintaining backward compatibility. For example, instead of using `CountrySvk()`, you can now use `WorldCountry.svk()`. This change enhances code readability and aligns with modern Dart practices.

```dart
const country = CountrySvk(); // Old way (still supported).
const country = WorldCountry.svk(); // New way, or just .svk() in Dart 3.10.

print([WorldCountry.svk(), WorldCountry.cze()]); // Collections, 3.9 way.
// You can also use the new dot-shorthand syntax introduced in Dart 3.10:
print(<WorldCountry>[.svk(), .cze()]); // Collections, 3.10 way.
```

CHORE

- Bulgarian `currencies` array updated to reflect current usage of both BGN and EUR in Bulgaria.

## 2.9.0

NEW FEATURES

- Adds support for `XCG` (Caribbean Guilder) and `ZWG` (Zimbabwean Gold) currencies with translations (across 100+ locales each).
- Deprecates `ANG`, `BGN`, and `ZWL` currencies with appropriate migration paths.

FIX

- Corrected Slovak country name for `CIV` to "Pobrežie Slonoviny".
- Corrected English currency name for `KGS` to "Kyrgyzstani Som".
- Corrected English currency name for `GYD` to "Guyanese Dollar".

REFACTOR

- Marked `permissive` ISO constructors and translation-related parameters as deprecated; deprecated a translation interface and related extension methods.

CHORE

- Enable and fix 10 new Dart Code Metrics rules (from the 1.32.0: October Update).

DOCUMENTATION

- Improved documentation in README.

## 2.8.0

NEW FEATURES

- Improve Norfolk Island (NF) flag.

REFACTOR

- Updated flag properties from `isSimplified: true` to `isSimplified: null` across multiple countries.

DOCUMENTATION

- Added website with flags demo (to `pubspec.yaml` and `README.md`).
- Enhanced documentation for `isSimplified` property with detailed explanations.

## 2.7.0

NEW FEATURES

- Added Guernsey flag painter (`GgyPainter`) and export, so GGY is no longer a "simplified" flag.

REFACTOR

- Made `Shape` implementations `final`; added deprecations for legacy helpers (to be replaced with modern `switch` expressions).
- Selectively disable anti-aliasing for axis-aligned rectangles (e.g., BLR vertical line, SAU sabre) to avoid blur; keep AA for diagonals.

FIX

- Oman flag default aspect ratio corrected (from 2 to 7/4).
- Fixed white rectangle position in Belarusian flag (on smaller sizes).
- `CountryName`'s short flag (`true`) in `toString()` override returns `common` name, same way, as in parent's (`TranslatedName` class) override.

CHORE

- The Dart SDK was bumped to v3.9.2.

## 2.6.0

FIX

- Updated country [data](https://github.com/tsinis/sealed_world/pull/361/files) with recent population, Gini, and capital information.
- Fixed demonyms, borders, and native names for select countries.
- Corrected Welsh official country name for Curaçao.
- Corrected Korean localization for British Indian Ocean Territory, Dominica, Mongolia, Wallis and Futuna and South Georgia.
- Corrected `subunitToUnit` value for Hungarian Forint.

NEW FEATURES

- Flag anti-aliasing is now smarter - it's defined on element painters level, so rectangle elements are no longer anti-aliased.
- Added `copyWith` extension for `IsoFlag`, also exposed flag data maps `map` and `alternativeMap` via public getters for easier access.
- Added a new property `FlagElementsType? baseElementType` to flag data `FlagProperties` indicating the base geometric or symbolic element of each flag, enhancing metadata and classification.
- Also added an `isSimplified` property to flag definitions, allowing users to distinguish between simplified and fully detailed flags.
- Updated language metadata to better reflect writing systems and script directionality for [many](https://github.com/tsinis/sealed_world/pull/360/files) languages.

REFACTOR

- Deprecated ineffective anti-aliasing override `flagAntiAliasOverride` properties and improved anti-aliasing handling in flag rendering.
- Optimized flag painting performance for stripes and stars, reducing redundant object creation and improving rendering efficiency.
- Deprecated `fullFlags` list in favor of new `isSimplified` property.
- Marked certain currencies as [deprecated](https://github.com/tsinis/sealed_world/pull/361/files) and updated related comments.
- Corrected country and language associations in documentation for currencies and languages.
- Standardized code normalization using new ISO code extension types, replacing older string and object extension methods.
- Deprecated legacy constant lists in favor of centralized static lists for ISO classes.
- Deprecated functional-style pattern matching methods and boolean type-check getters across ISO/sealed models. Users are advised to use switch expressions or direct equality/type checks instead.
- Deprecated extensions providing `is*` getters in favor of direct type checks.
- Standardized method return types for map serialization to use stronger, standard Dart Map types.
- Simplified code by removing redundant comments and improving null-aware syntax usage.

CHORE

- The Dart SDK was bumped to v3.8.1.
- Refined static analysis and linting rules, including enabling and disabling specific Dart Code Metrics rules.

DOCUMENTATION

- Improved code and API documentation for clarity and accuracy.
- Improved formatting, fixed typos, and updated usage examples in README.

TEST

- Improved test handling for platform-specific golden image comparisons by skipping only the assertion step on unsupported platforms.
- Removed outdated test files related to deprecated APIs.
- Added or updated test cases to cover new behaviors and deprecation handling.

## 2.5.0

FIX

- Adjust height and width factors for Afghanistan flag properties and update `ShahadaPainter` translation logic.

NEW FEATURES

- Added new flag definitions for international and constructed languages (e.g., European Union, Esperanto, Ido, Interlingue, Interlingua, Volapük).
- Introduce `IsoFlag` widget and `DecoratedFlagWidget` base class.
- Unified flag widget interfaces to support foreground child widgets, explicit sizing, and improved decoration options.
- Added `height` and `width` parameters to the `BasicFlag`.
- Added new collections and extensions for mapping currencies and languages to countries (via `byCountryMap` method), including support for unofficial and constructed languages.
- Introduced methods to prioritize and customize country associations for languages and currencies.
- Improved diagnostics and theming for flag widgets, including support for custom overlay widgets.
- Added new extension methods and interfaces for easier flag and country data access.

CHORE

- The Dart SDK was bumped to v3.8.1.
- Deprecated outdated Afghanistan flag and updated references to its alternative.
- Deprecated `foregroundWidget` parameter in flag widgets, in favor of `child` one.
- Update German and English translations (for multiple countries).
- Updated official `languages` lists for Ethiopia and Iraq to reflect additional recognized languages.

## 2.4.1

CHORE

- Flag of Syria update.

## 2.4.0

NEW FEATURES

- Improve Iraq flag painter aspect ratio change handling.
- Enhance ISO standardized classes with `Comparable` interface and update bool getters.
- Add regional code alias and new ISO standardized extensions for type checking.
- Add official country translations for the [Indonesian language](https://gitlab.com/restcountries/restcountries/-/merge_requests/76).

CHORE

- The Dart SDK was bumped to v3.8.0.
- Code has been formatted with the new Dart formatter.
- Correct latitude values for several [countries](https://gitlab.com/restcountries/restcountries/-/merge_requests/78).
- Update currency for South Georgia to [GBP](https://gitlab.com/restcountries/restcountries/-/merge_requests/79).
- Update symbol for Sudanese pound to "ج.س".

REFACTOR

- Make copy-with extensions generic for ISO standardized classes.

DOCUMENTATION

- Improved documentation in README.
- Update dartdoc in ISO standardized classes instances to use backticks.

TEST

- Add tests for comparable boolean getters in ISO standardized classes.
- Add unit tests for regional code and ISO standardized extensions.

## 2.3.0

NEW FEATURES

- Added the `regionalCode` getter to the `BasicTypedLocale` to provide a convenient alias for the `countryCode` property, improving consistency when working with regional locales.

DOCUMENTATION

- Update dartdoc documentation for countries to use backticks for ISO code formatting.

REFACTOR

- Replaced text-based flag rendering with vector path drawing for Iraq, Afghanistan, Saudi Arabia and U.S. Virgin Islands flags, improving rendering consistency on all platforms.
- Deprecated `flagTextStyleOverride` getter and setter (visible for testing) as text-based painters were removed.

## 2.2.0

This is maintenance release without significant changes for the users, that aims to improve DevEx when working with flags in DevTools.

NEW FEATURES

- To enhance debugging, all widgets within this package now override `debugFillProperties`, providing detailed flag property information, including values and rationales. Crucially, this allows you to visualize emoji flags directly in dev tools, replacing generic widget names.

CHORE

- Dart SDK bumped to v3.7.0.
- Code has been formatted with the new Dart formatter.
- Example app runners update.

## 2.1.0

REFACTOR

- Nullable `maybeCommonNameFor` method now accepts nullable `mainLocale` parameter - if `null` is provided, `null` will be returned.

## 2.0.1

REFACTOR

- Improved generics handling in localization methods.
- Update and use stable L10N packages.

DOCUMENTATION

- Improved documentation and example.
- Fixed typos in the README.

## 2.0.0

🎉 Second anniversary and new major release!

NEW FEATURES

- Introduced new methods for working with common names and common name maps: `commonNamesMap` on ISO collections and `commonNameFor`/`maybeCommonNameFor` on ISO objects. These methods are significantly faster than the old `translations` - related methods because they work directly with locale-specific maps instead of iterating through all translations of each ISO object.
- The `translations` getter is now a computed field. This means it will only generate the translations when they are requested, rather than storing them all in memory. It's recommended to cache the results of the getter to avoid redundant calculations. Because of that - `translation` and `maybeTranslation` methods are no longer recommended for retrieving localization data.
- The `commonNamesCacheMap` is deprecated because it relies on the memory-intensive `translations` getter.
- New localization delegates on `IsoTranslated` objects simplify complex queries for object localizations.
- Bool getters on `IsoStandardized` objects can now be applied to null values. For example, `maybeIso.isRus` will return `false` if `maybeIso` is null, without the need for additional null-checks.

FIX

- Replaced deprecated `Color` methods `.withOpacity` with new `.withAlpha`
- Changed official name for [Portugal](https://gitlab.com/restcountries/restcountries/-/merge_requests/77): "República português" > "República Portuguesa".
- Change the capital of Indonesia for [Nusantara](https://gitlab.com/restcountries/restcountries/-/merge_requests/75): "Jakarta" > "Nusantara".

BREAKING CHANGES

- The package now requires Flutter v3.27.1 or higher.
- The `IsoTranslated<T, N, L>` class now uses three generic types instead of two. If you used this class directly in your code, simply add the additional generic `<L extends BasicLocale>` to your reference.
- The default `toString()` implementation of `BasicLocale` now uses Flutter's `Locale`-like output format. You can still access the old output by setting the `short` flag to `false`.
- The `sealed_country_translations` library is removed. Migrate to the [l10n_countries](https://pub.dev/packages/l10n_countries) package or use `l10n` getter in ISO objects that provides the same data without holding all translations in memory. This sub-library and its content (except for supported locales lists - they will be moved to the main library) will be removed in the next major package version.
- Country translation methods requires `BasicTypedLocale` instead of `BasicLocale`, if you didn't used country value - this change will not affect you, otherwise please change from:

```dart
BasicLocale(*, countryCode: "US");
```

to:

```dart
BasicTypedLocale(*, regionalCode: "US"); // or BasicTypedLocale(*, country: CountryUsa());
```

## 1.1.1

NEW FEATURES

- Updated the postal code pattern format for Paraguay.
- Updated International Olympic Committee (IOC) country code for Bahrain.
- Improvements of `toString()` method implementations in models and addressing new lints + DCM reports.
- Added "polski" to the [Polish](https://github.com/tsinis/sealed_world/issues/221) language's `namesNative` array.

## 1.1.0

NEW FEATURES

- Added `FlagExtension` on `WorldCountry` to provide flag-related properties and colors:
  - `flagStripeColors`: Retrieves the stripe colors of the flag from `FlagProperties`.
  - `flagElementsColors`: Retrieves the element colors of the flag from `FlagProperties`.
  - `flagColors`: Combines `flagStripeColors` and `flagElementsColors` into a single list of colors.
  - `flagProperties`: Retrieves the `FlagProperties` associated with country (from the default `WorldCountry.list`).

## 1.0.0

🎉 First stable release!

NEW FEATURES

- `CountryFlag` now offers `alternativeMap` parameter that you can use to provide alternative look of the country flag. By default it contains updated Afghanistan flag (with official design from year 2021) and alternative French Guiana flags.

REFACTOR

- New asserts in the constructors and optimizations in several country flag painters.

TESTS

- Added tests for new asserts and update goldens with arabic fonts.

## 0.8.0

NEW FEATURES

- `CountryFlag` now have non-required child property.

DOCUMENTATION

- Fully document all the public members of the package.

## 0.7.0

TESTS

- Added unit, widget and golden tests for the package with code coverage around 100%.
- Small refactoring related to the linter rules.

## 0.6.0

NEW FEATURES

- Two new properties in the `FlagThemeData` - width and height. Those will be also used in the `CountryFlag` and in aspect ratio calculation (if no `aspectRatio` is provided) if specified.

## 0.5.0

NEW FEATURES

- Updated README and example.
- Updated some simplified world country flags and also a `fullFlags` list.

New full flags:

- North Macedonia (MKD)
- Barbados (BRB)
- Eritrea (ERI)
- Slovakia (SVK)
- Tajikistan (TJK)

Updated simplified flags:

- Brazil (BRA)
- Malta (MLT)
- Albania (ALB)
- Belarus (BLR)
- Spain (ESP)
- Croatia (HRV)
- Iran (IRN)
- Kenya (KEN)
- Cambodia (KHM)
- Lebanon (LBN)
- Liechtenstein (LIE)
- Lesotho (LSO)
- Montenegro (MNE)
- Portugal (PRT)
- San Marino (SMR)
- Serbia (SRB)
- Slovenia (SVN)
- Turkmenistan (TKM)
- Uganda (UGA)
- Vatican City (VAT)
- Vanuatu (VUT)
- Zambia (ZMB)

## 0.1.0

NEW FEATURES

- Provided all 250 small and simplified world country flags, but at the same time 2/3 of these flags can be used as full-dimensional flags (`fullFlags` list).

## 0.0.1

NEW FEATURES

- Provided 225 out of all 250 small and simplified world country flags.

## 0.0.0

- Initial release.
