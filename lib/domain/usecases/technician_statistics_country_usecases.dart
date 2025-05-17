import 'package:glasses/core/usecase.dart';
import 'package:glasses/domain/entities/technician_statistics_country_entity.dart';
import 'package:glasses/domain/repositories/technician_statistics_repository.dart';

class TechnicianStatisticsCountryUsecases extends UseCaseParams<List<TechnicianStatisticsCountryEntity>, String> {
  final TechnicianStatisticsRepository repository;
  String? _params;

  TechnicianStatisticsCountryUsecases({required this.repository});

  @override
  Future<List<TechnicianStatisticsCountryEntity>> exec() async {
    if (_params == null) {
      throw Exception('Params not set');
    }
    List<TechnicianStatisticsCountryEntity> data =
    await repository.getCountryStatistics(_params!);
    return data;
  }

  @override
  void setParams(String params) {
    _params = params;
  }
}