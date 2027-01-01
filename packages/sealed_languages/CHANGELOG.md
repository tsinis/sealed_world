## 4.0.0

🎉 Fourth anniversary and new major release!

BREAKING CHANGES

- `LanguageFamily` and `WritingSystem` are now `final`, so they can no longer be extended or implemented (sub-classing was deprecated in 3.3.0).
- `SealedWorldIterableExtension` is no longer a part of the public API: its `fromIsoList`, `toInstancesString`, `toUniqueInstancesString` and `assertNotEmpty` methods were added to every `Iterable` in your code. The extensions on ISO collections (`toIsoList`, `firstIsoWhere*`, `fromEnums`, `toEnums`) are still public.

**Migration:**

`dart fix` cannot express these changes, so they have to be migrated manually:

- Replace a subclass of `WritingSystem` with `ScriptCustom`, or with an instance (`const WritingSystem(name: "Name")`). Replace a subclass of `LanguageFamily` with an instance (`const LanguageFamily(name: "Name")`), or keep it as a field of your own class if you need additional data.
- Replace the methods of `SealedWorldIterableExtension` with plain Dart code:

```dart
// Before: codes.fromIsoList(NaturalLanguage.fromCode);
List<NaturalLanguage>.unmodifiable(
  codes.map((code) => NaturalLanguage.fromCode("$code")),
);

// Before: items.toInstancesString();
items.nonNulls.map((item) => "${item.runtimeType}()").toList().toString();

// Before: items.toUniqueInstancesString();
items.nonNulls.map((item) => "${item.runtimeType}()").toSet().toString();

// Before: items.assertNotEmpty();
assert(items.isNotEmpty, "`items` should not be empty!");
```

- The `src/model/language_family/language_family.dart` and `src/model/script/writing_system.dart` files are no longer libraries. Import `package:sealed_languages/sealed_languages.dart` instead, if you imported them directly.

Inherited from `l10n_languages` 3.0.0 (only relevant if you use its mappers directly, or in a custom `mapper`):

- `IsoLocaleMapper.map` was renamed to `translations` (covered by `dart fix`) and is now an unmodifiable view, so changing it throws an `UnsupportedError`.
- `IsoLocaleMapper.extract()` was removed.
- `localize()` asserts (in debug builds only) that `mainLocale` and `fallbackLocale` are locale identifiers or keys of `other`.

