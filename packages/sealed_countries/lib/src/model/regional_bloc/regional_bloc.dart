import "package:sealed_currencies/sealed_currencies.dart";
// ignore: implementation_imports, shared helper hidden from the public API.
import "package:sealed_languages/src/helpers/extensions/sealed_world_iterable_extension.dart"
    show SealedWorldIterableExtension;

import "world_bloc.dart";

part "../../data/regional_bloc/regional_bloc.data.dart";

/// The [RegionalBloc] class is an non-abstract class that represents a regional
/// bloc. It consists of a [String] values that represents the name and acronym
/// of the regional bloc. The [name] and [acronym] fields are required and must
/// not be empty. The [otherAcronyms] and [otherNames] fields are optional.
///
/// Example usage:
///
/// ```dart
/// import 'package:sealed_countries/sealed_countries.dart';
///
/// void main() {
///   const bloc = BlocEU();
///   assert(bloc.name == 'European Union');
/// }
/// ```
sealed class RegionalBloc extends WorldBloc {
  /// Creates a new [RegionalBloc] object with the given name.
  ///
  /// The [name] and [acronym] parameters are required and must not be empty.
  const new _({
    required String super.acronym,
    required super.name,
    this.otherAcronyms,
    this.otherNames,
  });

  /// Creates a new [RegionalBloc] object from its [acronym].
  ///
  /// The [acronym] parameter is required and must be a valid bloc acronym.
  /// {@macro any_code_object}
  /// Returns a [RegionalBloc] object that represents the bloc with the given
  /// code or throws a [StateError] if no such bloc exists.
  ///
  /// The optional [blocs] parameter can be used to specify a list of
  /// [RegionalBloc] objects to search through.
  /// {@macro optional_instances_array_parameter}
  // ignore: avoid-non-empty-constructor-bodies, more clear for factory methods.
  factory fromAcronym(Object acronym, [Iterable<RegionalBloc>? blocs]) {
    final string = IsoObject.maybe(acronym)?.toUpperCaseCode();
    final regionalBlocs = blocs ?? list;

    return regionalBlocs.firstWhere(
      (bloc) => bloc.acronym == string,
      orElse: () => throw StateError(
        'RegionalBloc with acronym "$acronym" '
        "does not exist in the $regionalBlocs!",
      ),
    );
  }

  /// Creates a new [RegionalBloc] object from its [name].
  // ignore: avoid-non-empty-constructor-bodies, false positive, it's factory...
  factory fromName(String name) {
    final upperCaseName = IsoObject(name).toUpperCaseCode();

    return list.firstWhere((bloc) => bloc.name.toUpperCase() == upperCaseName);
  }

  /// Other acronyms of the regional bloc.
  final List<String>? otherAcronyms;

  /// Other names of the regional bloc.
  final List<String>? otherNames;

  @override
  String get acronym => super.acronym ?? "";

  @override
  String toString({bool short = true}) => short
      ? super.toString()
      : 'RegionalBloc(acronym: "$acronym", name: "$name", '
            "otherAcronyms: ${jsonEncode(otherAcronyms)}, "
            "otherNames: ${jsonEncode(otherNames)})";

  /// Creates a new [RegionalBloc] object from its acronym.
  ///
  /// Returns an [RegionalBloc] object from the given [acronym], or `null`
  /// if not found.
  ///
  /// The [acronym] parameter is required and must be a valid bloc acronym.
  /// {@macro any_code_object}
  /// Returns a [RegionalBloc] object that represents the bloc with the given
  /// code if no such bloc exists.
  ///
  /// The optional [blocs] parameter can be used to specify a list of
  /// [RegionalBloc] objects to search through.
  /// {@macro optional_instances_array_parameter}
  static RegionalBloc? maybeFromAcronym(
    Object? acronym, [
    Iterable<RegionalBloc>? blocs,
  ]) {
    final string = IsoObject.maybe(acronym)?.toUpperCaseCode();
    if (blocs == null) return map[string];

    for (final bloc in blocs) {
      if (bloc.acronym == string) return bloc;
    }

    return null;
  }

  /// Creates a new [RegionalBloc] object from a value.
  ///
  /// The [value] parameter is the value to be compared to the acronym of each
  /// regional bloc in the [RegionalBloc]s list. If the [value] parameter
  /// matches the acronym of a RegionalBloc, a new [RegionalBloc] object
  /// representing that regional bloc is returned. If there is no match, `null`
  /// is returned. If the [where] parameter is provided, it is used to determine
  /// the value to compare for each regional bloc. If [where] returns `null`
  /// for a regional bloc, the acronym of that bloc is compared to [value]
  /// instead.
  ///
  /// The [regionalBlocs] parameter is the list of regional blocs to search. If
  /// no value is provided, the `RegionalBloc.list` constant is used.
  static RegionalBloc? maybeFromValue<T extends Object>(
    T value, {
    Iterable<RegionalBloc> regionalBlocs = list,
    T? Function(RegionalBloc regionalBloc)? where,
  }) {
    regionalBlocs.assertNotEmpty();

    for (final regionalBloc in regionalBlocs) {
      final expectedValue = where?.call(regionalBloc) ?? regionalBloc.acronym;
      if (expectedValue == value) return regionalBloc;
    }

    return null;
  }

  /// A map of all the regional blocs with their corresponding acronyms.
  static const map = UpperCaseMap<RegionalBloc>({
    "AL": BlocAL(),
    "ASEAN": BlocASEAN(),
    "AU": BlocAU(),
    "CAIS": BlocCAIS(),
    "CARICOM": BlocCARICOM(),
    "CEFTA": BlocCEFTA(),
    "EEU": BlocEEU(),
    "EFTA": BlocEFTA(),
    "EU": BlocEU(),
    "NAFTA": BlocNAFTA(),
    "PA": BlocPA(),
    "SAARC": BlocSAARC(),
    "USAN": BlocUSAN(),
  });

  /// A list of all the regional blocs currently
  /// supported by the [RegionalBloc] class.
  // ignore_for_file: avoid-referencing-subclasses, transition to sealed class.
  static const list = <RegionalBloc>[
    BlocAL(),
    BlocASEAN(),
    BlocAU(),
    BlocCAIS(),
    BlocCARICOM(),
    BlocCEFTA(),
    BlocEEU(),
    BlocEFTA(),
    BlocEU(),
    BlocNAFTA(),
    BlocPA(),
    BlocSAARC(),
    BlocUSAN(),
  ];
}
