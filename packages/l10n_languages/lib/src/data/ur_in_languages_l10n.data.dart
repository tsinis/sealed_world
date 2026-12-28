import "../iso_locale_mapper.dart";

/// Contains 5 translation(s).
/// Provides translations for the Urdu language
/// and `IN` country/region code locale.
class UrInLanguagesL10N() extends IsoLocaleMapper<String> {
  /// Provides language translations for the `ur_IN` locale.
  this
    : super(
        other: {
          "AFR": "افریقی",
          "COS": "کارسیکائی",
          "KAN": "کنڑ",
          "KUR": "کرد",
          "LAV": "لٹویای",
        },
      );
}
