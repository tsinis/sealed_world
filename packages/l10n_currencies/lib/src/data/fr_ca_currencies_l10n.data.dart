import "../iso_locale_mapper.dart";

/// Contains 3 translation(s).
/// Provides translations for the French language
/// and `CA` country/region code locale.
class FrCaCurrenciesL10N() extends IsoLocaleMapper<String> {
  /// Provides currency translations for the `fr_CA` locale.
  this
    : super(
        other: {
          "FKP": "Livre des Îles Malouines",
          "TOP": "Pa’anga",
          "TTD": "Dollar de Trinité-et-Tobago",
        },
      );
}
