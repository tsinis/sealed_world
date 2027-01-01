// Those classes are based on data from the restcountries project
// https://gitlab.com/restcountries/restcountries, which is
// licensed under the Mozilla Public License Version 2.0.

// ignore_for_file: prefer-digit-separators

part of "../../model/country/submodels/world_country.dart";

extension type const _FraFactory._(CountryFra _) implements CountryFra {
  const new() : this._(const CountryFra._());
}

/// A class that represents the France country.
final class CountryFra extends WorldCountry {
  /// {@template sealed_world.country_fra_constructor}
  /// Creates a instance of [CountryFra] (France country).
  ///
  /// ISO 3166-1 Alpha-3 code: `FRA`, ISO 3166-1 Alpha-2 code: `FR`.
  /// {@endtemplate}
  const factory() = _FraFactory;

  const new _()
    : super._(
        name: const CountryName(
          language: LangEng(),
          official: "French Republic",
          common: "France",
        ),
        tld: const [".fr"],
        code: "FRA",
        codeNumeric: "250",
        codeShort: "FR",
        cioc: "FRA",
        idd: const Idd(root: 3, suffixes: [3]),
        altSpellings: const ["FR", "French Republic", "République française"],
        continent: const Europe(),
        subregion: const WesternEurope(),
        latLng: const LatLng(46, 2),
        bordersCodes: const [
          "And",
          "Bel",
          "Deu",
          "Ita",
          "Lux",
          "Mco",
          "Esp",
          "Che",
        ],
        areaMetric: 551695,
        emoji: "🇫🇷",
        maps: const Maps(
          googleMaps: "g7QxxSFsWyTPKuzd7",
          openStreetMaps: "relation/1403916",
        ),
        population: 68605616,
        gini: const Gini(year: 2018, coefficient: 32.4),
        fifa: "FRA",
        car: const Car(sign: "F"),
        utcOffsets: const [
          UtcOffset(hours: -10),
          UtcOffset(hours: -9, minutes: -30),
          UtcOffset(hours: -9),
          UtcOffset(hours: -8),
          UtcOffset(hours: -4),
          UtcOffset(hours: -3),
          UtcOffset(hours: 1),
          UtcOffset(hours: 3),
          UtcOffset(hours: 4),
          UtcOffset(hours: 5),
          UtcOffset(hours: 10),
          UtcOffset(hours: 11),
          UtcOffset(hours: 12),
        ],
        postalCode: const PostalCode(),
      );
  @override
  List<FiatCurrency> get currencies => const [FiatEur()];
  @override
  CapitalInfo get capitalInfo =>
      const CapitalInfo(capital: Capital("Paris"), latLng: LatLng(48.87, 2.33));
  @override
  List<RegionalBloc> get regionalBlocs => const [BlocEU()];
  @override
  List<Demonyms> get demonyms => const [
    Demonyms(language: LangEng(), female: "French", male: "French"),
    Demonyms(language: LangFra(), female: "Française", male: "Français"),
  ];
  @override
  List<CountryName> get namesNative => const [
    CountryName(
      language: LangFra(),
      official: "République française",
      common: "France",
    ),
  ];
  @override
  List<NaturalLanguage> get languages => const [LangFra()];
}
