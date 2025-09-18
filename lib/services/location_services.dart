import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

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

  String? _address;
  Position? _lastPosition;

  Position? get lastPosition => _lastPosition;
  String? getAddress() => _address;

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
