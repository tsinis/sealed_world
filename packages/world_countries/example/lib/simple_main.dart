import "package:material_ui/material_ui.dart";
import "package:world_countries/world_countries.dart";

void main() => runApp(
  const FlagTheme(
    data: DecoratedFlagData(decoration: BoxDecoration(color: Colors.black26)),
    child: MaterialApp(
      localizationsDelegates: [
        ...GlobalMaterialLocalizations.delegates,
        TypedLocaleDelegate(), // ! Add for pickers L10N & improved search.
      ],
      home: Scaffold(body: CountryPicker()),
    ),
  ),
);