See the [migration guide of `l10n_languages`](https://pub.dev/packages/l10n_languages/changelog) for more details.

NEW FEATURES

Inherited from `l10n_languages` 3.0.0:

- Mapper instances can be reused, so a custom `mapper` callback may return the `localize` method of the same instance every time.
- `IsoLocaleMapper` has an `[]` operator that returns the value of a key.

REFACTOR

- Added `@pragma("vm:deeply-immutable")` optimization to `LanguageFamily`, `WritingSystem` and all their subclasses (e.g. `Script`), so the VM sends their instances between isolates without copying.

CHORE

- Updated `l10n_languages` dependency to v3.0.0.
- The Dart SDK was bumped to v3.14.0, as required by `l10n_languages` 3.0.0.

## 3.4.2

> Last non-breaking release: deprecated members will be removed in the next version (December 2026).

FIX

- `commonNamesMap` and `translatedNames` pass the `formatter` of `LocaleMappingOptions` to the mapper, it was silently ignored.
- `translatedNames` passes a custom `LocaleMappingOptions.altSymbol` to the mapper, so alternative names marked with a symbol other than `"+"` are found.
- `translatedNames` with an empty `LocaleMappingOptions.altSymbol` returns the common names instead of an empty list.
- `LocaleMappingOptions.toString()` separates `fallbackLocale` and `mainLocale` with commas, it printed `"+", , fallbackLocale: "en"localizeFullNames`.
- `parseLocale` accepts three-digit UN M49 regions (`es_419`) and ignores a non-empty POSIX encoding, modifier or both (`de_DE.UTF-8`, `ca_ES@valencia`, `ca_ES.UTF-8@valencia`), it returned `null` for the whole locale. So `translatedNames` no longer drops the translations of such locales either.
- `parseLocale` only accepts ASCII letters in the language, script and region subtags: `en_日本` is no longer parsed as a locale.
- `isConstructed` checks whether the `family` is `Constructed`, so it is also `true` for copies (`copyWith`) and custom constructed languages, not only for the five bundled instances.

Inherited from `l10n_languages` 2.3.0:

- Regional and script locales now fall back to their parent locales instead of straight to the language: `zh_Hant_TW` → `zh_Hant` → `zh`, `zh_TW` and `zh_HK` → `zh_Hant`, `pt_MO`, `pt_MZ` (and other CLDR children) → `pt_PT` → `pt`, `nb` and `nn` → `no`. Previously, for example, `bs_Cyrl_BA` returned the Latin script names of `bs`.
- Locales are normalized before the lookup (`zh-Hant-TW`, `pt-pt`, `en_US` and `en_US.UTF-8` become `zh_Hant_TW`, `pt_PT` and `en_US`), also with `useLanguageFallback: false`. The locale as given is still tried first, so custom locale keys keep working.
- Translations injected via `other` are no longer cleared by `localize()`: a `const` map no longer throws an `UnsupportedError`, and an `IsoLocaleMapper` shared between mappers no longer returns an empty map on its second use.
- `l10n-<locale>=false` now drops only that locale, previously it dropped all of them.
- `formatter` receives the ISO code of an alternative name with its symbol (`ENG+`) also when several locales match, previously only when a single one did. A formatter that compares `isoLocale.isoCode` with an ISO code has to drop the symbol first to treat both names alike.

IMPROVEMENTS

Inherited from `l10n_languages` 2.3.0:

- `localize()` returns an unmodifiable view instead of copying its result, and no longer copies the set of ISO codes.
- Bundled locales, which ship no alternative names, are looked up without the alternative name symbol, so the default `altSymbol` no longer costs an extra lookup per ISO code.
- `localize()` reads the names straight from each matched locale in a single pass: bundled locales are no longer stored in the mapper's `map`, and no intermediate map is built per locale.

DOCUMENTATION

- Documented that `LocaleMappingOptions.formatter` receives the key of the entry it formats: the ISO code of a full name ends with `altSymbol` (`USA+`).
- Documented on the `Script` numeric and any-code lookups that an `int` has no leading zeros (`50` is `"50"`, not `"050"`), so codes below 100 have to be passed as strings.
- Documented that `maybeFromValue` compares the `code` (or `name`) of an item when `where` returns `null` for it.
- Documented that the `commonNamesMap` of an `Iterable` uses the mapper of its first item for all items.
- Documented that `translatedNames` returns only the injected translations when neither a `mainLocale` nor a `fallbackLocale` is set.
- Documented that `TranslatedName` equality ignores `countryCode` and `script` on purpose.
- Documented that the keys of the map passed to `UpperCaseMap` and `UpperCaseIsoMap` have to be UPPERCASE already.
- Documented the locale formats `parseLocale` accepts.
- Fixed the docs of `NaturalLanguage.maybeFromCodeShort`, which described the three-letter code.
- Fixed the code samples of `UpperCaseIsoMap` and of the `any_code_object` doc template (shared by the `fromCode`-like methods), their asserts failed when run.
- Reworded the "Sealed classes" FAQ entry of the README.

CHORE

- Updated `l10n_languages` dependency to v2.3.0.
- The Dart SDK was bumped to v3.13.0, as required by `l10n_languages` 2.3.0. Constructors are declared with its `new` and `factory` syntax (without the class name) and `NaturalLanguage` ones use its private named parameters, the API is the same.

## 3.4.1

FIX

- `UpperCaseIsoMapExtension.copyWith` no longer throws a `StateError` when both maps are empty.
- `namesCommonNative` returns `orElse` (with `skipFirst`) for empty or `null` `namesNative`, as documented.

IMPROVEMENTS

- ISO code lookups (`UpperCaseIsoMap`, `maybeFromAnyCode`) reuse cached `RegExp` instances.
- `fromEnums` and `toEnums` remove duplicates in linear time.

DOCUMENTATION

- Fixed the docs and code samples of `findByCodeOrThrow`, `UpperCaseIsoMapExtension.copyWith`, `firstIsoWhereOrNull`, `NaturalLanguageJson` and `LocaleMappingOptionsExtension.copyWith`.

## 3.4.0

IMPROVEMENTS

Inherited from `l10n_languages` 2.1.0:

- `availableLocales` is now built on first read instead of in the constructor, making a `localize()` call (mapper construction included) around 25% faster. Mappers are single-use, so every call previously paid for materializing the full 157-locale set even when it was never read.

DOCUMENTATION

- Added a bundled agent skill (`skills/sealed-languages-core`), compliant with the [Agent Skills specification](https://agentskills.io), installable via `dart run skills@ get`.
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

- `copyWith` methods now support resetting nullable fields to `null` via domain-invalid sentinel values:
  - `String?` fields: pass an empty string to reset (e.g. `pva: ""`, `bibliographicCode: ""`, `fullName: ""`, `countryCode: ""`).
  - `List?`/`Set?` fields: pass an empty collection to reset.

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
- Finalized base classes (`NaturalLanguage`, `Script`, etc.) instances - sealed classes with private constructors, you can create your own instances via `LangCustom` and `ScriptCustom`, for example:

```dart
const custom = LangCustom(code: "XTL", codeShort: "XT"); // Custom language.
```

Changes from underlying L10N package:

Previously, localized strings were provided in mixed lowercase (e.g., "inglés", in Spanish for `ENG` code) and sentence case. They are now unified and provided in sentence case only (e.g., "Inglés", in Spanish for `ENG` code) to preserve capitalization context for proper nouns and ensure immediate compatibility with independent UI labels.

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

- All deprecated APIs from previous versions have been removed.
- The Dart SDK was bumped to v3.10.4.

## 2.5.0

NEW FEATURES

- This version introduces named (Dart 3.10 dot-shorthand compatible) constructors for ISO classes, refactoring the ISO data files to use a factory constructor pattern with extension types. The changes transform the direct constructor calls into a more structured factory-based approach while maintaining backward compatibility. For example, instead of using `LangEng()`, you can now use `NaturalLanguage.eng()`. This change enhances code readability and aligns with modern Dart practices.

```dart
const language = LangEng(); // Old way (still supported).
const language = NaturalLanguage.eng(); // New way, or just .eng() in Dart 3.10.

print([NaturalLanguage.eng(), NaturalLanguage.fra()]); // Collections, 3.9 way.
// You can also use the new dot-shorthand syntax introduced in Dart 3.10:
print(<NaturalLanguage>[.eng(), .fra()]); // Collections, 3.10 way.
```

## 2.4.1

REFACTOR

- Marked `permissive` constructors and translation-related parameters as deprecated; deprecated a translation interface and related extension methods.

CHORE

- Enable and fix 10 new Dart Code Metrics rules (from the 1.32.0: October Update)

## 2.4.0

DOCUMENTATION

- Improved documentation in README.

CHORE

- The Dart SDK was bumped to v3.9.2.

## 2.3.0

NEW FEATURES

- Updated language metadata to better reflect writing systems and script directionality for [many](https://github.com/tsinis/sealed_world/pull/360/files) languages.

REFACTOR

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
- The `translations` getter is now a real computed field. This means it will only generate the translations when they are requested, rather than storing them all in memory. It's recommended to cache the results of the getter to avoid redundant calculations. Because of that - `translation` and `maybeTranslation` methods are no longer recommended for retrieving localization data.
- The `commonNamesCacheMap` is deprecated because it relies on the memory-intensive `translations` getter.
- New localization delegates on `IsoTranslated` objects simplify complex queries for object localizations.
- Bool getters on `IsoStandardized` objects can now be applied to null values. For example, `maybeIso.isRus` will return `false` if `maybeIso` is null, without the need for additional null-checks.

BREAKING CHANGES

- The package now requires Dart v3.6.0 or higher.
- The `IsoTranslated<T, N, L>` class now uses three generic types instead of two. If you used this class directly in your code, simply add the additional generic `<L extends BasicLocale>` to your reference.
- The default `toString()` implementation of `BasicLocale` now uses Flutter's `Locale`-like output format. You can still access the old output by setting the `short` flag to `false`.
- The `sealed_language_translations` library is deprecated. Migrate to the [l10n_languages](https://pub.dev/packages/l10n_languages) package or use `l10n` getter in ISO objects that provides the same data without holding all translations in memory. This sub-library and its content (except for supported languages lists - they will be moved to the main library) will be removed in the next major package version.

## 1.5.1

NEW FEATURES

- Added "polski" to the [Polish](https://github.com/tsinis/sealed_world/issues/221) language's `namesNative` array.
- Improvements of `toString()` method implementations in models and addressing new lints + DCM reports.

## 1.5.0

> This is the last minor version update with significant changes for some time. The next steps will be patches at most. Currently working on `sealed_countries` (and `world_countries`) v2.0.0 which will bring new data and a big feature there, very likely without breaking the existing API.

NEW FEATURES

- 🎉 All translations in the eco-system packages now support all [GlobalMaterialLocalizations](https://api.flutter.dev/flutter/flutter_localizations/GlobalMaterialLocalizations-class.html) and [GlobalCupertinoLocalizations](https://api.flutter.dev/flutter/flutter_localizations/GlobalCupertinoLocalizations-class.html) locales.
- The `locale` parameter in the `maybeTranslation` method is now nullable.
- The `permissive` constructors are now even more permissive, only `name` and `code` parameters remain required.

## 1.4.0

NEW FEATURES

- 🦾 Language translations now support all `GlobalMaterialLocalization` + `GlobalCupertinoLocalizations` locales.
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

REFACTOR

- Refactored asserts in `maybeMapIsoCode` method.
- Fixed typos in CHANGELOG and README.

## 1.3.0

NEW FEATURES

- `codeOther` is no longer nullable (in all `IsoStandardized` classes).
- Added new compile-time constant and case-insensitive code maps (`UpperCaseIsoMap`s) in every ISO class (accessible as static constants via `.map`, `.codeMap`, `.codeShort` etc.).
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

## 1.2.0

NEW FEATURES

- Added new static `maybeFrom*` methods and refactored old ones. They are also now accept any `Object?` input instead of just `String?`.
- Added new and refactored old tests with a performance in mind.
- Added new `firstIsoWhere*` extensions on ISO iterables.
- Added `is*` boolean getters for example:

```dart
if (isoObject.isFra) return _onFrench();
```

is more readable and shorter equivalent of this check:

```dart
if (isoObject == const LangFra()) return _onFrench();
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
- Updated LICENSE.

## 0.9.0

NEW FEATURES

- Added new interface `IsoTranslated` which combines `Translated` and `IsoStandardized` interfaces.
- Added `standard*` static constants in ISO classes referencing different names of specific standards.
- Improved documentation in README, added FAQ.

> Note: Please make sure to replace deprecated methods with suggested replacements, because all of them will be removed in version 1.0.0.

## 0.8.0

NEW FEATURES

- Added new factories to `Script` and `NaturalLanguage` - `fromAnyCode`, which do the length and type checks and redirects to other `fromCode\*` constructors
- Added new static methods to `Script` and `NaturalLanguage` - `maybeFromAnyCode`, which works same way as `fromAnyCode`, but doesn't throws `StateErrors` if no ISO object is found.
- Added `maybeMapIsoCode` method to `String` extensions, which is used under the hood of `(maybe)fromAnyCode`.

REFACTOR

- Renamed `isIsoCode` to `isIsoAlphaRegularCode`.
- Named classes now has boolean flag (`short`, defaults to `true`).
- `TranslatedName` class by default returns `.name` value on `toString()`.
- Refactored dollar symbols in `toString()` methods.

## 0.7.0

NEW FEATURES

- Added new sealed class - `Scripts`, comes from ISO 15924 standard.
- `NaturalLanguage` class now contains info about scripts (writing systems) and translations of language name to other languages.
- Added `translation` and `maybeTranslation` methods for `Translated` classes (i.e. `NaturalLanguage`).
- Refactored factory constructors for `IsoStandardized` classes - there is an optional parameter to provide custom list
- Added `TranslatedName` class for translations.
- Added new abstract interfaces: `Named` and `Translated`.

## 0.6.0

NEW FEATURES

- Added new interfaces (`IsoStandardized`, `JsonEncodable`) and typedef (`JsonMap`) to the model.
- Added `copyWith`, `toJson`, etc. to the `NaturalLanguage` class.
- Fixed the names native list for Sindhi in the data.

## 0.5.0

BREAKING CHANGES

- `NaturalLanguage.list` is now sorted alphabetically by the (3 letter) `code`.

REFACTOR

- Factory constructors and static methods for data classes creation now implicitly trimming and comparing uppercase string inputs.
- Fixing old ignores and new linter rules.
- Updates in `dev_dependencies`.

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
