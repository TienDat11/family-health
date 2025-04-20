import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/expertise_technician_model.dart';
import 'package:glasses/data/models/technician_model.dart';
import 'package:glasses/domain/entities/expertise_technician_entity.dart';
import 'package:glasses/domain/entities/technician_entity.dart';
import 'package:glasses/domain/repositories/expertise_technician_repository.dart';

class GetTechnicianListUseCase extends UseCase<List<TechnicianEntity>> {
  final ExpertiseTechnicianRepository repository;

  GetTechnicianListUseCase({required this.repository});

  @override
  Future<List<TechnicianEntity>> exec() async {
    final response = await repository.fetchExpertiseTechnicians();
    return response.items
        .map((e) => e.technician.toListEntity(expertiseId: e.id))
        .toList();
  }
}

class FetchTechnicianListUseCase extends UseCase<List<TechnicianEntity>> {
  final ExpertiseTechnicianRepository repository;

  FetchTechnicianListUseCase({required this.repository});

  @override
  Future<List<TechnicianEntity>> exec() async {
    final response = await repository.fetchExpertiseTechnicians();
    return response.items
        .map((e) => e.technician.toListEntity(expertiseId: e.id))
        .toList();
  }
}

class FetchTechnicianUseCase
    extends UseCaseParams<ExpertiseTechnicianModel, String> {
  final ExpertiseTechnicianRepository repository;

  FetchTechnicianUseCase({
    required this.repository,
  });

  late String id;

  @override
  Future<ExpertiseTechnicianModel> exec() {
    return repository.fetchTechnician(id);
  }

  @override
  void setParams(String params) => id = params;
}

class FetchExpertiseTechnicianListUseCase
    extends UseCase<List<ExpertiseTechnicianEntity>> {
  final ExpertiseTechnicianRepository repository;

  FetchExpertiseTechnicianListUseCase({required this.repository});

  @override
  Future<List<ExpertiseTechnicianEntity>> exec() async {
    final response = await repository.fetchExpertiseTechnicians();
    return response.items.map((e) => e.toEntity()).toList();
  }
}
