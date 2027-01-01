part of "../../model/geo/region.dart";

// Americas.

/// Represents the Central America region.
///
/// This class extends [SubRegion] and sets its [name] property to
/// "Central America".
///
/// Example:
///
/// ```dart
/// import 'package:sealed_countries/sealed_countries.dart';
///
/// void main() {
///   const centralAmerica = CentralAmerica();
///   assert(centralAmerica.name == 'Central America');
/// }
/// ```
@pragma("vm:deeply-immutable")
final class const CentralAmerica() extends SubRegion {
  /// Creates a new [CentralAmerica] instance.
  this : super(const Americas(), name: "Central America");
}

/// Represents the North America region, which includes the countries of Canada,
/// Mexico, and the United States.
///
/// This class extends [SubRegion] and sets its [name] property to
/// "North America".
///
/// Example:
///
/// ```dart
/// import 'package:sealed_countries/sealed_countries.dart';
///
/// void main() {
///   const northAmerica = NorthAmerica();
///   assert(northAmerica.name == 'North America');
/// }
/// ```
@pragma("vm:deeply-immutable")
final class const NorthAmerica() extends SubRegion {
  /// Creates a new [NorthAmerica] instance.
  this : super(const Americas(), name: "North America");
}

/// Represents the South America region, which includes the countries of
/// Argentina, Bolivia, Brazil, Chile, Colombia, etc.
///
/// This class extends [SubRegion] and sets its [name] property to
/// "South America".
///
/// Example:
///
/// ```dart
/// import 'package:sealed_countries/sealed_countries.dart';
///
/// void main() {
///   const southAmerica = SouthAmerica();
///   assert(southAmerica.name == 'South America');
/// }
/// ```
@pragma("vm:deeply-immutable")
final class const SouthAmerica() extends SubRegion {
  /// Creates a new [SouthAmerica] instance.
  this : super(const Americas(), name: "South America");
}

/// Represents the Caribbean region, which includes the islands of the Caribbean
/// Sea.
///
/// This class extends [SubRegion] and sets its [name] property to
/// "Caribbean".
///
/// Example:
///
/// ```dart
/// import 'package:sealed_countries/sealed_countries.dart';
///
/// void main() {
///   const caribbean = Caribbean();
///   assert(caribbean.name == 'Caribbean');
/// }
/// ```
@pragma("vm:deeply-immutable")
final class const Caribbean() extends SubRegion {
  /// Creates a new [Caribbean] instance.
  this : super(const Americas(), name: "Caribbean");
}

// Europe.

/// Represents the Central Europe region, which includes the countries of
/// Austria, Czech Republic, Germany, Hungary, etc.
///
/// This class extends [SubRegion] and sets its [name] property to
/// "Central Europe".
///
/// Example:
///
/// ```dart
/// import 'package:sealed_countries/sealed_countries.dart';
///
/// void main() {
///   const centralEurope = CentralEurope();
///   assert(centralEurope.name == 'Central Europe');
/// }
/// ```
@pragma("vm:deeply-immutable")
final class const CentralEurope() extends SubRegion {
  /// Creates a new [CentralEurope] instance.
  this : super(const Europe(), name: "Central Europe");
}

/// Represents the Northern Europe region, which includes the countries of
/// Denmark, Finland, Iceland, Norway, Sweden, etc.
///
/// This class extends [SubRegion] and sets its [name] property to
/// "North Europe".
///
/// Example:
///
/// ```dart
/// import 'package:sealed_countries/sealed_countries.dart';
///
/// void main() {
///   const northernEurope = NorthernEurope();
///   assert(northernEurope.name == 'Northern Europe');
/// }
/// ```
@pragma("vm:deeply-immutable")
final class const NorthernEurope() extends SubRegion {
  /// Creates a new [NorthernEurope] instance.
  this : super(const Europe(), name: "Northern Europe");
}

