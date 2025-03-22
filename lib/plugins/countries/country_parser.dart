import 'package:flutter/material.dart';

import 'country.dart';
import 'country_codes.dart';
import 'country_localizations.dart';
import 'strings/ar.dart';
import 'strings/bg.dart';
import 'strings/ca.dart';
import 'strings/cn.dart';
import 'strings/cs.dart';
import 'strings/da.dart';
import 'strings/de.dart';
import 'strings/en.dart';
import 'strings/es.dart';
import 'strings/et.dart';
import 'strings/fa.dart';
import 'strings/fr.dart';
import 'strings/gr.dart';
import 'strings/hr.dart';
import 'strings/ht.dart';
import 'strings/id.dart';
import 'strings/it.dart';
import 'strings/ja.dart';
import 'strings/ko.dart';
import 'strings/ku.dart';
import 'strings/lt.dart';
import 'strings/lv.dart';
import 'strings/nb.dart';
import 'strings/nl.dart';
import 'strings/nn.dart';
import 'strings/np.dart';
import 'strings/pl.dart';
import 'strings/pt.dart';
import 'strings/ro.dart';
import 'strings/ru.dart';
import 'strings/sk.dart';
import 'strings/tr.dart';
import 'strings/tw.dart';
import 'strings/uk.dart';

/// Used to parse simple string representations of countries, commonly used in
/// databases and other forms of storage, to a LocalCountry object.
class LocalCountryParser {
  /// Returns a single LocalCountry if [LocalCountry] matches a LocalCountry code or name.
  ///
  /// Throws an [ArgumentError] if no matching element is found.
  static LocalCountry parse(String country) {
    return tryParseLocalCountryCode(country) ?? parseLocalCountryName(country);
  }

  /// Returns a single LocalCountry if [LocalCountry] matches a LocalCountry code or name.
  ///
  /// returns null if no matching element is found.
  static LocalCountry? tryParse(String country) {
    return tryParseLocalCountryCode(country) ??
        tryParseLocalCountryName(country);
  }

  /// Returns a single LocalCountry if it matches the given [LocalCountryCode] (iso2_cc).
  ///
  /// Throws a [StateError] if no matching element is found.
  static LocalCountry parseLocalCountryCode(String country) {
    return _getFromCode(country.toUpperCase());
  }

  /// Returns a single LocalCountry if it matches the given [phoneCode] (e164_cc).
  ///
  /// Throws a [StateError] if no matching element is found.
  static LocalCountry parsePhoneCode(String phoneCode) {
    return _getFromPhoneCode(phoneCode);
  }

  /// Returns a single LocalCountry that matches the given [LocalCountryCode] (iso2_cc).
  ///
  /// Returns null if no matching element is found.
  static LocalCountry? tryParseLocalCountryCode(String LocalCountryCode) {
    try {
      return parseLocalCountryCode(LocalCountryCode);
    } catch (_) {
      return null;
    }
  }

  /// Returns a single LocalCountry that matches the given [phoneCode] (e164_cc).
  ///
  /// Returns null if no matching element is found.
  static LocalCountry? tryParsePhoneCode(String phoneCode) {
    try {
      return parsePhoneCode(phoneCode);
    } catch (_) {
      return null;
    }
  }

  /// Returns a single LocalCountry if it matches the given [LocalCountryName].
  ///
  /// Uses the application [context] to determine what language is used in the
  /// app, if provided, and checks the LocalCountry names for this locale if any.
  /// If no match is found and no [locales] are given, the default language is
  /// checked (english), followed by the rest of the available translations. If
  /// any [locales] are given, only those supported languages are used, in
  /// addition to the [context] language.
  ///
  /// Throws an [ArgumentError] if no matching element is found.
  static LocalCountry parseLocalCountryName(
    String LocalCountryName, {
    BuildContext? context,
    List<Locale>? locales,
  }) {
    final String LocalCountryNameLower = LocalCountryName.toLowerCase();

    final CountryLocalizations? localizations =
        context != null ? CountryLocalizations.of(context) : null;

    final String languageCode = _anyLocalizedNameToCode(
      LocalCountryNameLower,
      localizations?.locale,
      locales,
    );

    return _getFromCode(languageCode);
  }

  /// Returns a single LocalCountry if it matches the given [LocalCountryName].
  ///
  /// Returns null if no matching element is found.
  static LocalCountry? tryParseLocalCountryName(
    String LocalCountryName, {
    BuildContext? context,
    List<Locale>? locales,
  }) {
    try {
      return parseLocalCountryName(LocalCountryName,
          context: context, locales: locales);
    } catch (_) {
      return null;
    }
  }

  /// Returns a LocalCountry that matches the [LocalCountryCode] (e164_cc).
  static LocalCountry _getFromPhoneCode(String phoneCode) {
    return LocalCountry.from(
      json: countryCodes.singleWhere(
        (Map<String, dynamic> c) => c['e164_cc'] == phoneCode,
      ),
    );
  }

