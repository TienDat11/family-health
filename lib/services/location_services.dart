import 'dart:async';
import 'dart:math' as math;
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:glasses/domain/entities/geo_point_entity.dart';
import 'package:glasses/shared/utils/log_utils.dart';

enum LocationGateResult {
  granted,
  serviceDisabled,
  denied,
  deniedForever,
  error
}

class LocationServices {
  static final LocationServices _instance = LocationServices._internal();
  LocationServices._internal();
  factory LocationServices() => _instance;

  // Vietnam bounds for validation (optional)
  static const double _minLatVietnam = 8.5;
  static const double _maxLatVietnam = 23.4;
  static const double _minLonVietnam = 102.1;
  static const double _maxLonVietnam = 109.5;

  String? _address;
  Position? _lastPosition;

  Position? get lastPosition => _lastPosition;
  String? getAddress() => _address;

  final Map<String, GeoPointEntity> _forwardCache = {};

  Future<GeoPointEntity?> forwardGeocode(String input) async {
    final original = input.trim();
    LogUtils.d('[FG] input="$original"');
    if (original.isEmpty) {
      LogUtils.d('[FG] empty input -> return null');
      return null;
    }

    final parsed = _tryParseLatLon(original);
    if (parsed != null) {
      final keyParsed = '${parsed.latitude},${parsed.longitude}'.toLowerCase();
      _forwardCache[keyParsed] = parsed;
      LogUtils.d('[FG] parsed-latlon ${parsed.latitude},${parsed.longitude}');
      return parsed;
    }

    final pa = _canonicalizeVietnamAddress(original);
    final canon = pa.canonical;
    final key = canon.toLowerCase();

    if (_forwardCache.containsKey(key)) {
      final c = _forwardCache[key]!;
      LogUtils.d('[FG] cache-hit "$key" -> ${c.latitude},${c.longitude}');
      return c;
    }

    LogUtils.d('[FG] try candidates for "$canon"');
    final candidates = _buildCandidates(pa);
    GeoPointEntity? hit;

    for (final q in candidates) {
      final got = await _geocodeAndValidate(
        q,
        expectedProvinceKey: pa.expectedProvinceKey,
        expectedDistrictKey: pa.expectedDistrictKey,
        timeout: const Duration(seconds: 5),
      );
      if (got != null) {
        hit = got;
        break;
      }
    }

    if (hit == null) {
      for (final q in _buildCoarseFallbacks(pa)) {
        final got = await _geocodeAndValidate(
          q,
          expectedProvinceKey: pa.expectedProvinceKey,
          expectedDistrictKey: pa.expectedDistrictKey,
          timeout: const Duration(seconds: 5),
        );
        if (got != null) {
          hit = got;
          break;
        }
      }
    }

    hit ??= await _provinceOnlyCenter(pa);

    if (hit != null) {
      _forwardCache[key] = hit;
      LogUtils.d('[FG] result ${hit.latitude},${hit.longitude}');
    } else {
      LogUtils.d('[FG] no valid location found for "$original"');
    }
    return hit;
  }