/// Represents the Southern Europe region, which includes the countries of
/// Andorra, Bosnia and Herzegovina, Croatia, Cyprus, Greece, Italy,
/// Malta, Montenegro, North Macedonia, Portugal, San Marino, Serbia, etc.
///
/// This class extends [SubRegion] and sets its [name] property to
/// "Southern Europe".
///
/// Example:
///
/// ```dart
/// import 'package:sealed_countries/sealed_countries.dart';
///
/// void main() {
///   const southernEurope = SouthernEurope();
///   assert(southernEurope.name == 'Southern Europe');
/// }
/// ```
@pragma("vm:deeply-immutable")
final class const SouthernEurope() extends SubRegion {
  /// Creates a new [SouthernEurope] instance.
  this : super(const Europe(), name: "Southern Europe");
}

/// Represents the Eastern Europe region, which includes the countries of
/// Belarus, Poland, Romania, Russia, etc.
///
/// This class extends [SubRegion] and sets its [name] property to
/// "Eastern Europe".
///
/// Example:
///
/// ```dart
/// import 'package:sealed_countries/sealed_countries.dart';
///
/// void main() {
///   const easternEurope = EasternEurope();
///   assert(easternEurope.name == 'Eastern Europe');
/// }
/// ```
@pragma("vm:deeply-immutable")
final class const EasternEurope() extends SubRegion {
  /// Creates a new [EasternEurope] instance.
  this : super(const Europe(), name: "Eastern Europe");
}

/// Represents the Western Europe region, which includes the countries of
/// Austria, Belgium, France, Germany, Netherlands, Switzerland, etc.
///
/// This class extends [SubRegion] and sets its [name] property to
/// "Western Europe".
///
/// Example:
///
/// ```dart
/// import 'package:sealed_countries/sealed_countries.dart';
///
/// void main() {
///   const westernEurope = WesternEurope();
///   assert(westernEurope.name == 'Western Europe');
/// }
/// ```
@pragma("vm:deeply-immutable")
final class const WesternEurope() extends SubRegion {
  /// Creates a new [WesternEurope] instance.
  this : super(const Europe(), name: "Western Europe");
}

/// Represents the Southwest Europe region, which includes the countries of
/// Andorra, France, Portugal, Spain, etc.
///
/// This class extends [SubRegion] and sets its [name] property to
/// "Southwest Europe".
///
/// Example:
///
/// ```dart
/// import 'package:sealed_countries/sealed_countries.dart';
///
/// void main() {
///   const southwestEurope = SouthwestEurope();
///   assert(southwestEurope.name == 'Southwest Europe');
/// }
/// ```
@pragma("vm:deeply-immutable")
final class const SouthwestEurope() extends SubRegion {
  /// Creates a new [SouthwestEurope] instance.
  this : super(const Europe(), name: "Southwest Europe");
}

// Africa.

/// Represents the Middle Africa region, which includes the countries of Angola,
/// Cameroon, Central African Republic, Chad, Congo, etc.
///
/// This class extends [SubRegion] and sets its [name] property to
/// "Middle Africa".
///
/// Example:
///
/// ```dart
/// import 'package:sealed_countries/sealed_countries.dart';
///
/// void main() {
///   const middleAfrica = MiddleAfrica();
///   assert(middleAfrica.name == 'Middle Africa');
/// }
/// ```
@pragma("vm:deeply-immutable")
final class const MiddleAfrica() extends SubRegion {
  /// Creates a new [MiddleAfrica] instance.
  this : super(const Africa(), name: "Middle Africa");
}

/// Represents the Western Africa region, which includes the countries of Benin,
/// Burkina Faso, Cape Verde, Ivory Coast, Gambia, Ghana, Guinea, etc.
///
/// This class extends [SubRegion] and sets its [name] property to
/// "Western Africa".
///
/// Example:
///
/// ```dart
/// import 'package:sealed_countries/sealed_countries.dart';
///
/// void main() {
///   const westernAfrica = WesternAfrica();
///   assert(westernAfrica.name == 'Western Africa');
/// }
/// ```
@pragma("vm:deeply-immutable")
final class const WesternAfrica() extends SubRegion {
  /// Creates a new [WesternAfrica] instance.
  this : super(const Africa(), name: "Western Africa");
}

