import 'package:glasses/domain/entities/user_entity.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/validation_utils.dart';
import 'package:intl/intl.dart';

class StringUtils {
  static String address({String? address, String? w, String? d, String? p}) {
    List<String> addresses = [];
    if (address != null) {
      addresses.add(address);
    }
    if (w != null) {
      addresses.add(w);
    }
    if (d != null) {
      addresses.add(d);
    }
    if (p != null) {
      addresses.add(p);
    }
    return addresses.join(", ");
  }
}

extension StringExtension on String? {
  bool get isValidEmail {
    if (this == null || this!.isEmpty) return false;
    return ValidationUtils.isEmailValid(this!);
  }

  bool get isValidPassword {
    if (this == null || this!.isEmpty) return false;
    return ValidationUtils.isPasswordValid(this!);
  }

  bool get isValidPhoneNumber {
    if (this == null || this!.isEmpty) return false;
    return ValidationUtils.isPhoneValid(this!);
  }

  bool get isNullOrEmpty {
    if (this == null || this!.isEmpty) return true;
    return false;
  }

  int extractNumber() {
    if (this == null) return -1;
    final regex = RegExp(r'\d+');
    final match = regex.firstMatch(this!);
    if (match != null) {
      return int.parse(match.group(0)!);
    }
    return -1;
  }

  String convertStringToAddress() {
    if (isNullOrEmpty) {
      return Constants.kEmpty;
    }
    return "$this, ";
  }

  String? capitalize() {
    if (isNullOrEmpty) return this;
    return this![0].toUpperCase() + this!.substring(1).toLowerCase();
  }

  bool get isValidUsername {
    if (this == null || this!.isEmpty) return false;
    return this!.isValidEmail || this!.isValidPhoneNumber;
  }
}

String buildRangeLabel(int from, int? to) {
  if (to == null) return 'Từ $from khách hàng trở lên';
  return 'Từ $from - $to khách hàng';
}

String buildValueLabel(UserType role, num value) {
  if (role == UserType.collaborator) {
    final isInt = value % 1 == 0;
    return isInt ? '${value.toInt()}%' : '$value%';
  }
  final f = NumberFormat.decimalPattern('vi_VN');
  final intVal = value % 1 == 0 ? value.toInt() : value;
  return '${f.format(intVal)} VNĐ';
}

double? parseDistanceKm(String? distanceString) {
  if (distanceString == null) return null;
  final s = distanceString.trim();
  if (s.isEmpty || s == 'Không xác định') return null;
  final m = RegExp(r'^\s*([0-9]+(?:[.,][0-9]+)?)').firstMatch(s);
  if (m == null) return null;
  final raw = m.group(1)!.replaceAll(',', '.');
  return double.tryParse(raw);
}

String? extractDistanceString(dynamic e) {
  try {
    if (e.distanceString is String) return e.distanceString as String;
    final tech = (e.technician);
    if (tech != null && tech.distanceString is String) {
      return tech.distanceString as String;
    }
  } catch (_) {}
  return null;
}

extension MinutesLabelX on String {
  String withMinutesSuffix([String suffix = 'phút']) {
    final s = trim();
    if (s.isEmpty) return s;

    final lower = s.toLowerCase();
    if (lower.contains('phút') || lower.endsWith('p') || lower.contains('min')) {
      return this;
    }

    final n = int.tryParse(s);
    if (n != null) return '$n $suffix';

    final m = RegExp(r'\b(\d{1,3})\b').firstMatch(s);
    if (m != null) {
      return s.replaceFirst(m.group(0)!, '${m.group(1)} $suffix');
    }
    return this;
  }
}

String buildClientLabelFromCode(UserEntity? client) {
  if (client == null) return 'Khách';
  final g = (client.gender ?? '').trim().toLowerCase();
  final gender = g == 'male'
      ? 'Khách nam'
      : g == 'female'
      ? 'Khách nữ'
      : 'Khách';
  final code = (client.countryCode ?? '').trim();
  if (code.isEmpty) return gender;
  return '$gender, $code';
}
