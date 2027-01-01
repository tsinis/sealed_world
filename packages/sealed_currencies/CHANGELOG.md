## 4.0.0

🎉 Fourth anniversary and new major release!

BREAKING CHANGES

- `tryFormat` of `FiatCurrency` was replaced with `maybeFormat`: its value is now required (but still nullable) and `isRtl` is a named parameter.

Inherited from `sealed_languages` 4.0.0:

- `LanguageFamily` and `WritingSystem` are now `final`, so they can no longer be extended or implemented (sub-classing was deprecated in 3.3.0).
- `SealedWorldIterableExtension` (`fromIsoList`, `toInstancesString`, `toUniqueInstancesString` and `assertNotEmpty` on every `Iterable`) is no longer a part of the public API.

Inherited from `l10n_currencies` 3.0.0 (only relevant if you use its mappers directly, or in a custom `mapper`):

- `IsoLocaleMapper.map` was renamed to `translations` and is now an unmodifiable view, so changing it throws an `UnsupportedError`.
- `IsoLocaleMapper.extract()` was removed.
- `localize()` asserts (in debug builds only) that `mainLocale` and `fallbackLocale` are locale identifiers or keys of `other`.

**Migration:**

Update the package and run `dart fix --apply`, it replaces `tryFormat` with `maybeFormat` (and `map` of the mappers with `translations`):

```dart
// Before: currency.tryFormat(amount, true);
currency.maybeFormat(amount, isRtl: true);

// Before: currency.tryFormat();
currency.maybeFormat(null);
```

The rest has to be migrated manually:

