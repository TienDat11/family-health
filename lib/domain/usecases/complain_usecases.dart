import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/requests/create_complain_params.dart';
import 'package:glasses/domain/entities/technician_complain_entity.dart';
import 'package:glasses/domain/repositories/complain_repository.dart';
import 'package:glasses/domain/entities/complain_detail_entity.dart';

class CreateComplainUseCase extends UseCase<void> {
  final ComplainRepository repository;

  CreateComplainUseCase({required this.repository});

  @override
  Future<void> exec() async {
    if (params == null) {
      throw ArgumentError('Params must be set before executing');
    }
    return await repository.createComplain(params: params!);
  }

  CreateComplainParams? params;

  void setParams(CreateComplainParams params) {
    this.params = params;
  }
}

class GetOrderComplainsUseCase extends UseCase<List<TechnicianComplainEntity>> {
  final ComplainRepository repository;

  GetOrderComplainsUseCase({required this.repository});

  String? _search;

  void setSearch(String? search) {
    _search = search;
  }

  @override
  Future<List<TechnicianComplainEntity>> exec() async {
    return await repository.getOrderComplains(_search);
  }
}

class GetDetailComplainUseCase extends UseCase<ComplainDetailEntity> {
  final ComplainRepository repository;
  String? _complainId;

  GetDetailComplainUseCase({required this.repository});

  void setParams(String complainId) {
    _complainId = complainId;
  }

  @override
  Future<ComplainDetailEntity> exec() async {
    if (_complainId == null) throw Exception('complainId is required');
    return await repository.getDetailComplain(complainId: _complainId!);
  }
}