/// Represents the Southern Africa region, which includes the countries of
/// Botswana, Eswatini (Swaziland), Lesotho, Namibia, South Africa, and
/// Zimbabwe.
///
/// This class extends [SubRegion] and sets its [name] property to
/// "Southern Africa".
///
/// Example:
///
/// ```dart
/// import 'package:sealed_countries/sealed_countries.dart';
///
/// void main() {
///   const southernAfrica = SouthernAfrica();
///   assert(southernAfrica.name == 'Southern Africa');
/// }
/// ```
@pragma("vm:deeply-immutable")
final class const SouthernAfrica() extends SubRegion {
  /// Creates a new [SouthernAfrica] instance.
  this : super(const Africa(), name: "Southern Africa");
}

/// Represents the Eastern Africa region, which includes the countries of
/// Burundi, Comoros, Djibouti, Eritrea, Ethiopia, Kenya, Madagascar, etc.
///
/// This class extends [SubRegion] and sets its [name] property to
/// "Eastern Africa".
///
/// Example:
///
/// ```dart
/// import 'package:sealed_countries/sealed_countries.dart';
///
/// void main() {
///   const easternAfrica = EasternAfrica();
///   assert(easternAfrica.name == 'Eastern Africa');
/// }
/// ```
@pragma("vm:deeply-immutable")
final class const EasternAfrica() extends SubRegion {
  /// Creates a new [EasternAfrica] instance.
  this : super(const Africa(), name: "Eastern Africa");
}

/// Represents the Northern Africa region, which includes the countries of
/// Algeria, Egypt, Libya, Morocco, South Sudan, Sudan, and Tunisia.
///
/// This class extends [SubRegion] and sets its [name] property to
/// "Northern Africa".
///
/// Example:
///
/// ```dart
/// import 'package:sealed_countries/sealed_countries.dart';
///
/// void main() {
///   const northernAfrica = NorthernAfrica();
///   assert(northernAfrica.name == 'Northern Africa');
/// }
/// ```
@pragma("vm:deeply-immutable")
final class const NorthernAfrica() extends SubRegion {
  /// Creates a new [NorthernAfrica] instance.
  this : super(const Africa(), name: "Northern Africa");
}

// Asia.

/// Represents the Central Asia region, which includes the countries of
/// Kazakhstan, Kyrgyzstan, Tajikistan, Turkmenistan, and Uzbekistan.
///
/// This class extends [SubRegion] and sets its [name] property to "Central
/// Asia".
///
/// Example:
///
/// ```dart
/// import 'package:sealed_countries/sealed_countries.dart';
///
/// void main() {
///   const centralAsia = CentralAsia();
///   assert(centralAsia.name == 'Central Asia');
/// }
/// ```
@pragma("vm:deeply-immutable")
final class const CentralAsia() extends SubRegion {
  /// Creates a new [CentralAsia] instance.
  this : super(const Asia(), name: "Central Asia");
}

/// Represents the Eastern Asia region, which includes the countries of China,
/// Japan, Mongolia, North Korea, South Korea, Taiwan etc.
///
/// This class extends [SubRegion] and sets its [name] property to "Eastern
/// Asia".
///
/// Example:
///
/// ```dart
/// import 'package:sealed_countries/sealed_countries.dart';
///
/// void main() {
///   const easternAsia = EasternAsia();
///   assert(easternAsia.name == 'Eastern Asia');
/// }
/// ```
@pragma("vm:deeply-immutable")
final class const EasternAsia() extends SubRegion {
  /// Creates a new [EasternAsia] instance.
  this : super(const Asia(), name: "Eastern Asia");
}

/// Represents the Western Asia region, which includes the countries of Armenia,
/// Azerbaijan, Bahrain, Cyprus, Georgia, Iran, Iraq, etc.
///
/// This class extends [SubRegion] and sets its [name] property to "Western
/// Asia".
///
/// Example:
///
/// ```dart
/// import 'package:sealed_countries/sealed_countries.dart';
///
/// void main() {
///   const westernAsia = WesternAsia();
///   assert(westernAsia.name == 'Western Asia');
/// }
/// ```
@pragma("vm:deeply-immutable")
final class const WesternAsia() extends SubRegion {
  /// Creates a new [WesternAsia] instance.
  this : super(const Asia(), name: "Western Asia");
}

