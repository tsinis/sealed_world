import "package:l10n_countries/l10n_countries.dart";

class CustomCountries extends IsoLocaleMapper<String> {
  int get count => map.length;
}

void main() {
  final names = IsoLocaleMapper(other: {"AAA": "Name"});
  final mapper = CountriesLocaleMapper(other: {"zz": names});

  print(names.map["AAA"]);
  print(mapper.map.keys);
  print(mapper.map["zz"]?.map);
  print(DeCountriesL10N().map.length);
  print({...BsCyrlCountriesL10N().map});
  print(CustomCountries().count);
}
