import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/technician_model.dart';
import 'package:glasses/domain/entities/technician_entity.dart';
import 'package:glasses/domain/repositories/expertise_technician_repository.dart';

class GetTechnicianListUseCase extends UseCase<List<TechnicianEntity>> {
  final ExpertiseTechnicianRepository repository;

  GetTechnicianListUseCase({required this.repository});

  @override
  Future<List<TechnicianEntity>> exec() async {
    final response = await repository.fetchExpertiseTechnicians();
    return response.items.map((e) => e.technician.toListEntity()).toList();
  }
}
