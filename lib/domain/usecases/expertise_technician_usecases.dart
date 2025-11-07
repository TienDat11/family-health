import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/expertise_technician_distance_model.dart';
import 'package:glasses/data/models/expertise_technician_model.dart';
import 'package:glasses/data/models/technician_model.dart';
import 'package:glasses/domain/entities/expertise_technician_entity.dart';
import 'package:glasses/domain/entities/technician_entity.dart';
import 'package:glasses/domain/entities/expertise_technician_distance_entity.dart';
import 'package:glasses/domain/repositories/expertise_technician_repository.dart';

class GetTechnicianListUseCase extends UseCase<List<TechnicianEntity>> {
  final ExpertiseTechnicianRepository repository;

  GetTechnicianListUseCase({required this.repository});

  @override
  Future<List<TechnicianEntity>> exec() async {
    final response = await repository.fetchExpertiseTechnicians();
    return response.items
        .map((e) {
          final model = e.technician?.model;
          return model is TechnicianEntity
              ? model
              : model?.toListEntity(expertiseId: e.id);
        })
        .whereType<TechnicianEntity>()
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
        .map((e) {
          final model = e.technician?.model;
          return model is TechnicianEntity
              ? model
              : model?.toListEntity(expertiseId: e.id);
        })
        .whereType<TechnicianEntity>()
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
    return response.items
        .map((e) => e.toEntity())
        .whereType<ExpertiseTechnicianEntity>()
        .toList();
  }
}

class GetTechnicianListWithDistanceUseCase
    extends UseCase<List<ExpertiseTechnicianDistanceEntity>> {
  final ExpertiseTechnicianRepository repository;

  GetTechnicianListWithDistanceUseCase({
    required this.repository,
  });

  @override
  Future<List<ExpertiseTechnicianDistanceEntity>> exec({
    double? currentLat,
    double? currentLon,
    String? search,
  }) async {
    final response = await repository.fetchExpertiseTechniciansWithDistance(
      currentLat: currentLat,
      currentLon: currentLon,
      search: search,
    );
    return response.data.map((e) => e.toEntity()).toList();
  }
}
