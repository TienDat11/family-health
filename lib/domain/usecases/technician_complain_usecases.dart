import 'package:glasses/core/usecase.dart';
import 'package:glasses/domain/entities/technician_complain_entity.dart';
import 'package:glasses/domain/repositories/technician_complain_repository.dart';

class GetTechnicianComplainsUseCase
    extends UseCase<List<TechnicianComplainEntity>> {
  final TechnicianComplainRepository repository;

  GetTechnicianComplainsUseCase({required this.repository});
  String? _search;

  void setSearch(String? search) {
    _search = search;
  }

  @override
  Future<List<TechnicianComplainEntity>> exec() async {
    return await repository.getTechnicianComplains(_search);
  }
}
