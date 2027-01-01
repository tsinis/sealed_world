## 4.0.0

🎉 Fourth anniversary and new major release!

BREAKING CHANGES

- `WorldCountry.timezones` (a `List<String>`) was replaced with `utcOffsets`, a list of the new `UtcOffset` class, which stores the offset as an `int` of minutes. The strings never were time zones, only fixed UTC offsets that know nothing about daylight saving time, hence the new name. The JSON format of the bundled countries did not change: it has the same `timezones` key with strings like `UTC+01:00`, so it can be read by both the previous and the new version.
- The `WorldCountryDateTime` extension (`tzUtcDurations`, `tzDuration`, `toAdd` and its constants) and the `UtcDurationDifference` type were removed, `UtcOffset` replaces them.
- `Region` is now `final`, so it can no longer be extended or implemented (sub-classing was deprecated in 3.3.0).
- All country classes (`CountryAfg`, `CountryUsa` etc.) are now `final`, as the classes of currencies, languages and scripts already were, so they can no longer be implemented or mocked.

Inherited from `sealed_currencies` 4.0.0:

- `tryFormat` of `FiatCurrency` was replaced with `maybeFormat`: its value is now required (but still nullable) and `isRtl` is a named parameter.

Inherited from `sealed_languages` 4.0.0:

- `LanguageFamily` and `WritingSystem` are now `final`, so they can no longer be extended or implemented (sub-classing was deprecated in 3.3.0).
- `SealedWorldIterableExtension` (`fromIsoList`, `toInstancesString`, `toUniqueInstancesString` and `assertNotEmpty` on every `Iterable`) is no longer a part of the public API.

Inherited from `l10n_countries` 3.0.0 (only relevant if you use its mappers directly, or in a custom `mapper`):

- `IsoLocaleMapper.map` was renamed to `translations` and is now an unmodifiable view, so changing it throws an `UnsupportedError`.
- `IsoLocaleMapper.extract()` was removed.
- `localize()` asserts (in debug builds only) that `mainLocale` and `fallbackLocale` are locale identifiers or keys of `other`.

**Migration:**

Update the package and run `dart fix --apply`, it replaces `tryFormat` with `maybeFormat` (and `map` of the mappers with `translations`). It cannot change the type of a field, so the rest has to be migrated manually:

- Replace `timezones` and the methods of `WorldCountryDateTime` with `utcOffsets`:

```dart
// Before: country.timezones;
country.utcOffsets.map((offset) => offset.toString()).toList();

// Before: CountryCustom(code: "XYZ", timezones: ["UTC-03:30"]);
CountryCustom(code: "XYZ", utcOffsets: [UtcOffset(hours: -3, minutes: -30)]);

// Before: country.tzUtcDurations; The duration is negative now, if it was
// not `toAdd`, so add it to the UTC time in both cases.
country.utcOffsets.map((offset) => offset.duration).toList();

// Before: WorldCountryDateTime.tzDuration("UTC-03:30");
UtcOffset.maybeFromString("UTC-03:30")?.duration.abs();
```

