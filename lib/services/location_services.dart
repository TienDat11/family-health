import 'dart:async';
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

  static const double _defaultLat = 16.065734;
  static const double _defaultLon = 108.16955;

  String? _address;
  Position? _lastPosition;

  Position? get lastPosition => _lastPosition;
  String? getAddress() => _address;

  final Map<String, GeoPointEntity> _forwardCache = {};

  Future<GeoPointEntity?> forwardGeocode(String input) async {
    final q = input.trim();
    LogUtils.d('[FG] input="$q"');
    if (q.isEmpty) {
      final fb = GeoPointEntity(latitude: _defaultLat, longitude: _defaultLon);
      LogUtils.d(
          '[FG] empty input -> fallback lat=${fb.latitude} lon=${fb.longitude}');
      return fb;
    }

    final key = q.toLowerCase();
    if (_forwardCache.containsKey(key)) {
      final cached = _forwardCache[key]!;
      LogUtils.d(
          '[FG] cache-hit "$key" -> lat=${cached.latitude} lon=${cached.longitude}');
      return cached;
    }

    final parsed = _tryParseLatLon(q);
    if (parsed != null) {
      final rounded = GeoPointEntity(
        latitude: (parsed.latitude),
        longitude: (parsed.longitude),
      );
      _forwardCache[key] = rounded;
      LogUtils.d(
          '[FG] parsed-latlon success lat=${rounded.latitude} lon=${rounded.longitude}');
      return rounded;
    } else {
      LogUtils.d('[FG] parsed-latlon failed for "$q"');
    }

    final candidates = <String>{
      q,
      if (!_hasVietnam(q)) '$q, Việt Nam',
      if (!_hasVietnam(q)) '$q, VN',
    }.toList();

    for (var i = 0; i < candidates.length; i++) {
      final cand = candidates[i];
      LogUtils.d('[FG] try candidate #${i + 1}: "$cand"');
      try {
        final results = await locationFromAddress(cand);
        LogUtils.d('[FG] candidate #${i + 1} results=${results.length}');
        if (results.isNotEmpty) {
          final loc = results.first;
          final entity = GeoPointEntity(
            latitude: (loc.latitude),
            longitude: (loc.longitude),
          );
          _forwardCache[key] = entity;
          LogUtils.d(
              '[FG] success lat=${entity.latitude} lon=${entity.longitude} from "$cand"');
          return entity;
        }
      } catch (e) {
        LogUtils.d('[FG] candidate #${i + 1} error: $e');
      }
    }

    final fb = GeoPointEntity(latitude: _defaultLat, longitude: _defaultLon);
    _forwardCache[key] = fb;
    LogUtils.d(
        '[FG] no result for "$q" -> fallback lat=${fb.latitude} lon=${fb.longitude}');
    return fb;
  }

  bool _hasVietnam(String q) {
    final lower = q.toLowerCase();
    return lower.contains('việt nam') ||
        lower.contains('viet nam') ||
        lower.contains('vietnam') ||
        RegExp(r'(^|[\s,])vn($|[\s,])').hasMatch(lower);
  }

  GeoPointEntity? _tryParseLatLon(String s) {
    final cleaned = s.replaceAll(';', ' ').replaceAll(',', ' ');
    final parts =
        cleaned.split(RegExp(r'\s+')).where((e) => e.isNotEmpty).toList();
    if (parts.length == 2) {
      final lat = double.tryParse(parts[0]);
      final lon = double.tryParse(parts[1]);
      if (lat != null &&
          lon != null &&
          lat >= -90 &&
          lat <= 90 &&
          lon >= -180 &&
          lon <= 180) {
        return GeoPointEntity(latitude: lat, longitude: lon);
      }
    }
    return null;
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
}