  GeoPointEntity? _tryParseLatLon(String s) {
    // Support multiple delimiters: space, comma, semicolon, pipe
    var cleaned = s.trim();
    
    // Replace common delimiters with space
    cleaned = cleaned
        .replaceAll(RegExp(r'[,;|\-]'), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    
    final parts = cleaned.split(' ').where((e) => e.isNotEmpty).toList();
    
    if (parts.length >= 2) {
      final lat = double.tryParse(parts[0]);
      final lon = double.tryParse(parts[1]);
      
      // Validate standard lat/lon ranges
      if (lat != null &&
          lon != null &&
          lat >= -90 &&
          lat <= 90 &&
          lon >= -180 &&
          lon <= 180) {
        
        LogUtils.d('[FG] parsed coords lat=$lat, lon=$lon');
        return GeoPointEntity(latitude: lat, longitude: lon);
      }
    }
    return null;
  }
  
  /// Validates if coordinates are within Vietnam bounds
  bool _isInVietnam(double lat, double lon) {
    return lat >= _minLatVietnam &&
        lat <= _maxLatVietnam &&
        lon >= _minLonVietnam &&
        lon <= _maxLonVietnam;
  }

  Future<GeoPointEntity?> _geocodeAndValidate(
    String q, {
    required String? expectedProvinceKey,
    required String? expectedDistrictKey,
    Duration timeout = const Duration(seconds: 5),
  }) async {
    try {
      final res = await locationFromAddress(q).timeout(timeout);
      if (res.isEmpty) return null;
      final first = res.first;
      final ok = await _provinceMatches(first.latitude, first.longitude,
          expectedProvinceKey, expectedDistrictKey);
      if (!ok) {
        LogUtils.d(
            '[FG] reject (admin mismatch) for "$q" -> ${first.latitude},${first.longitude}');
        return null;
      }
      return GeoPointEntity(
          latitude: first.latitude, longitude: first.longitude);
    } catch (_) {
      return null;
    }
  }

  Future<bool> _provinceMatches(
    double lat,
    double lon,
    String? expectedProvinceKey,
    String? expectedDistrictKey,
  ) async {
    if (expectedProvinceKey == null && expectedDistrictKey == null) return true;
    try {
      final ps = await placemarkFromCoordinates(lat, lon);
      if (ps.isEmpty) return false;
      final p = ps.first;
      final adminAll = _norm([
        p.administrativeArea,
        p.subAdministrativeArea,
        p.locality,
        p.subLocality,
      ].whereType<String>().join(' '));
      final okProv =
          expectedProvinceKey == null || adminAll.contains(expectedProvinceKey);
      final okDist =
          expectedDistrictKey == null || adminAll.contains(expectedDistrictKey);
      return okProv && okDist;
    } catch (_) {
      return false;
    }
  }

  Future<GeoPointEntity?> _provinceOnlyCenter(_ParsedAddress pa) async {
    if (pa.province == null) return null;
    final qList = <String>[
      '${pa.province}, Việt Nam',
      '${pa.province}, Vietnam',
      'Tỉnh ${pa.province}, Việt Nam',
      'Thành phố ${pa.province}, Việt Nam',
    ];
    for (final q in qList) {
      final got = await _geocodeAndValidate(
        q,
        expectedProvinceKey: pa.expectedProvinceKey,
        expectedDistrictKey: null,
        timeout: const Duration(seconds: 4),
      );
      if (got != null) return got;
    }
    return null;
  }

  List<String> _buildCandidates(_ParsedAddress pa) {
    final items = <String>[];
    String? street = pa.street;

    if (street != null &&
        RegExp(r'^\d+(?:/\d+){1,}').hasMatch(street.trim()) &&
        !_norm(street).contains('kiet')) {
      street = 'Kiệt $street';
    }

    if (street != null &&
        pa.ward != null &&
        pa.district != null &&
        pa.province != null) {
      items
          .add('$street, ${pa.ward}, ${pa.district}, ${pa.province}, Việt Nam');
      items.add('$street, ${pa.district}, ${pa.province}, Việt Nam');
      items.add('$street, ${pa.ward}, ${pa.district}, ${pa.province}, Vietnam');
    }

    if (street != null && pa.district != null && pa.province != null) {
      items.add('$street, ${pa.district}, ${pa.province}, Việt Nam');
    }

    if (street != null && pa.province != null) {
      items.add('$street, ${pa.province}, Việt Nam');
    }

    if (street != null &&
        pa.province != null &&
        !_looksLikeHasStreetKeyword(street)) {
      items.add('Đường $street, ${pa.province}, Việt Nam');
    }

    if (street != null &&
        pa.ward != null &&
        pa.district != null &&
        pa.province != null) {
      items
          .add('$street, ${pa.district}, ${pa.ward}, ${pa.province}, Việt Nam');
    }

    if (street != null &&
        pa.ward != null &&
        pa.district != null &&
        pa.province != null) {
      items.add('$street, ${pa.ward}, ${pa.district}, ${pa.province}');
    }

    final seen = <String>{};
    final unique = <String>[];
    for (final s in items) {
      final t = s.trim();
      if (t.isEmpty) continue;
      if (seen.add(t.toLowerCase())) unique.add(t);
    }
    return unique;
  }

  List<String> _buildCoarseFallbacks(_ParsedAddress pa) {
    final out = <String>[];
    if (pa.ward != null && pa.district != null && pa.province != null) {
      out.add('${pa.ward}, ${pa.district}, ${pa.province}, Việt Nam');
    }
    if (pa.district != null && pa.province != null) {
      out.add('${pa.district}, ${pa.province}, Việt Nam');
    }
    if (pa.province != null) {
      out.add('${pa.province}, Việt Nam');
    }
    final seen = <String>{};
    final uniq = <String>[];
    for (final s in out) {
      final t = s.trim();
      if (t.isEmpty) continue;
      if (seen.add(t.toLowerCase())) uniq.add(t);
    }
    return uniq;
  }

  bool _looksLikeHasStreetKeyword(String s) {
    final b = _norm(s);
    return b.contains('duong') ||
        b.contains('street') ||
        b.contains('road') ||
        b.contains('ngo') ||
        b.contains('hem') ||
        b.contains('kiet') ||
        b.contains('ngach') ||
        b.contains('lane') ||
        b.contains('alley');
  }

  Future<bool> requestLocationPermission() async {
    final enabled = await Geolocator.isLocationServiceEnabled();
    if (!enabled) return false;
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return false;
    }
    if (permission == LocationPermission.deniedForever) return false;
    return true;
  }