- `dart fix` does not replace `tryFormat` called on the extension itself (`FiatCurrencyFormat(currency).tryFormat(amount)`).
- `dart fix` renames a stored tear-off (`final format = currency.tryFormat;`), but not its calls, so change them from `format(amount, true)` to `format(amount, isRtl: true)` and from `format()` to `format(null)`.
- For the changes inherited from the other packages, see the migration guides of [`sealed_languages`](https://pub.dev/packages/sealed_languages/changelog) and [`l10n_currencies`](https://pub.dev/packages/l10n_currencies/changelog).

FIX

- Fix the decimal mark and the thousands separator of [PYG](https://github.com/RubyMoney/money/pull/1263): `const FiatPyg().format(1500000)` returns `₲ 1.500.000` instead of `₲ 1,500,000`.
- Fix the decimal mark and the thousands separator of PEN: `const FiatPen().format(1234.5)` returns `S/ 1,234.5` instead of `S/ 1.234,5`.
- Fix the decimal mark, the thousands separator and the symbol position of [RSD](https://github.com/RubyMoney/money/pull/1124): `const FiatRsd().format(1234.5)` returns `1.234,5 РСД` instead of `РСД 1,234.5`. It also has more `alternateSymbols`.

NEW FEATURES

- `maybeFormat` of `FiatCurrency` takes an optional `fractionDigits`, as `format` does. It was not possible in `tryFormat`, since Dart does not allow optional positional and named parameters together.

Inherited from `l10n_currencies` 3.0.0:

- Mapper instances can be reused, so a custom `mapper` callback may return the `localize` method of the same instance every time.
- `IsoLocaleMapper` has an `[]` operator that returns the value of a key.

REFACTOR

Inherited from `sealed_languages` 4.0.0:

- Added `@pragma("vm:deeply-immutable")` optimization to `LanguageFamily`, `WritingSystem` and all their subclasses (e.g. `Script`), so the VM sends their instances between isolates without copying.

CHORE

- Updated `sealed_languages` dependency to v4.0.0 and `l10n_currencies` dependency to v3.0.0.
- The Dart SDK was bumped to v3.14.0, as required by `l10n_currencies` 3.0.0.

## 3.5.0

> Last non-breaking release: deprecated members will be removed in the next version (December 2026).

FIX

- Includes the fixes of `sealed_languages` 3.4.2.

Inherited from `l10n_currencies` 2.3.0:

- Regional and script locales now fall back to their parent locales instead of straight to the language: `zh_Hant_TW` → `zh_Hant` → `zh`, `zh_TW` and `zh_HK` → `zh_Hant`, `pt_MO`, `pt_MZ` (and other CLDR children) → `pt_PT` → `pt`, `nb` and `nn` → `no`. Previously, for example, `bs_Cyrl_BA` returned the Latin script names of `bs`.
- Locales are normalized before the lookup (`zh-Hant-TW`, `pt-pt`, `en_US` and `en_US.UTF-8` become `zh_Hant_TW`, `pt_PT` and `en_US`), also with `useLanguageFallback: false`. The locale as given is still tried first, so custom locale keys keep working.
- Translations injected via `other` are no longer cleared by `localize()`: a `const` map no longer throws an `UnsupportedError`, and an `IsoLocaleMapper` shared between mappers no longer returns an empty map on its second use.
- `l10n-<locale>=false` now drops only that locale, previously it dropped all of them.
- `formatter` receives the ISO code of an alternative name with its symbol (`USD+`) also when several locales match, previously only when a single one did. A formatter that compares `isoLocale.isoCode` with an ISO code has to drop the symbol first to treat both names alike.
- The `sd` (Sindhi, Arabic script) name of `RUB` was in Devanagari, the script of `sd_Deva`.

NEW FEATURES

- `format` of `FiatCurrency` takes an optional `fractionDigits` that rounds the value half away from zero and pads it with zeros (with `2`, `1.5` is `€ 1,50`, `0.1 + 0.2` is `€ 0,30` and `1.005` is `€ 1,01`, while `1.005.toStringAsFixed(2)` is `1.00`). A value that rounds to zero has no minus sign (`-0.001` is `€ 0,00`). Without `fractionDigits` the value is still printed as is.
- `FiatCurrency.decimalDigits` is the number of decimal digits (the ISO 4217 minor unit) of a currency, to pass as `fractionDigits`: `0` for `JPY`, `2` for `EUR` and `3` for `KWD`. It's derived from `subunitToUnit` unless set by the new `decimalDigits` parameter of the constructors and `copyWith` (from `0` to `FiatCurrency.maxDecimalDigits`), as `MGA` and `MRU` do (`2`, while their `subunitToUnit` is `5`). It's also part of `toMap` and `fromMap`.

Inherited from `l10n_currencies` 2.3.0:

- Added the missing names of `XCG`, `ZWG`, `TWD` and `KRW` (also to regional and script locales such as `zh_Hant`, `sr_Latn` and `pt_PT`), and of the ISO 4217 codes `XAU`, `XAG`, `XPT`, `XPD`, `XDR`, `XTS`, `XBA`, `XBB`, `XBC` and `XBD`: 642 names across 87 locales, from CLDR 48 (ICU 78). The `XDR` names of `bs`, `bs_Cyrl`, `hr`, `id`, `sr` and `sr_Latn` and the `XBD` name of `sk` were corrected, CLDR has them wrong.

IMPROVEMENTS

Inherited from `l10n_currencies` 2.3.0:

- `localize()` returns an unmodifiable view instead of copying its result, and no longer copies the set of ISO codes.
- Bundled locales, which ship no alternative names, are looked up without the alternative name symbol.
- `localize()` reads the names straight from each matched locale in a single pass: localizing all 171 ISO codes with `de_CH` as the main locale and `en` as the fallback takes 36 µs instead of 135 µs in 2.2.0 (AOT, default `altSymbol`).

DOCUMENTATION

- Documented that `FiatCurrency.maybeFromValue` compares the `code` of a currency when `where` returns `null` for it.
- Fixed the docs of `FiatCurrency` (`code`, `codeNumeric` and `map`) and the currency count in the example.
- Reworded the "Sealed classes" FAQ entry of the README.
- Documented on the `FiatCurrency` numeric and any-code lookups that an `int` has no leading zeros (`8` is `"8"`, not `"008"`), so codes below 100 have to be passed as strings.

CHORE

- Updated `sealed_languages` dependency to v3.4.2 and `l10n_currencies` dependency to v2.3.0.
- The Dart SDK was bumped to v3.13.0, as required by `l10n_currencies` 2.3.0. Constructors are declared with its `new` and `factory` syntax (without the class name) and `FiatCurrency` ones use its private named parameters, the API is the same.

## 3.4.1

FIX

- Fixed reversed letters in the IQD and LYD symbols.
- `FiatCurrency.copyWith` resets `symbol` to `null` for an empty string, as `CryptoCurrency.copyWith` does.
- Includes the fixes of `sealed_languages` 3.4.1.

DOCUMENTATION

- Fixed the `addUnit` and `FiatCurrency.copyWith` docs.

CHORE

- Updated `sealed_languages` dependency to v3.4.1.

## 3.4.0

IMPROVEMENTS

Inherited from `l10n_currencies` 2.1.0:

- `availableLocales` is now built on first read instead of in the constructor, making a `localize()` call (mapper construction included) around 25% faster. Mappers are single-use, so every call previously paid for materializing the full locale set even when it was never read.

DOCUMENTATION

- Added a bundled agent skill (`skills/sealed-currencies-core`), compliant with the [Agent Skills specification](https://agentskills.io), installable via `dart run skills@ get`.
- Replaced the README's inline LLM agent instructions with a pointer to that skill.
- Documented that bundled translations ship no alternative names, so passing `altSymbol: ""` skips a redundant lookup per ISO code.

## 3.3.0

REFACTOR

- Deprecated sub-classing `LanguageFamily` and `WritingSystem` via `@Deprecated.subclass(...)` to prepare for making them `final` in the next major version to support deep immutability.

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

- Added `isRtl` parameter to `FiatCurrencyFormat.addUnit()`, `format()`, and `tryFormat()` methods. When `true`, the currency unit position is flipped for correct display in right-to-left locales.
- `copyWith` methods now support resetting nullable fields to `null` via domain-invalid sentinel values:
  - `String?` fields: pass an empty string to reset (e.g. `htmlEntity: ""`, `subunit: ""`, `disambiguateSymbol: ""`, `proofType: ""`).
  - `List?` fields: pass an empty list to reset (e.g. `alternateSymbols: []`).
- Added `CryptoCurrencyCopyWith` extension providing a `copyWith` method for `CryptoCurrency`.

## 3.0.1

DOCUMENTATION

- Improved CHANGELOG for clarity.
- Added LLM agent instructions to the README.
- Added FOSSA status badge.

## 3.0.0

🎉 Third anniversary and new major release!

NEW FEATURES

- New `namesCommonNative` method on ISO (`IsoTranslated`) classes, returning the native name for the given locale as a single string.
- Enhanced locale parsing to support three-letter codes.

BREAKING CHANGES

- L10N values and `namesNative` are now provided in sentence case.
- `JsonObjectMap` - no longer nullable.
- `List<TranslatedName> get translations` was removed (was previously deprecated), refer to `.l10n.translatedNames({this})` instead.
- Finalized base classes (`FiatCurrency`, `NaturalLanguage`, etc.) instances - sealed classes with private constructors, you can create your own instances via `FiatCustom` for example:

```dart
const custom = FiatCustom(code: "XTL", codeShort: "XT"); // Custom currency.
```

Changes from underlying L10N package:

Previously, localized strings were provided in mixed lowercase (e.g., "japán jen", in Hungarian for `JPY` code) and sentence case. They are now unified and provided in sentence case only (e.g., "Japán jen", in Hungarian for `JPY` code) to preserve capitalization context for proper nouns and ensure immediate compatibility with independent UI labels.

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

- Updated Argentine peso symbol.
- All deprecated APIs from previous versions have been removed.
- The Dart SDK was bumped to v3.10.4.

## 2.5.0

NEW FEATURES

- This version introduces named (Dart 3.10 dot-shorthand compatible) constructors for ISO classes, refactoring the ISO data files to use a factory constructor pattern with extension types. The changes transform the direct constructor calls into a more structured factory-based approach while maintaining backward compatibility. For example, instead of using `FiatEur()`, you can now use `FiatCurrency.eur()`. This change enhances code readability and aligns with modern Dart practices.

```dart
const currency = FiatEur(); // Old way (still supported).
const currency = FiatCurrency.eur(); // New way, or just .eur() in Dart 3.10.

print([FiatCurrency.eur(), FiatCurrency.usd()]); // Collections, 3.9 way.
// You can also use the new dot-shorthand syntax introduced in Dart 3.10:
print(<FiatCurrency>[.eur(), .usd()]); // Collections, 3.10 way.
```

## 2.4.1

REFACTOR

- Marked `permissive` constructors and translation-related parameters as deprecated; deprecated a translation interface and related extension methods.

CHORE

- Enable and fix 10 new Dart Code Metrics rules (from the 1.32.0: October Update).

## 2.4.0

NEW FEATURES

- Adds support for `XCG` (Caribbean Guilder) and `ZWG` (Zimbabwean Gold) currencies with translations (across 100+ locales each).
- Deprecates `ANG`, `BGN`, and `ZWL` currencies with appropriate migration paths.

FIX

- Corrected English currency name for `KGS` to "Kyrgyzstani Som".
- Corrected English currency name for `GYD` to "Guyanese Dollar".

DOCUMENTATION

- Improved documentation in README.

CHORE

- The Dart SDK was bumped to v3.9.2.

## 2.3.0

FIX

- Corrected `subunitToUnit` value for Hungarian Forint.

NEW FEATURES

- Updated language metadata to better reflect writing systems and script directionality for [many](https://github.com/tsinis/sealed_world/pull/360/files) languages.

REFACTOR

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

- Improved formatting, fixed typos, and updated usage examples in README.

TEST

- Removed outdated test files related to deprecated APIs.
- Added or updated test cases to cover new behaviors and deprecation handling.

## 2.2.0

NEW FEATURES

- Enhance ISO standardized classes with `Comparable` interface and update bool getters.
- Add regional code alias and new ISO standardized extensions for type checking.
- Update symbol for Sudanese pound to "ج.س".

CHORE

- The Dart SDK was bumped to v3.8.0.
- Code has been formatted with the new Dart formatter.

REFACTOR

- Make copy-with extensions generic for ISO standardized classes.

DOCUMENTATION

- Improved documentation in README.
- Update dartdoc in ISO standardized classes instances to use backticks.

TEST

- Add tests for comparable boolean getters in ISO standardized classes.
- Add unit tests for regional code and ISO standardized extensions.

## 2.1.0

REFACTOR

- Nullable `maybeCommonNameFor` method now accepts nullable `mainLocale` parameter - if `null` is provided, `null` will be returned.

## 2.0.1

REFACTOR

- Improved generics handling in localization methods.
- Update and use stable L10N package.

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
- Bool getters on `IsoStandardized` objects can now be applied to null values. For example, `maybeIso.isRub` will return `false` if `maybeIso` is null, without the need for additional null-checks.

BREAKING CHANGES

- The package now requires Dart v3.6.0 or higher.
- The `IsoTranslated<T, N, L>` class now uses three generic types instead of two. If you used this class directly in your code, simply add the additional generic `<L extends BasicLocale>` to your reference.
- The default `toString()` implementation of `BasicLocale` now uses Flutter's `Locale`-like output format. You can still access the old output by setting the `short` flag to `false`.
- The `sealed_currency_translations` library is deprecated. Migrate to the [l10n_currencies](https://pub.dev/packages/l10n_currencies) package or use `l10n` getter in ISO objects that provides the same data without holding all translations in memory. This sub-library and its content (except for supported locales lists - they will be moved to the main library) will be removed in the next major package version.

## 1.5.1

NEW FEATURES

- Improvements of `toString()` method implementations in models and addressing new lints + DCM reports.
- Added "polski" to the [Polish](https://github.com/tsinis/sealed_world/issues/221) language's `namesNative` array.

## 1.5.0

> This is the last minor version update with significant changes for some time. The next steps will be patches at most. Currently working on `sealed_countries` (and `world_countries`) v2.0.0 which will bring new data and a big feature there, very likely without breaking the existing API.

NEW FEATURES

- 🎉 All translations in the eco-system packages now support all [GlobalMaterialLocalizations](https://api.flutter.dev/flutter/flutter_localizations/GlobalMaterialLocalizations-class.html) and [GlobalCupertinoLocalizations](https://api.flutter.dev/flutter/flutter_localizations/GlobalCupertinoLocalizations-class.html) locales.
- The `locale` parameter in the `maybeTranslation` method is now nullable.
- The `permissive` constructors are now even more permissive, only `name` and `code` parameters remain required.

## 1.4.0

NEW FEATURES

- 🦾 Language translations now also support all `GlobalMaterialLocalization` + `GlobalCupertinoLocalizations` locales.
- Added new `internationalName` getter in `IsoStandardized` interface, representing the international name of the ISO object.
- Added new `UpperCaseMap` class, that `UpperCaseIsoMap` extends, a simple version of `UpperCaseIsoMap` without key length checks and `IsoStandardized` values requirement.
- Added new `BasicLocale` class, that `TranslatedName` extends. Representing a type-safe world locale (language, country/region code and script).
- Added new `commonNamesCacheMap` method for all ISO based sealed classes collections, which allows to create a cache map of common names translations for the given `BasicLocale`.

BREAKING CHANGES

Because of the `BasicLocale` changes (described above), `translation()` and `maybeTranslation()` methods on the `Translated` classes now require `BasicLocale` input. If you are not using those methods directly, then you don't need to change anything, otherwise you will need to do small adjustment - wrap the content of those methods with a `BasicLocale`.

Before:

```dart
print(iso?.maybeTranslation(LangPor()));
```

After:

```dart
print(iso?.maybeTranslation(BasicLocale(LangPor())));
```

Or just:

1. Enable **Regular Expressions** in your IDE's **Find and Replace** panel.
2. In the **Find** field, enter the regex: `(translation\()(.*)(\))`
3. In the **Replace** field, enter: `$1BasicLocale($2)$3`
4. Execute the replace operation.

## 1.3.1

NEW FEATURES

- Fix thousands separator for [CHF](https://github.com/RubyMoney/money/pull/1072).
- `codeOther` is no longer nullable (in all `IsoStandardized` classes).
- Added new compile-time constant and case-insensitive code maps (`UpperCaseIsoMap`s) in every ISO class (accessible as static constants via `.map`, `.codeMap`, `.codeNumericMap` etc.).
- Factory constructors and methods now using those maps if no (optional) array is provided there.
- Factory constructors and methods in `IsoStandardized` classes now allow non-String inputs - any `Object`, for example you can now use `StringBuffer` or `Enum` instances directly:

```dart
 enum IsoEnum {de, fr, ar} // On .fromCode(IsoEnum.de) call it will use "DE" input.
```

or you can basically use any custom class with `toString()` override:

```dart
class CustomIsoCodeClass {
 const CustomIsoCodeClass({String code = '123', this.foo}) : _code = code;
 final String _code;
 final Foo? foo;

 @override
 String toString() => _code; // Has to override toString() with ISO value.
}

// On .fromAnyCode(CustomIsoCodeClass(code: ' 321 ')) call it will use "321" input.
```

REFACTOR

- Refactored asserts in `maybeMapIsoCode` method.
- Fixed typos in CHANGELOG and README.

## 1.2.0

NEW FEATURES

- Added new static `maybeFrom*` methods and refactored old ones. They are also now accept any `Object?` input instead of just `String?`.
- Added new and refactored old tests with a performance in mind.
- Added new `firstIsoWhere*` extensions on ISO iterables.
- Added `is*` boolean getters for example:

```dart
if (isoObject.isUsd) return _onUsDollar();
```

is more readable and shorter equivalent of this check:

```dart
if (isoObject == const FiatUsd()) return _onUsDollar();
```

## 1.1.0

NEW FEATURES

- Added new constructor called `permissive` - which allow the creation of custom class instances that are not fully compatible with the ISO standard.
- `Translated` class is now sealed - which means you can now directly compare instances of different ISO classes directly (for example in switch statements).

## 1.0.0

🎉 First anniversary and first stable release!

NEW FEATURES

- Added new getter for `TranslatedName` name called `common`, which might be useful in some cases when `name` is being used by a parent class.
- Added a lot of translations from the Symfony.
- 🦾 Currencies translations now support all `GlobalMaterialLocalizations` + `GlobalCupertinoLocalizations` locales.
- Updated LICENSE.

BREAKING CHANGES

- Removed code marked as `Deprecated` in previous releases.
- Replaced old `FiatCurrency.list` with a new `FiatCurrency.listExtended`.
- Removed `FiatCurrency.regularList` (please use `FiatCurrency.list` instead).
- Marked Croatian Kuna as `Deprecated`.

## 0.9.0

NEW FEATURES

- Added new interface `IsoTranslated` which combines `Translated` and `IsoStandardized` interfaces.
- Added `standard*` static constants in the `FiatCurrency` class referencing different names of the ISO 4217 standard.
- Improved documentation in README, added FAQ.
- Updated example with translations.

## 0.8.0

NEW FEATURES

- Added new factory to `FiatCurrency` - `fromAnyCode`, which do the length and type checks and redirects to other `fromCode\*` constructors
- Added new static method to `FiatCurrency` - `maybeFromAnyCode`, which works same way as `fromAnyCode`, but doesn't throws `StateError`s if no currency object is found.
- Added `maybeMapIsoCode` method to `String` extensions, which is used under the hood of `(maybe)fromAnyCode`.

REFACTOR

- Named classes now has boolean flag (`short`, defaults to `true`).
- `TranslatedName` class by default returns `.name` value on `toString()`.
- Refactored dollar symbols in `toString()` methods.

## 0.7.0

NEW FEATURES

- Added `regularList` getter for the list of regular currencies (excludes 10 currencies from the `specialPurposeList`).
- `FiatCurrency` class now contains translations of language name to other languages (79 translations for each language minimum).
- Those translations are also accessible from the `translation` and `maybeTranslation` methods.
- Refactored factory constructors - there is an optional parameter to provide custom list.
- Added `TranslatedName` class for the `translations`.
- Implement new abstract interfaces for currencies: `Named` and `Translated`.

FIX

- Fixed several English currency names.

## 0.6.0

NEW FEATURES

- Added `copyWith`, `toJson` etc. to the `FiatCurrency`, `NaturalLanguage` classes.
- Added new interfaces (`IsoStandardized`, `JsonEncodable`) and typedef (`JsonMap`) to the model.

FIX

- Fixed the alternate symbols list for the Scandinavian countries.
- Fixed the names native list for Sindhi in the data.

## 0.5.0

REFACTOR

- Factory constructors and static methods for data classes creation now implicitly trimming and comparing uppercase string inputs.
- Fixing old ignores and new linter rules.
- Updates in `dev_dependencies`.

FIX

- Zimbabwean Dollar (ZWL) is now properly placed as last item in currencies list.

## 0.2.2

REFACTOR

- Updates in `dev_dependencies`.

## 0.2.1

DOCUMENTATION

- Provided structure screenshot.

## 0.2.0

TEST

- Increase code coverage to 100%.

## 0.1.0

DOCUMENTATION

- Provided code coverage links and badge.

## 0.0.1

- Initial release.
