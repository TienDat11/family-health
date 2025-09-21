import 'package:dio/dio.dart';
import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/domain/entities/geo_point_entity.dart';
import 'package:glasses/domain/repositories/geocoding_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:geocoding/geocoding.dart' as devgeo;

class GeocodingRepositoryImpl implements GeocodingRepository {
  final ApiClient client;

  GeocodingRepositoryImpl({required this.client});

  @override
  Future<GeoPointEntity?> forwardGeocode(String addressText) async {
    final variants = _buildVariants(addressText);
    for (final v in variants) {
      final hit = await _queryNominatim(v);
      if (hit != null) {
        LogUtils.d(
            'Geocode:Nominatim:ok:addr="$v" lat=${hit.latitude} lon=${hit.longitude}');
        return hit;
      } else {
        LogUtils.d('Geocode:Nominatim:empty:addr="$v"');
      }
    }
    for (final v in variants) {
      try {
        final res = await devgeo.locationFromAddress(v);
        if (res.isNotEmpty) {
          final p = res.first;
          LogUtils.d(
              'Geocode:DeviceFallback:ok:addr="$v" lat=${p.latitude} lon=${p.longitude}');
          return GeoPointEntity(latitude: p.latitude, longitude: p.longitude);
        } else {
          LogUtils.d('Geocode:DeviceFallback:empty:addr="$v"');
        }
      } catch (e) {
        LogUtils.d('Geocode:DeviceFallback:error:addr="$v" err=$e');
      }
    }
    LogUtils.d('Geocode:result:null');
    return null;
  }

  Future<GeoPointEntity?> _queryNominatim(String q) async {
    try {
      final Response resp = await client.get(
        ApiEndpoints.externalGeocodeSearch,
        queryParameters: {
          'q': q,
          'format': 'json',
          'limit': '1',
          'addressdetails': '1',
          'countrycodes': 'vn',
          'accept-language': 'vi',
          'dedupe': '1',
        },
        options: Options(
          headers: {
            'Accept': 'application/json',
            'User-Agent': 'glasses-app/1.0',
          },
        ),
      );
      if (resp.data is List && (resp.data as List).isNotEmpty) {
        final Map first = (resp.data as List).first as Map;
        final lat = double.tryParse(first['lat']?.toString() ?? '');
        final lon = double.tryParse(first['lon']?.toString() ?? '');
        if (lat != null && lon != null) {
          return GeoPointEntity(latitude: lat, longitude: lon);
        }
      }
      return null;
    } catch (e) {
      LogUtils.d('Geocode:Nominatim:error:$e');
      return null;
    }
  }

  List<String> _buildVariants(String raw) {
    final base = raw.trim();
    final vn = _ensureVietnamSuffix(base);
    final stripped = _stripAdminPrefixes(vn);
    final ascii = _removeDiacritics(stripped);
    final compactSpaces = _compact(vn);
    final compactStripped = _compact(stripped);
    final compactAscii = _compact(ascii);
    final uniq = <String>{};
    void add(String s) {
      final t = s.trim();
      if (t.isNotEmpty) uniq.add(t);
    }

    add(base);
    add(vn);
    add(stripped);
    add(ascii);
    add(compactSpaces);
    add(compactStripped);
    add(compactAscii);
    return uniq.toList(growable: false);
  }

  String _ensureVietnamSuffix(String s) {
    final low = s.toLowerCase();
    if (low.contains('việt nam') ||
        low.contains('vietnam') ||
        low.endsWith('vn')) return s;
    return '$s, Việt Nam';
  }

  String _stripAdminPrefixes(String s) {
    final parts = s.split(',').map((e) => e.trim()).toList();
    final cleaned =
        parts.map(_normalizeAdmin).where((e) => e.isNotEmpty).toList();
    return cleaned.join(', ');
  }

  String _normalizeAdmin(String x) {
    var s = x;
    final lower = _removeDiacritics(s).toLowerCase().trim();
    const prefixes = [
      'tinh ',
      'thanh pho ',
      'tp. ',
      'tp ',
      'quan ',
      'huyen ',
      'thi xa ',
      'thi tran ',
      'phuong ',
      'xa ',
      'phuong ',
      'thi tran ',
    ];
    for (final p in prefixes) {
      if (lower.startsWith(p)) {
        final cut = s.substring(p.length);
        s = cut.trim();
        break;
      }
    }
    return s.trim();
  }

  String _removeDiacritics(String str) {
    const src =
        'àáạảãâầấậẩẫăằắặẳẵèéẹẻẽêềếệểễìíịỉĩòóọỏõôồốộổỗơờớợởỡùúụủũưừứựửữỳýỵỷỹđ'
        'ÀÁẠẢÃÂẦẤẬẨẪĂẰẮẶẲẴÈÉẸẺẼÊỀẾỆỂỄÌÍỊỈĨÒÓỌỎÕÔỒỐỘỔỖƠỜỚỢỞỠÙÚỤỦŨƯỪỨỰỬỮỲÝỴỶỸĐ';
    const dst =
        'aaaaaaaaaaaaaaaaaeeeeeeeeeeeiiiiiooooooooooooooooouuuuuuuuuuuyyyyyd'
        'AAAAAAAAAAAAAAAAAEEEEEEEEEEEIIIIIoooooooooooooooooUUUUUUUUUUUYYYYYĐ';
    final map = <String, String>{};
    for (var i = 0; i < src.length; i++) {
      map[src[i]] = dst[i];
    }
    final sb = StringBuffer();
    for (final ch in str.split('')) {
      sb.write(map[ch] ?? ch);
    }
    return sb.toString();
  }

  String _compact(String s) {
    return s.replaceAll(RegExp(r'\s+'), ' ').replaceAll(' ,', ',').trim();
  }
}
