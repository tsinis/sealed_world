import "package:sealed_currencies/sealed_currencies.dart";

void main() {
  const isRtl = true;
  const euro = FiatEur();
  final amounts = <num?>[null, 1.5];

  print(euro.tryFormat());
  print(euro.tryFormat(1.5));
  print(euro.tryFormat(1.5, true));
  print(euro.tryFormat(amounts.last, !isRtl));
  print(FiatCurrency.fromCode("EUR").tryFormat(null, isRtl));
  print(FiatCurrency.list.map((currency) => currency.tryFormat(1, isRtl)));

  print(amounts.map(euro.tryFormat));
  print(amounts.map(FiatCurrency.fromCode("EUR").tryFormat));
}