  /// Returns a LocalCountry that matches the [LocalCountryCode] (iso2_cc).
  static LocalCountry _getFromCode(String LocalCountryCode) {
    return LocalCountry.from(
      json: countryCodes.singleWhere(
        (Map<String, dynamic> c) => c['iso2_cc'] == LocalCountryCode,
      ),
    );
  }

  /// Returns a LocalCountry code that matches a LocalCountry with the given [name] for
  /// any language, or the ones given by [locales]. If no locale list is given,
  /// the language for the [locale] is prioritized, followed by the default
  /// language, english.
  static String _anyLocalizedNameToCode(
    String name,
    Locale? locale,
    List<Locale>? locales,
  ) {
    String? code;

    if (locale != null) code = _localizedNameToCode(name, locale);
    if (code == null && locales == null) {
      code = _localizedNameToCode(name, const Locale('en'));
    }
    if (code != null) return code;

    final List<Locale> localeList = locales ?? <Locale>[];

    if (locales == null) {
      final List<Locale> exclude = <Locale>[const Locale('en')];
      if (locale != null) exclude.add(locale);
      localeList.addAll(_supportedLanguages(exclude: exclude));
    }

    return _nameToCodeFromGivenLocales(name, localeList);
  }

  /// Returns the LocalCountry code that matches the given [name] for any of the
  /// [locales].
  ///
  /// Throws an [ArgumentError] if no matching element is found.
  static String _nameToCodeFromGivenLocales(String name, List<Locale> locales) {
    String? code;

    for (int i = 0; i < locales.length && code == null; i++) {
      code = _localizedNameToCode(name, locales[i]);
    }

    if (code == null) {
      throw ArgumentError.value('No LocalCountry found');
    }

    return code;
  }

  /// Returns the code for the LocalCountry that matches the given [name] in the
  /// language given by the [locale]. Defaults to english.
  ///
  /// Returns null if no match is found.
  static String? _localizedNameToCode(String name, Locale locale) {
    final Map<String, String> translation = _getTranslation(locale);

    String? code;

    translation.forEach((key, value) {
      if (value.toLowerCase() == name) code = key;
    });

    return code;
  }

  // ToDo: solution to prevent manual update on adding new localizations?
  /// Returns a translation for the given [locale]. Defaults to english.
  static Map<String, String> _getTranslation(Locale locale) {
    switch (locale.languageCode) {
      case 'zh':
        switch (locale.scriptCode) {
          case 'Hant':
            return tw;
          case 'Hans':
          default:
            return cn;
        }
      case 'el':
        return gr;
      case 'ar':
        return ar;
      case 'bg':
        return bg;
      case 'ku':
        return ku;
      case 'es':
        return es;
      case 'et':
        return et;
      case 'pt':
        return pt;
      case 'nb':
        return nb;
      case 'nn':
        return nn;
      case 'uk':
        return uk;
      case 'pl':
        return pl;
      case 'tr':
        return tr;
      case 'hr':
        return hr;
      case 'ht':
        return ht;
      case 'ro':
        return ro;
      case 'ru':
        return ru;
      case 'sk':
        return sk;
      case 'hi':
      case 'ne':
        return np;
      case 'fr':
        return fr;
      case 'de':
        return de;
      case 'lv':
        return lv;
      case 'lt':
        return lt;
      case 'nl':
        return nl;
      case 'it':
        return it;
      case 'ja':
        return ja;
      case 'id':
        return id;
      case 'ko':
        return ko;
      case 'cs':
        return cs;
      case 'da':
        return da;
      case 'ca':
        return ca;
      case 'fa':
        return fa;
      case 'en':
      default:
        return en;
    }
  }

  // ToDo: solution to prevent manual update on adding new localizations?
  /// A list of the supported locales, except those included in the [exclude]
  /// list.
  static List<Locale> _supportedLanguages({
    List<Locale> exclude = const <Locale>[],
  }) {
    return <Locale>[
      const Locale('en'),
      const Locale('ar'),
      const Locale('bg'),
      const Locale('ku'),
      const Locale('es'),
      const Locale('el'),
      const Locale('et'),
      const Locale('fr'),
      const Locale('nb'),
      const Locale('nn'),
      const Locale('pl'),
      const Locale('pt'),
      const Locale('ro'),
      const Locale('ru'),
      const Locale('sk'),
      const Locale('hi'),
      const Locale('ne'),
      const Locale('uk'),
      const Locale('tr'),
      const Locale('hr'),
      const Locale('ht'),
      const Locale('de'),
      const Locale('lv'),
      const Locale('lv'),
      const Locale('nl'),
      const Locale('id'),
      const Locale('ja'),
      const Locale('ko'),
      const Locale('cs'),
      const Locale('da'),
      const Locale('ca'),
      const Locale('he'),
      const Locale('fa'),
      const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
      const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
    ]..removeWhere((Locale l) => exclude.contains(l));
  }
}
