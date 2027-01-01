import "package:flutter/widgets.dart";
import "package:world_flags/world_flags.dart";

const text = Text("Child");
const properties = FlagProperties([ColorsProperties(Color(0xff000000))]);
const map = <WorldCountry, BasicFlag>{};

const basic = BasicFlag(properties, child: text);
const iso = IsoFlag(CountryDeu(), map, child: text);
const dual = DualFlag(CountryDeu(), map, child: text);
const simplified = CountryFlag.simplified(CountryDeu(), child: text);
const custom = CountryFlag.custom(CountryDeu(), map, child: text);
const language = LanguageFlag.fromFlagMap(LangEng(), child: text);
const currency = CurrencyFlag.fromFlagMap(FiatEur(), child: text);

void main() {
  const DecoratedFlagInterface decorated = basic;
  const DecoratedFlagWidget widget = basic;
  const data = DecoratedFlagData(flagChild: text);

  print(decorated.child);
  print(widget.child);
  print(data.child);
  print(basic.child);
  print(iso.child);
  print(dual.child);
  print(simplified.child);
  print(language.child);
  print(currency.child);

  print(basic.copyWith(child: text));
  print(iso.copyWith(child: text));
  print(dual.copyWith(child: text));
  print(simplified.copyWith(child: text));
  print(language.copyWith(child: text));
  print(currency.copyWith(child: text));

  // The subtree of the theme is not the child of a flag.
  print(const FlagTheme(data: data, child: text).child);
}
