part of "../../model/currency/submodels/fiat_currency.dart";

extension type const _PygFactory._(FiatPyg _) implements FiatPyg {
  const new() : this._(const FiatPyg._());
}

/// A class that represents the Paraguayan Guarani currency.
final class FiatPyg extends FiatCurrency {
  /// {@template sealed_world.currency_pyg_constructor}
  /// Creates a instance of [FiatPyg] (Paraguayan Guarani currency).
  ///
  /// ISO 4217 Alpha code: `PYG`, ISO 4217 Numeric code: `600`.
  /// {@endtemplate}
  const factory() = _PygFactory;

  const new _()
    : super(
        code: "PYG",
        name: "Paraguayan Guarani",
        decimalMark: ",",
        thousandsSeparator: ".",
        symbol: "₲",
        htmlEntity: "&#x20B2;",
        codeNumeric: "600",
        namesNative: const ["Guaraní paraguayo"],
        smallestDenomination: 5000,
        subunit: "Céntimo",
        subunitToUnit: 1,
        unitFirst: true,
      );
}
