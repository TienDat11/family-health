import 'package:glasses/core/usecase.dart';
import 'package:glasses/domain/entities/technician_complain_entity.dart';
import 'package:glasses/domain/repositories/technician_complain_repository.dart';

class GetTechnicianComplainsUseCase
    extends UseCase<List<TechnicianComplainEntity>> {
  final TechnicianComplainRepository repository;

  GetTechnicianComplainsUseCase({required this.repository});
  String? _search;
  DateTime? _dateRequest;
  String? _responseStatus;

  void setSearch(String? search) {
    _search = search;
  }

  void setFilters({
    DateTime? dateRequest,
    String? responseStatus,
  }) {
    _dateRequest = dateRequest;
    _responseStatus = responseStatus;
  }

  @override
  Future<List<TechnicianComplainEntity>> exec() async {
    return await repository.getTechnicianComplains(
      _search,
      dateRequest: _dateRequest,
      responseStatus: _responseStatus,
    );
  }
}
