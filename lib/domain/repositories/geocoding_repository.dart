import 'package:glasses/domain/entities/geo_point_entity.dart';

abstract class GeocodingRepository {
  Future<GeoPointEntity?> forwardGeocode(String addressText);
}
