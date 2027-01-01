// Those classes are based on data from the restcountries project
// https://gitlab.com/restcountries/restcountries, which is
// licensed under the Mozilla Public License Version 2.0.

// ignore_for_file: prefer-digit-separators

part of "../../model/country/submodels/world_country.dart";

extension type const _AtaFactory._(CountryAta _) implements CountryAta {
  const new() : this._(const CountryAta._());
}

/// A class that represents the Antarctica country.
final class CountryAta extends WorldCountry {
  /// {@template sealed_world.country_ata_constructor}
  /// Creates a instance of [CountryAta] (Antarctica country).
  ///
  /// ISO 3166-1 Alpha-3 code: `ATA`, ISO 3166-1 Alpha-2 code: `AQ`.
  /// {@endtemplate}
  const factory() = _AtaFactory;

  const new _()
    : super._(
        name: const CountryName(
          language: LangEng(),
          official: "Antarctica",
          common: "Antarctica",
        ),
        tld: const [".aq"],
        code: "ATA",
        codeNumeric: "010",
        codeShort: "AQ",
        independent: false,
        unMember: false,
        idd: const Idd(root: 6, suffixes: [72]),
        altSpellings: const ["AQ"],
        continent: const Antarctica(),
        latLng: const LatLng(-90, 0),
        areaMetric: 14000000,
        emoji: "🇦🇶",
        maps: const Maps(
          googleMaps: "kyBuJriu4itiXank7",
          openStreetMaps: "node/36966060",
        ),
        population: 1000,
        car: const Car(),
        utcOffsets: const [
          UtcOffset(hours: -3),
          UtcOffset(hours: 3),
          UtcOffset(hours: 5),
          UtcOffset(hours: 6),
          UtcOffset(hours: 7),
          UtcOffset(hours: 8),
          UtcOffset(hours: 10),
          UtcOffset(hours: 12),
        ],
      );
  @override
  List<Demonyms> get demonyms => const [
    Demonyms(language: LangEng(), female: "Antarctican", male: "Antarctican"),
    Demonyms(
      language: LangFra(),
      female: "Antarcticaine",
      male: "Antarcticain",
    ),
  ];
  @override
  List<CountryName> get namesNative => const [
    CountryName(
      language: LangEng(),
      official: "Antarctica",
      common: "Antarctica",
    ),
  ];
  @override
  List<NaturalLanguage> get languages => const [LangEng()];
}
