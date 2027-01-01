part of "../../model/currency/submodels/fiat_currency.dart";

extension type const _RsdFactory._(FiatRsd _) implements FiatRsd {
  const new() : this._(const FiatRsd._());
}

/// A class that represents the Serbian Dinar currency.
final class FiatRsd extends FiatCurrency {
  /// {@template sealed_world.currency_rsd_constructor}
  /// Creates a instance of [FiatRsd] (Serbian Dinar currency).
  ///
  /// ISO 4217 Alpha code: `RSD`, ISO 4217 Numeric code: `941`.
  /// {@endtemplate}
  const factory() = _RsdFactory;

  const new _()
    : super(
        code: "RSD",
        name: "Serbian Dinar",
        decimalMark: ",",
        thousandsSeparator: ".",
        symbol: "РСД",
        alternateSymbols: const [
          "RSD",
          "din",
          "дин",
          "din.",
          "DIN",
          "Din",
          "дин.",
        ],
        codeNumeric: "941",
        namesNative: const ["Српски динар", "Srpski dinar"],
        smallestDenomination: 100,
        subunit: "Para",
      );
}
