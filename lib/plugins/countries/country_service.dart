import 'package:collection/collection.dart';

import 'country.dart';
import 'country_codes.dart';

class LocalCountryService {
  final List<LocalCountry> _countries;

  LocalCountryService()
      : _countries = countryCodes
            .map((country) => LocalCountry.from(json: country))
            .toList();

  ///Return list with all countries
  List<LocalCountry> getAll() {
    return _countries;
  }

  ///Returns the first country that match the given code.
  LocalCountry? findByCode(String? code) {
    final uppercaseCode = code?.toUpperCase();
    return _countries
        .firstWhereOrNull((country) => country.countryCode == uppercaseCode);
  }

  ///Returns the first country that match the given name.
  LocalCountry? findByName(String? name) {
    return _countries.firstWhereOrNull((country) => country.name == name);
  }

  ///Returns the first country that match the given phone code.
  LocalCountry? findByPhoneCode(String? phoneCode) {
    return _countries
        .firstWhereOrNull((country) => country.phoneCode == phoneCode);
  }

  ///Returns a list with all the countries that match the given codes list.
  List<LocalCountry> findCountriesByCode(List<String> codes) {
    final List<String> _codes =
        codes.map((code) => code.toUpperCase()).toList();
    final List<LocalCountry> countries = [];
    for (final code in _codes) {
      final LocalCountry? country = findByCode(code);
      if (country != null) {
        countries.add(country);
      }
    }
    return countries;
  }
}
