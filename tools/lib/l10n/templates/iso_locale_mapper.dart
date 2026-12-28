import "dart:collection" show UnmodifiableMapView;

/// A record type representing a key for ISO locale mappings.
///
/// Fields:
/// - `isoCode`: The ISO standard code (e.g. language or country code).
/// - `locale`: The locale identifier for the translation.
typedef LocaleKey = ({String isoCode, String locale});

/// A map type that associates [LocaleKey]s with their localized string values.
typedef LocaleMap = Map<LocaleKey, String>;

/// A class that handles mapping between ISO codes and their localized values.
///
/// Type parameter [V] represents the type of values being mapped, must be
/// non-null.
class IsoLocaleMapper<V extends Object>({
  final Set<String> _availableLocales = const {},
  Map<String, V>? other,
}) {
  /// Creates an [IsoLocaleMapper] instance.
  ///
  /// Parameters:
  /// - [other]: Optional initial mapping data.
  this;

  /// An unmodifiable view of the mapping between ISO codes and their values.
  ///
  /// To extend it, pass a new map to the constructor:
  /// `IsoLocaleMapper(other: {...mapper.translations, "XYZ": "Name"})`.
  // Not a `const` map: its different class slows down every lookup by ~9%.
  // ignore: avoid-explicit-type-declaration, subclasses can return any Map.
  final Map<String, V> translations = UnmodifiableMapView(other ?? {});

  /// Returns all available locale keys (both lazy and already instantiated).
  // ignore: avoid-unnecessary-getter, subclasses override it.
  Set<String> get availableLocales => _availableLocales;

  /// Returns the value of the [key], or `null` if there is none.
  V? operator [](String key) => translations[key];

  /// Generates an alternative key by appending a symbol to the original key.
  ///
  /// Parameters:
  /// - [key]: The original ISO code
  /// - [altSymbol]: Symbol to append for alternative key
  ///
  /// Returns null if [altSymbol] is empty, otherwise returns [key] +
  /// [altSymbol].
  String? altKey(String key, String altSymbol) =>
      altSymbol.isEmpty ? null : key + altSymbol;
}