- `WorldCountryJson.fromMap` only reads the `UTC` and `UTC±hh:mm` strings of `timezones` and **skips all the others**. If you saved a `CountryCustom` with a different format (e.g. `Europe/Prague` or `UTC+5`), convert its strings in the JSON before you read it with this version, otherwise they are lost on the next save.
- Compare offsets with offsets, not with strings: `country.utcOffsets.contains("UTC+01:00")` still compiles, but is **always `false`**. Use `country.utcOffsets.contains(const UtcOffset(hours: 1))` instead.
- Replace a subclass of `Region` with an instance (`const Region(name: "Name")`), or keep it as a field of your own class if you need additional data. Use `CountryCustom` instead of your own implementation of a country class.
- The `src/model/geo/submodels/continent.dart` and `src/model/geo/submodels/subregion.dart` files are no longer libraries. Import `package:sealed_countries/sealed_countries.dart` instead, if you imported them directly.
- For the changes inherited from the other packages, see the migration guides of [`sealed_currencies`](https://pub.dev/packages/sealed_currencies/changelog), [`sealed_languages`](https://pub.dev/packages/sealed_languages/changelog) and [`l10n_countries`](https://pub.dev/packages/l10n_countries/changelog).

FIX

- `startOfWeek` of 65 countries follows the week data of Unicode CLDR 49 (listed by their ISO 3166-1 alpha-2 codes):
  - `Weekday.sunday` instead of `Weekday.monday`: AG, AS, BR, BS, BT, BW, BZ, CO, DM, DO, ET, GT, GU, HK, HN, ID, IN, IS, JM, JP, KE, KH, KR, LA, MH, MM, MO, MT, MX, MZ, NI, PA, PE, PH, PK, PR, PT, PY, SG, SV, TH, TT, TW, UM, VE, VI, WS, ZA, ZW.
  - `Weekday.saturday` instead of `Weekday.sunday`: DZ, EG, IQ, JO, KW, LY, OM, QA.
  - `Weekday.saturday` instead of `Weekday.monday`: AF, BH, DJ, SD, SY.
  - `Weekday.monday` instead of `Weekday.sunday`: AE, MY.
  - `Weekday.friday` instead of `Weekday.sunday`: MV.
- Afghanistan (`CountryAfg`) also has Persian (`LangFas`, its Dari variety is an official language) in `languages` and a Persian name in `namesNative`.
- `utcOffsets` (former `timezones`) of three countries no longer have the daylight saving time: Jersey has `UTC+00:00` instead of `UTC+01:00`, Turks and Caicos Islands have `UTC-05:00` instead of `UTC-04:00`, and France has no `UTC+02:00`.

Inherited from `sealed_currencies` 4.0.0:

- Fix the decimal mark and the thousands separator of [PYG](https://github.com/RubyMoney/money/pull/1263): `const FiatPyg().format(1500000)` returns `₲ 1.500.000` instead of `₲ 1,500,000`.
- Fix the decimal mark and the thousands separator of PEN: `const FiatPen().format(1234.5)` returns `S/ 1,234.5` instead of `S/ 1.234,5`.
- Fix the decimal mark, the thousands separator and the symbol position of [RSD](https://github.com/RubyMoney/money/pull/1124): `const FiatRsd().format(1234.5)` returns `1.234,5 РСД` instead of `РСД 1,234.5`. It also has more `alternateSymbols`.

NEW FEATURES

- `UtcOffset` is comparable, has the value equality, the offset `inMinutes` and as a signed `duration`, and `UtcOffset.maybeFromString` that returns `null` for a malformed string.

Inherited from `sealed_currencies` 4.0.0:

- `maybeFormat` of `FiatCurrency` takes an optional `fractionDigits`, as `format` does.

Inherited from `l10n_countries` 3.0.0:

- Mapper instances can be reused, so a custom `mapper` callback may return the `localize` method of the same instance every time.
- `IsoLocaleMapper` has an `[]` operator that returns the value of a key.

REFACTOR

- Added `@pragma("vm:deeply-immutable")` optimization to `Region` and all its subclasses (`Continent` and `SubRegion`), so the VM sends their instances between isolates without copying.

Inherited from `sealed_languages` 4.0.0:

- Added `@pragma("vm:deeply-immutable")` optimization to `LanguageFamily`, `WritingSystem` and all their subclasses (e.g. `Script`), so the VM sends their instances between isolates without copying.

CHORE

- Updated `sealed_currencies` dependency to v4.0.0 and `l10n_countries` dependency to v3.0.0.
- The Dart SDK was bumped to v3.14.0, as required by `l10n_countries` 3.0.0.

## 3.5.0

> Last non-breaking release: deprecated members will be removed in the next version (December 2026).

FIX

- `tzUtcDurations` skips invalid timezones instead of stopping at the first one. Previously (as documented) a single invalid timezone of a custom country dropped it and every timezone after it. The result is no longer index-aligned with `timezones` when one is skipped, as documented now.
- `tzDuration` and `toAdd` read a bare `"UTC"` as a zero offset, they returned `null` for it, so `tzUtcDurations` dropped it.
- `tzDuration` only accepts the `UTC±hh:mm` format: it returned an offset for `GMT+01:00`, `UTC+99:99` or `UTC+-1:-5` (a negative `Duration`), so `tzUtcDurations` did not skip them.
- The postal code of Ireland (`CountryIrl`) had the format and pattern of the UK postcodes, it now validates Eircodes (`A65 F4E2`, `D6W FN43`).
- `Idd` equality only compared the number of `suffixes`, so countries sharing a calling code root were equal (`CountryBhs().idd == CountryBrb().idd`, `+1 242` and `+1 246`), the suffixes are now compared one by one. Equal `Idd`s also have equal hash codes, they had different ones when their suffixes were in different lists.
- `==` of `Capital`, `CapitalInfo`, `Car`, `Demonyms`, `Gini`, `Idd`, `LatLng`, `Maps` and `PostalCode` returns `false` for an object of another type, it threw a `TypeError` (for example in `List.contains`).
- Includes the fixes of `sealed_currencies` 3.5.0 and `sealed_languages` 3.4.2, so `TypedLocalizationDelegate.parseLocale` keeps a UN M49 region (`es_419`) as the regional code and resolves an ISO 3166-1 numeric one (`en_840`) to its country.

Inherited from `l10n_countries` 2.3.0:

- Regional and script locales now fall back to their parent locales instead of straight to the language: `zh_Hant_TW` → `zh_Hant` → `zh`, `zh_TW` and `zh_HK` → `zh_Hant`, `pt_MO`, `pt_MZ` (and other CLDR children) → `pt_PT` → `pt`, `nb` and `nn` → `no`. Previously, for example, `bs_Cyrl_BA` returned the Latin script names of `bs`.
- Locales are normalized before the lookup (`zh-Hant-TW`, `pt-pt`, `en_US` and `en_US.UTF-8` become `zh_Hant_TW`, `pt_PT` and `en_US`), also with `useLanguageFallback: false`. The locale as given is still tried first, so custom locale keys keep working.
- Translations injected via `other` are no longer cleared by `localize()`: a `const` map no longer throws an `UnsupportedError`, and an `IsoLocaleMapper` shared between mappers no longer returns an empty map on its second use.
- `l10n-<locale>=false` now drops only that locale, previously it dropped all of them.
- `formatter` receives the ISO code of an alternative name with its symbol (`AFG+`) also when several locales match, previously only when a single one did. A formatter that compares `isoLocale.isoCode` with an ISO code has to drop the symbol first to treat both names alike.
- `nn` falls back to `no`, so the 134 country names that `nn` lacks are no longer missing.

NEW FEATURES

Inherited from `sealed_currencies` 3.5.0:

- `FiatCurrency.decimalDigits` (the ISO 4217 minor unit) and an optional `fractionDigits` of `FiatCurrency.format`, which rounds a value half away from zero (`1.005` is `€ 1,01`).

IMPROVEMENTS

- `WorldCountry.maybeFromCodeNumeric` accepts `null` (and returns `null`), like the other `maybeFrom*` methods.

Inherited from `l10n_countries` 2.3.0:

- `localize()` returns an unmodifiable view instead of copying its result, and no longer copies the set of ISO codes.
- `localize()` reads the names straight from each matched locale in a single pass: bundled locales are no longer stored in the mapper's `map`, no intermediate map is built per locale, and there is no second lookup per ISO code when more than one locale matches.

DOCUMENTATION

- Documented the `@` and `*` placeholders of `PostalCode.format`.
- Documented that `maybeFromValue` of `WorldCountry`, `Continent`, `SubRegion` and `RegionalBloc` compares the `code`, `name` or `acronym` of an item when `where` returns `null` for it.
- Fixed the `WorldCountry.maybeFromAnyCode` docs, which mentioned a currency code, the `WorldCountry.fromAnyCode` code sample, whose assert compared a `CountryName` with a `String`, and the description of `WorldCountry.map` in the agent skill.
- Reworded the "Sealed classes" FAQ entry of the README.
- Documented on the `WorldCountry` numeric and any-code lookups that an `int` has no leading zeros (`4` is `"4"`, not `"004"`), so codes below 100 have to be passed as strings.

CHORE

- Updated `sealed_currencies` dependency to v3.5.0 and `l10n_countries` dependency to v2.3.0.
- The Dart SDK was bumped to v3.13.0, as required by `l10n_countries` 2.3.0. Constructors are declared with its `new` and `factory` syntax (without the class name) and `WorldCountry` ones use its private named parameters, the API is the same.

## 3.4.2

FIX

- `byCountryMap` keeps unofficial countries for a limited `countries` list (e.g. Abkhaz with only China now maps to Georgia and Russia).
- The default `byCountryMap` mapper of `NaturalLanguage` moves the country of origin of English, French, Portuguese and Spanish first instead of adding it, so custom lists (e.g. `languagesFlagsMap` in `world_countries`) are respected.
- `mapWhenOrNull` calls `orElse` only when its result is used.
- `Car.copyWith` resets `sign` to `null` for an empty string.
- `WorldCountry.toMap` omits `regionalBlocs` instead of writing `"[]"`.
- `fromMap` of `WorldCountry`, `Gini` and `LatLng` accepts integer JSON numbers for `double` fields.
- Includes the fixes of `sealed_currencies` 3.4.1 and `sealed_languages` 3.4.1.

IMPROVEMENTS

- `byCountryMap` builds each country list in a single pass.

DOCUMENTATION

- Fixed the docs of `TypedLocalizationDelegate`, `tzUtcDurations`, `CountryName.fromMap` and the `byCountryMap` rules of `NaturalLanguage`.

CHORE

- Updated `sealed_currencies` dependency to v3.4.1.

## 3.4.1

FIX

Fixed bunch of country translations and data errors in various locales:

- Reviewed the Slovak (`sk`) locale against the official list of country names published by the Slovak geodesy and cartography authority, fixing 75 entries:
  - Replaced corrupted characters (e.g. in `AZE`, `DJI`, `FJI`, `KNA`, `GBR`) and typos (e.g. in `GRC`, `NLD`, `CXR`, `UMI`).
  - Fixed factual errors: Morocco was called a principality, French Guiana and the Democratic Republic of the Congo shared their short names with Guyana and the Republic of the Congo, and Eswatini still had its former name.
  - Updated outdated official names (e.g. `BOL`, `BRN`, `COM`, `LBY`, `IRL`, `BIH`) and aligned short names (e.g. `GBR`, `USA`, `KOR`, `PRK`) and Slovak exonyms (e.g. `BES`, `CUW`, `MTQ`, `SLB`, `VGB`) with the official list.
- Fixed short names shared by two different countries in other locales:
  - Serbian (`sr`): `GIN` was translated as Guyana (both short and official name).
  - Polish (`pl`): `SSD` was translated as Sudan.
  - Albanian (`sq`): `NGA` repeated the name of Niger.
  - Hungarian (`hu`): `ASM` repeated the name of Samoa.
  - Finnish (`fi`): `VGB` and `VIR` both lacked their British and United States qualifiers.
  - Sundanese (`su`): `TWN` repeated the name of China.
- Disambiguated the French (`MAF`) and Dutch (`SXM`) parts of Saint Martin, which shared a short or an official name in the Czech (`cs`), Persian (`fa`), Croatian (`hr`), Portuguese (`pt`), Slovak (`sk`) and Serbian (`sr`) locales.
- Fixed other data errors:
  - Croatian (`hr`): added the missing space in the `HKG` and `MAC` official names, and the `NLD` official name now matches its short name.
  - Portuguese (`pt`): capitalized the `MAF` official name.
  - Nepali (`ne`): removed the unbalanced opening parenthesis from `MAC`.
  - Dutch (`nl`): added the missing space in the `HMD` short name.
  - Trimmed stray whitespace in Japanese (`ja`), Korean (`ko`), Polish (`pl`) and Urdu (`ur`) names.

## 3.4.0

FIX

- Renamed the `NRU` country's name fields to Naoero, following the [United Nations' update of the country's name](https://www.un.org/en/about-us/member-states/naoero): `name.common` is now "Naoero" and `name.official` is "Republic of Naoero". The `CountryNru` class itself was not renamed, so existing `const CountryNru()` / `WorldCountry.nru()` call sites compile unchanged. "Nauru" and "Republic of Nauru" remain in `altSpellings`, and all codes (`NRU`, `NR`, `520`) are unchanged, so lookups are unaffected. The Nauruan native name is now "Ripublik Naoero" rather than a copy of the English one.

  Note that anything displaying or snapshotting `name.common` for `NR`/`NRU` will show the new value.

IMPROVEMENTS

Inherited from `l10n_countries` 2.1.0:

- `availableLocales` is now built on first read instead of in the constructor, making a `localize()` call (mapper construction included) around 15% faster. Mappers are single-use, so every call previously paid for materializing the full locale set even when it was never read.

DOCUMENTATION

- Added a bundled agent skill (`skills/sealed-countries-core`), compliant with the [Agent Skills specification](https://agentskills.io), installable via `dart run skills@ get`.
- Replaced the README's inline LLM agent instructions with a pointer to that skill.

## 3.3.0

REFACTOR

- Added `@pragma("vm:deeply-immutable")` optimization to `Capital`, `CapitalInfo`, `Gini`, `LatLng`, `Maps`, and `PostalCode` classes.
- Deprecated sub-classing `Region`, `LanguageFamily` and `WritingSystem` via `@Deprecated.subclass(...)` to prepare for making them `final` in the next major version.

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

- Added `isRtl` parameter to `IddExtension.phoneCode()` method. When `true`, the leading symbol (e.g., `+`) is moved to the end of the string for correct display in right-to-left locales.
- `copyWith` methods now support resetting nullable fields to `null` via domain-invalid sentinel values:
  - `String?` fields: pass an empty string to reset (e.g. `cioc: ""`, `fifa: ""`; also `deJure`, `third` on `Capital`).
  - `List?` fields: pass an empty list to reset (e.g. `bordersCodes: []`, `currencies: []`, `regionalBlocs: []`).

CHORE

- Updated `sealed_currencies` to v3.1.0 — added RTL support for currency formatting.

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
- L10N tree-shakable via dart define flags.

BREAKING CHANGES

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
- Updated Argentine peso symbol.
- Updated Indonesian country translations.
- All deprecated APIs from previous versions have been removed.
- The Dart SDK was bumped to v3.10.4.

## 2.8.0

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

## 2.7.1

REFACTOR

- Marked `permissive` constructors and translation-related parameters as deprecated; deprecated a translation interface and related extension methods.

CHORE

- Enable and fix 10 new Dart Code Metrics rules (from the 1.32.0: October Update).

## 2.7.0

NEW FEATURES

- Adds support for `XCG` (Caribbean Guilder) and `ZWG` (Zimbabwean Gold) currencies with translations (across 100+ locales each).
- Deprecates `ANG`, `BGN`, and `ZWL` currencies with appropriate migration paths.

FIX

- Corrected Slovak country name for `CIV` to "Pobrežie Slonoviny".
- Corrected English currency name for `KGS` to "Kyrgyzstani Som".
- Corrected English currency name for `GYD` to "Guyanese Dollar".

DOCUMENTATION

- Improved documentation in README.

## 2.6.0

FIX

- `CountryName`'s short flag (`true`) in `toString()` override returns `common` name, same way, as in parent's (`TranslatedName` class) override.

CHORE

- The Dart SDK was bumped to v3.9.2.

## 2.5.0

FIX

- Updated country [data](https://github.com/tsinis/sealed_world/pull/361/files) with recent population, Gini, and capital information.
- Fixed demonyms, borders, and native names for select countries.
- Corrected Welsh official country name for Curaçao.
- Corrected Korean localization for British Indian Ocean Territory, Dominica, Mongolia, Wallis and Futuna and South Georgia.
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

## 2.4.0

NEW FEATURES

- Added new collections and extensions for mapping currencies and languages to countries (via `byCountryMap` method), including support for unofficial and constructed languages.
- Introduced methods to prioritize and customize country associations for languages and currencies.

CHORE

- The Dart SDK was bumped to v3.8.1.
- Update German and English translations (for multiple countries).
- Updated official `languages` lists for Ethiopia and Iraq to reflect additional recognized languages.

DOCUMENTATION

- Added auto-generated markdown tables listing global [currencies](./lib/src/collections/README.currencies.md) and [languages](./lib/src/collections/README.languages.md) with their associated countries.

## 2.3.0

NEW FEATURES

- Enhance ISO standardized classes with `Comparable` interface and update bool getters.
- Add regional code alias and new ISO standardized extensions for type checking.
- Add official country translations for the [Indonesian language](https://gitlab.com/restcountries/restcountries/-/merge_requests/76).
- Update symbol for Sudanese pound to "ج.س".

CHORE

- The Dart SDK was bumped to v3.8.0.
- Code has been formatted with the new Dart formatter.
- Correct latitude values for several [countries](https://gitlab.com/restcountries/restcountries/-/merge_requests/78).
- Update currency for South Georgia to [GBP](https://gitlab.com/restcountries/restcountries/-/merge_requests/79).

REFACTOR

- Make copy-with extensions generic for ISO standardized classes.

DOCUMENTATION

- Improved documentation in README.
- Update dartdoc in ISO standardized classes instances to use backticks.

TEST

- Add tests for comparable boolean getters in ISO standardized classes.
- Add unit tests for regional code and ISO standardized extensions.

## 2.2.0

This is a maintenance release without significant changes for the users, which aims to improve documentation and DevEx.

NEW FEATURES

- Added the `regionalCode` getter to the `BasicTypedLocale` to provide a convenient alias for the `countryCode` property, improving consistency when working with regional locales.

DOCUMENTATION

- Update documentation for countries to use backticks for ISO code formatting.

CHORE

- Dart SDK bumped to v3.7.0.
- Code is formatted with the new Dart formatter.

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
- Bool getters on `IsoStandardized` objects can now be applied to null values. For example, `maybeIso.isRus` will return `false` if `maybeIso` is null, without the need for additional null-checks.

FIX

- Changed official name for [Portugal](https://gitlab.com/restcountries/restcountries/-/merge_requests/77): "República português" > "República Portuguesa".
- Change the capital of Indonesia for [Nusantara](https://gitlab.com/restcountries/restcountries/-/merge_requests/75): "Jakarta" > "Nusantara".

BREAKING CHANGES

- The package now requires Dart v3.6.0 or higher.
- The `IsoTranslated<T, N, L>` class now uses three generic types instead of two. If you used this class directly in your code, simply add the additional generic `<L extends BasicLocale>` to your reference.
- The default `toString()` implementation of `BasicLocale` now uses Flutter's `Locale`-like output format. You can still access the old output by setting the `short` flag to `false`.
- The `sealed_country_translations` library is deprecated. Migrate to the [l10n_countries](https://pub.dev/packages/l10n_countries) package or use `l10n` getter in ISO objects that provides the same data without holding all translations in memory. This sub-library and its content (except for supported locales lists - they will be moved to the main library) will be removed in the next major package version.
- Translation methods requires `BasicTypedLocale` instead of `BasicLocale`, if you didn't used country value - this change will not affect you, otherwise please change from:

```dart
BasicLocale(*, countryCode: "US");
```

to:

```dart
BasicTypedLocale(*, regionalCode: "US"); // or BasicTypedLocale(*, country: CountryUsa());
```

## 1.5.1

NEW FEATURES

- Updated the postal code pattern format for Paraguay.
- Updated International Olympic Committee (IOC) country code for Bahrain.
- Improvements of `toString()` method implementations in models and addressing new lints + DCM reports.
- Added "polski" to the [Polish](https://github.com/tsinis/sealed_world/issues/221) language's `namesNative` array.

## 1.5.0

> This is the last minor version update with significant changes for some time. The next steps will be patches at most. Currently working on v2.0.0 which will bring new data and a big feature there, very likely without breaking the existing API.

NEW FEATURES

- 🎉 All translations in the eco-system packages now support all [GlobalMaterialLocalizations](https://api.flutter.dev/flutter/flutter_localizations/GlobalMaterialLocalizations-class.html) and [GlobalCupertinoLocalizations](https://api.flutter.dev/flutter/flutter_localizations/GlobalCupertinoLocalizations-class.html) locales.
- 🦾 Countries translations now also support all `GlobalMaterialLocalization` + `GlobalCupertinoLocalizations` locales.
- The `locale` parameter in the `maybeTranslation` method is now nullable.
- The `permissive` constructors are now even more permissive, only `name` and `code` parameters remain required.
- Changed Vatican city `unMember` field to `false` and fix Cape Verde coordinates [Link to MR](https://gitlab.com/restcountries/restcountries/-/merge_requests/70)

## 1.4.0

NEW FEATURES

- 🦾 Language translations now also support all `GlobalMaterialLocalization` + `GlobalCupertinoLocalizations` locales.
- Added new `internationalName` getter in `IsoStandardized` interface, representing the international name of the ISO object.
- Added new `UpperCaseMap` class, that `UpperCaseIsoMap` extends, a simple version of `UpperCaseIsoMap` without key length checks and `IsoStandardized` values requirement.
- The `map` in the `RegionalBloc` is now `UpperCaseMap` (with all it's benefits).
- Added new `maybeFromAcronym` factory method in the `RegionalBloc`.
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
- Added new compile-time constant and case-insensitive code maps (`UpperCaseIsoMap`s) in every ISO class (accessible as static constants via `.map`, `.codeMap`, `.codeNumericMap`, etc.).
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
if (isoObject.isFra) return _onFrance();
```

is more readable and shorter equivalent of this check:

```dart
if (isoObject == const CountryFra()) return _onFrance();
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
- Currencies translations now support all GlobalMaterialLocalizations and GlobalCupertinoLocalizations locales.
- Updated LICENSE.

BREAKING CHANGES

- Removed code marked as `Deprecated` in previous releases.
- Replaced old `FiatCurrency.list` with a new `FiatCurrency.listExtended`.
- Removed `FiatCurrency.regularList` (please use `FiatCurrency.list` instead).
- Marked Croatian Kuna as `Deprecated` (currencies).

## 0.9.0

NEW FEATURES

- Added new interface `IsoTranslated` which combines `Translated` and `IsoStandardized`interfaces.
- Added `standard*` static constants in the `WorldCountry` class referencing different names of the ISO 3166-1 standard.
- Added `standard*` static constants in the `FiatCurrency` class referencing different names of the ISO 4217 standard.
- Improved documentation in README, added FAQ.

## 0.8.0

NEW FEATURES

- Added new factories to `WorldCountry` - `fromCodeNumeric` which returns instance by it's numeric code and `fromAnyCode`, which do the length and type checks and redirects to other `fromCode\*` constructors
- Added new static method to `WorldCountry` - `maybeFromAnyCode`, which works same way as `fromAnyCode`, but doesn't throws `StateErrors` if no currency object is found.
- Added `maybeMapIsoCode` method to `String` extensions, which is used under the hood of `(maybe)fromAnyCode`.

REFACTOR

- Named classes now has boolean flag (`short`, defaults to `true`).
- `TranslatedName` class by default returns `.name` value on `toString()`.
- Refactored dollar symbols in `toString()` methods.

## 0.7.0

NEW FEATURES

- `WorldCountry` class now contains way more translations of language name to other languages (79 translations for each language minimum).
- Refactored factory constructors - there is an optional parameter to provide custom list.
- Added `regularList` getter for the list of regular currencies (excludes 10 currencies from the `specialPurposeList`).
- `FiatCurrency` class now contains translations of language name to other languages (79 translations for each language minimum).
- Those translations are also accessible from the `translation` and `maybeTranslation` methods.
- Added `TranslatedName` class for the `translations`.
- Implement new abstract interfaces for currencies: `Named` and `Translated`.
- Added a new sealed class called `Script`, based on the ISO 15924 standard.
- The `NaturalLanguage` class now contains information about scripts (writing systems) and translations of the language name to other languages.

FIX

- Fixed several English currency names.

## 0.6.0

NEW FEATURES

- Added `copyWith`, `toJson` etc. to the `WorldCountry`, `FiatCurrency`, `NaturalLanguage` classes.
- Added copyWith, toJson etc. to all country-related sub-classes.
- Added new interfaces (`IsoStandardized`, `JsonEncodable`) and typedef (`JsonMap`) to the model.
- Refactoring in existing functional methods (sorting params to match list sorting).
- Translations are now `List<TranslatedName>` instead of `List<CountryName>`, however `CountryName` is just an extension on top of `TranslatedName` (you can reference to name instead of `common` and `fullName` instead of official). There will be way more translations provided in upcoming version 0.7.0.
- Renaming of extensions to follow the eco-system naming pattern.

## 0.5.0

- Factory constructors and static methods for data classes creation now implicitly trimming and comparing uppercase string inputs.
- Fixing old ignores and new linter rules.
- Updates in `dev_dependencies`.
- Added new data sealed classes related to world blocs.
- Regional blocs are now part of the world country data.
- Added regional blocs in the example

FIX

- Zimbabwean Dollar (ZWL) is now properly placed as last item in currencies list.
- Timezones for the Netherlands.

BREAKING CHANGES

- `WorldCountry.list` is now sorted alphabetically by the (3 letter) `code`.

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
