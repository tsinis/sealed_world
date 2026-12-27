import "package:l10n_currencies/l10n_currencies.dart";

class CustomCurrencies extends IsoLocaleMapper<String> {
  int get count => map.length;
}

void main() {
  final names = IsoLocaleMapper(other: {"AAA": "Name"});
  final mapper = CurrenciesLocaleMapper(other: {"zz": names});

  print(names.map["AAA"]);
  print(mapper.map.keys);
  print(mapper.map["zz"]?.map);
  print(DeCurrenciesL10N().map.length);
  print({...BsCyrlCurrenciesL10N().map});
  print(CustomCurrencies().count);
}