  Future<LocationGateResult> ensureReady() async {
    final enabled = await Geolocator.isLocationServiceEnabled();
    if (!enabled) return LocationGateResult.serviceDisabled;
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied)
        return LocationGateResult.denied;
    }
    if (permission == LocationPermission.deniedForever)
      return LocationGateResult.deniedForever;
    try {
      final position = await Geolocator.getCurrentPosition();
      _lastPosition = position;
      _address = await getAddressFromPosition(position);
      return LocationGateResult.granted;
    } catch (_) {
      return LocationGateResult.error;
    }
  }

  Future<void> openLocationSettings() => Geolocator.openLocationSettings();
  Future<void> openAppSettings() => Geolocator.openAppSettings();

  Future<void> getCurrentLocation() async {
    final enabled = await Geolocator.isLocationServiceEnabled();
    if (!enabled) return;
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return;
    }
    if (permission == LocationPermission.deniedForever) return;
    final position = await Geolocator.getCurrentPosition();
    _lastPosition = position;
    _address = await getAddressFromPosition(position);
  }

  Future<String?> getAddressFromPosition(Position position) async {
    try {
      final placemarks =
          await placemarkFromCoordinates(position.latitude, position.longitude);
      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        return "${place.street}, ${place.locality}, ${place.country}";
      }
    } catch (_) {}
    return null;
  }

  String _norm(String s) => _stripDiacritics(s).toLowerCase();

  _ParsedAddress _canonicalizeVietnamAddress(String raw) {
    if (raw.trim().isEmpty) {
      return _ParsedAddress(
        canonical: raw,
        street: null,
        ward: null,
        district: null,
        province: null,
        expectedProvinceKey: null,
        expectedDistrictKey: null,
      );
    }
    final norm = _normalizeSpacesCommas(raw);
    final partsOriginal = norm
        .split(',')
        .map((e) => _expandAdminAbbr(e))
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
    final partsBase =
        partsOriginal.map((e) => _stripDiacritics(e).toLowerCase()).toList();

    String? street, ward, district, province;
    for (var i = 0; i < partsOriginal.length; i++) {
      final o = partsOriginal[i];
      final b = partsBase[i];
      if (street == null && _isStreetLike(o, b)) {
        street = o;
        continue;
      }
      if (ward == null && _isWardLike(b)) {
        ward = o;
        continue;
      }
      if (district == null && _isDistrictLike(b)) {
        district = o;
        continue;
      }
      if (province == null && _isProvinceLike(b)) {
        province = o;
        continue;
      }
    }

    street ??= partsOriginal.firstWhere(
      (o) => RegExp(r'^\d+').hasMatch(o),
      orElse: () => partsOriginal.firstWhere(
        (o) => o != ward && o != district && o != province,
        orElse: () => partsOriginal.isNotEmpty ? partsOriginal.first : '',
      ),
    );

    province ??= partsOriginal.isNotEmpty ? partsOriginal.last : null;

    final items = <String>[
      if (street != null && street.isNotEmpty) street,
      if (ward != null && ward.isNotEmpty) ward,
      if (district != null && district.isNotEmpty) district,
      if (province != null && province!.isNotEmpty) province!,
    ];
    var base = items.join(', ');
    final baseLow = _stripDiacritics(base).toLowerCase();
    final hasVN = baseLow.endsWith(' viet nam') ||
        baseLow.endsWith(' vietnam') ||
        baseLow.endsWith(' vn');
    if (!hasVN) base = '$base, Việt Nam';

    final expectedProvinceKey =
        province == null ? null : _stripDiacritics(province!).toLowerCase();
    final expectedDistrictKey =
        district == null ? null : _stripDiacritics(district!).toLowerCase();

    return _ParsedAddress(
      canonical: base,
      street: street,
      ward: ward,
      district: district,
      province: province,
      expectedProvinceKey: expectedProvinceKey,
      expectedDistrictKey: expectedDistrictKey,
    );
  }

  bool _containsAny(String s, List<String> keys) =>
      keys.any((k) => s.contains(k));

  bool _isWardLike(String base) => _containsAny(
      base, ['phuong', 'xa', 'thi tran', 'ward', 'commune', 'township']);

  bool _isDistrictLike(String base) => _containsAny(base, [
        'quan',
        'huyen',
        'thi xa',
        'district',
        'town',
        'city of thu duc',
        'thu duc'
      ]);

  bool _isProvinceLike(String base) => _containsAny(
      base, ['thanh pho', 'tinh', 'city', 'province', 'municipality']);

  bool _isStreetLike(String original, String base) {
    final hasHouseNum = RegExp(r'^\d+').hasMatch(original.trim());
    final hasKeywords = _containsAny(base, [
      'duong',
      'pho',
      'ngo',
      'hem',
      'ngach',
      'ap',
      'thon',
      'street',
      'st ',
      'road',
      'rd',
      'avenue',
      'ave',
      'alley',
      'lane',
      'kiet',
      'hem'
    ]);
    return hasHouseNum || hasKeywords;
  }

  String _normalizeSpacesCommas(String raw) => raw
      .trim()
      .replaceAll(RegExp(r'\s+'), ' ')
      .replaceAll(RegExp(r'\s*,\s*'), ', ');

  String _expandAdminAbbr(String token) {
    var t = token.trim();
    t = t.replaceFirst(
        RegExp(r'^(tp|t\.p)\.?\s*', caseSensitive: false), 'Thành phố ');
    t = t.replaceFirst(RegExp(r'^(q)\.?\s*', caseSensitive: false), 'Quận ');
    t = t.replaceFirst(RegExp(r'^(h)\.?\s*', caseSensitive: false), 'Huyện ');
    t = t.replaceFirst(RegExp(r'^(p)\.?\s*', caseSensitive: false), 'Phường ');
    t = t.replaceFirst(RegExp(r'^(x)\.?\s*', caseSensitive: false), 'Xã ');
    t = t.replaceFirst(RegExp(r'^(tx)\.?\s*', caseSensitive: false), 'Thị xã ');
    t = t.replaceFirst(
        RegExp(r'^(tt)\.?\s*', caseSensitive: false), 'Thị trấn ');
    return t;
  }

  String _stripDiacritics(String input) {
    const from =
        'àáảãạăằắẳẵặâầấẩẫậèéẻẽẹêềếểễệìíỉĩịòóỏõọôồốổỗộơờớởỡợùúủũụưừứửữựỳýỷỹỵđ'
        'ÀÁẢÃẠĂẰẮẲẴẶÂẦẤẨẪẬÈÉẺẼẸÊỀẾỂỄỆÌÍỈĨỊÒÓỎÕỌÔỒỐỔỖỘƠỜỚỞỠỢÙÚỦŨỤƯỪỨỬỮỰỲÝỶỸỴĐ';
    const to =
        'aaaaaaaaaaaaaaaaaeeeeeeeeeeeiiiiiooooooooooooooooouuuuuuuuuuyyyyyd'
        'AAAAAAAAAAAAAAAAAEEEEEEEEEEEIIIIIOOOOOOOOOOOOOOOUUUUUUUUUUYYYYYD';
    final fr = from.runes.toList(), tr = to.runes.toList();
    final n = fr.length < tr.length ? fr.length : tr.length;
    final map = <String, String>{
      for (var i = 0; i < n; i++)
        String.fromCharCode(fr[i]): String.fromCharCode(tr[i])
    };
    final sb = StringBuffer();
    for (final r in input.runes) {
      final ch = String.fromCharCode(r);
      sb.write(map[ch] ?? ch);
    }
    return sb.toString();
  }
}

class _ParsedAddress {
  final String canonical;
  final String? street;
  final String? ward;
  final String? district;
  final String? province;
  final String? expectedProvinceKey;
  final String? expectedDistrictKey;

  _ParsedAddress({
    required this.canonical,
    required this.street,
    required this.ward,
    required this.district,
    required this.province,
    required this.expectedProvinceKey,
    required this.expectedDistrictKey,
  });
}
