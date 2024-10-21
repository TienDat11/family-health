import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/data/requests/service_params.dart';
import 'package:glasses/domain/entities/banner_entity.dart';
import 'package:glasses/domain/entities/service_list_entity.dart';
import 'package:glasses/domain/usecases/banner_usecases.dart';
import 'package:glasses/domain/usecases/profile_usecases.dart';
import 'package:glasses/domain/usecases/service_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends BaseBloc<HomeEvent, HomeState> {
  final FetchAllBannerUseCase fetchAllBanners;
  final ProfileGetUseCase fetchProfile;
  final FetchServiceListUseCase fetchPackages;
  HomeBloc({
    required this.fetchAllBanners,
    required this.fetchProfile,
    required this.fetchPackages,
  }) : super(InitialState()) {
    on<OnInitialize>(_onInitialize);
  }

  Future<void> _onInitialize(
    OnInitialize event,
    Emitter<HomeState> emit,
  ) async {
    LogUtils.methodIn();

    try {
      fetchPackages.setParams(ServiceParams(page: 1, limited: 5));
      UserModel profile = await fetchProfile.exec();
      List<ServiceListEntity> packageEntities = await fetchPackages.exec();
      LogUtils.d("profile: ${profile.toString()}");
      emit(state.copyWith(
        banners: [],
        packages: parseServiceRowList(entities: packageEntities),
        profile: profile,
        isInitialLoading: false,
      ));
    } on Exception catch (e) {
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }

  List<ServiceListRowEntity> parseServiceRowList({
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
