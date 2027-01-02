import "package:flutter/widgets.dart";
import "package:world_flags/world_flags.dart";

const text = Text("Child");

const theme = FlagThemeData(height: 20, child: text);
const small = FlagThemeData.small();
const customSmall = FlagThemeData.small(height: 24, child: text);
const fallback = FlagThemeData.fallback();

FlagThemeData? between(FlagThemeData? a, FlagThemeData? b) =>
    FlagThemeData.lerpStatic(a, b, 0.5);

void main() {
  print(theme.copyWith(child: text));
  print(theme.child);
  print(theme.specifiedAspectRatio);
  print([small, customSmall, fallback, between(theme, small)]);

  const flag = CountryFlag.simplified(CountryDeu());
  print(flag.toThemeData());
  print(flag.toThemeData(child: text));
}
