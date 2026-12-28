import "package:l10n_languages/l10n_languages.dart";

class CustomLanguages extends IsoLocaleMapper<String> {
  int get count => map.length;
}

void main() {
  final names = IsoLocaleMapper(other: {"AAA": "Name"});
  final mapper = LanguagesLocaleMapper(other: {"zz": names});

  print(names.map["AAA"]);
  print(mapper.map.keys);
  print(mapper.map["zz"]?.map);
  print(DeLanguagesL10N().map.length);
  print({...BsCyrlLanguagesL10N().map});
  print(CustomLanguages().count);
}
