import 'package:glasses/domain/entities/service_list_entity.dart';

class PackageUtils {
  static List<ServiceListRowEntity> parseServiceRowList({
    required List<ServiceListEntity> entities,
  }) {
    if (entities.isEmpty) return [];
    List<ServiceListRowEntity> results = [];

    for (int idx = 0; idx < (entities.length ~/ 2); idx++) {
      results.add(ServiceListRowEntity(
        type: ServiceListType.half,
        first: entities[2 * idx],
        second: entities[2 * idx + 1],
      ));
    }

    if (entities.length % 2 != 0) {
      results.add(ServiceListRowEntity(
        type: ServiceListType.full,
        first: entities[entities.length - 1],
      ));
    }

    return results;
  }
}