/// Represents the Southern Asia region, which includes the countries of
/// Afghanistan, Bangladesh, Bhutan, India, Maldives, Nepal, Pakistan, etc.
///
/// This class extends [SubRegion] and sets its [name] property to
/// "Southern Asia".
///
/// Example:
///
/// ```dart
/// import 'package:sealed_countries/sealed_countries.dart';
///
/// void main() {
///   const southernAsia = SouthernAsia();
///   assert(southernAsia.name == 'Southern Asia');
/// }
/// ```
@pragma("vm:deeply-immutable")
final class const SouthernAsia() extends SubRegion {
  /// Creates a new [SouthernAsia] instance.
  this : super(const Asia(), name: "Southern Asia");
}

/// Represents the Southeastern Asia region, which includes the countries of
/// Brunei, Cambodia, East Timor, Indonesia, Laos, Malaysia, etc.
///
/// This class extends [SubRegion] and sets its [name] property to
/// "SouthEastern Asia".
///
/// Example:
///
/// ```dart
/// import 'package:sealed_countries/sealed_countries.dart';
///
/// void main() {
///   const southEasternAsia = SouthEasternAsia();
///   assert(southEasternAsia.name == 'SouthEastern Asia');
/// }
/// ```
@pragma("vm:deeply-immutable")
final class const SouthEasternAsia() extends SubRegion {
  /// Creates a new [SouthEasternAsia] instance.
  this : super(const Asia(), name: "SouthEastern Asia");
}

// Oceania.

/// Represents the Australia and New Zealand region, which includes the
/// countries of Australia and New Zealand.
///
/// This class extends [SubRegion] and sets its [name] property to
/// "AustraliaAndNewZealand".
///
/// Example:
///
/// ```dart
/// import 'package:sealed_countries/sealed_countries.dart';
///
/// void main() {
///   const australiaAndNewZealand = AustraliaAndNewZealand();
///   assert(australiaAndNewZealand.name == 'AustraliaAndNewZealand');
/// }
/// ```
@pragma("vm:deeply-immutable")
final class const AustraliaAndNewZealand() extends SubRegion {
  /// Creates a new [AustraliaAndNewZealand] instance.
  this : super(const Oceania(), name: "AustraliaAndNewZealand");
}

/// Represents the Melanesia region, which includes the countries of Fiji, Papua
/// New Guinea, Solomon Islands, and Vanuatu.
///
/// This class extends [SubRegion] and sets its [name] property to
/// "Melanesia".
///
/// Example:
///
/// ```dart
/// import 'package:sealed_countries/sealed_countries.dart';
///
/// void main() {
///   const melanesia = Melanesia();
///   assert(melanesia.name == 'Melanesia');
/// }
/// ```
@pragma("vm:deeply-immutable")
final class const Melanesia() extends SubRegion {
  /// Creates a new [Melanesia] instance.
  this : super(const Oceania(), name: "Melanesia");
}

/// Represents the Micronesia region, which includes the countries of Federated
/// States of Micronesia, Guam, Kiribati, Marshall Islands, Naoero, etc.
///
/// This class extends [SubRegion] and sets its [name] property to
/// "Micronesia".
///
/// Example:
///
/// ```dart
/// import 'package:sealed_countries/sealed_countries.dart';
///
/// void main() {
///   const micronesia = Micronesia();
///   assert(micronesia.name == 'Micronesia');
/// }
/// ```
@pragma("vm:deeply-immutable")
final class const Micronesia() extends SubRegion {
  /// Creates a new [Micronesia] instance.
  this : super(const Oceania(), name: "Micronesia");
}

/// Represents the Polynesia region, which includes the countries of American
/// Samoa, Cook Islands, French Polynesia, Niue, etc.
///
/// This class extends [SubRegion] and sets its [name] property to
/// "Polynesia".
///
/// Example:
///
/// ```dart
/// import 'package:sealed_countries/sealed_countries.dart';
///
/// void main() {
///   const polynesia = Polynesia();
///   assert(polynesia.name == 'Polynesia');
/// }
/// ```
@pragma("vm:deeply-immutable")
final class const Polynesia() extends SubRegion {
  /// Creates a new [Polynesia] instance.
  this : super(const Oceania(), name: "Polynesia");
}
