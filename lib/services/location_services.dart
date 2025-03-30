import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class LocationServices {
  // 🔹 Singleton instance
  static final LocationServices _instance = LocationServices._internal();

  // 🔹 Private constructor
  LocationServices._internal();

  // 🔹 Factory constructor để đảm bảo chỉ có 1 instance duy nhất
  factory LocationServices() => _instance;

  String? _address;

  Future<bool> requestLocationPermission() async {
    bool hasEnabled = await Geolocator.isLocationServiceEnabled();
    if (!hasEnabled) {
      return false;
    }

    // Kiểm tra quyền hiện tại
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return false; // Người dùng từ chối quyền
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return false; // Người dùng từ chối quyền vĩnh viễn
    }

    return true;
  }

  Future<void> getCurrentLocation() async {
    // Kiểm tra dịch vụ có bật không
    bool enabled = await Geolocator.isLocationServiceEnabled();
    if (!enabled) {
      return null;
    }

    // Kiểm tra quyền
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return null;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return null;
    }

    // Lấy vị trí hiện tại
    Position position = await Geolocator.getCurrentPosition();

    _address = await getAddressFromPosition(position);
  }

  Future<String?> getAddressFromPosition(Position position) async {
    LogUtils.methodIn(message: "position: $position");
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );
      LogUtils.methodIn(message: "placemarks: ${placemarks.length}");
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks.first;
        return "${place.street}, ${place.locality}, ${place.country}";
      }
    } catch (e) {
      LogUtils.e(e.toString());
    }
    return null;
  }

  String? getAddress() {
    return _address;
  }
}
