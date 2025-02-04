import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/models/combo_model.dart';
import 'package:glasses/data/models/package_model.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/data/requests/service_params.dart';
import 'package:glasses/domain/entities/accumulate_entity.dart';
import 'package:glasses/domain/entities/banner_entity.dart';
import 'package:glasses/domain/entities/combo_list_entity.dart';
import 'package:glasses/domain/entities/service_list_entity.dart';
import 'package:glasses/domain/entities/technician_entity.dart';
import 'package:glasses/domain/usecases/accumulate_usecases.dart';
import 'package:glasses/domain/usecases/banner_usecases.dart';
import 'package:glasses/domain/usecases/expertise_technician_usecases.dart';
import 'package:glasses/domain/usecases/profile_usecases.dart';
import 'package:glasses/domain/usecases/service_usecases.dart';
import 'package:glasses/domain/utils/package_utils.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends BaseBloc<HomeEvent, HomeState> {
  final FetchAllBannerUseCase fetchAllBanners;
  final ProfileGetUseCase fetchProfile;
  final FetchServiceListUseCase fetchPackages;
  final FetchComboListUseCase fetchCombos;
  final GetTechnicianListUseCase fetchTechnicians;
  final GetReferralCodeUseCase fetchReferralCode;

  HomeBloc({
    required this.fetchAllBanners,
    required this.fetchProfile,
    required this.fetchPackages,
    required this.fetchCombos,
    required this.fetchTechnicians,
    required this.fetchReferralCode,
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
      fetchCombos.setParams(ServiceParams(page: 1, limited: 3));
      UserModel profile = await fetchProfile.exec();

      fetchReferralCode.setParams(profile.id);
      final accumulate = await fetchReferralCode.exec();

      List<BannerEntity> banners = await fetchAllBanners.exec();

      final packageResponse = await fetchPackages.exec();
      List<ServiceListEntity> packageEntities = packageResponse.items.map((e) {
        return e.toListEntity();
      }).toList();

      final comboResponse = await fetchCombos.exec();
      List<ComboListEntity> combos = comboResponse.items.map((e) {
        return e.toListEntity();
      }).toList();

      List<TechnicianEntity> technicians = await fetchTechnicians.exec();

      emit(state.copyWith(
        banners: banners,
        packages: PackageUtils.parseServiceRowList(entities: packageEntities),
        combos: combos,
        profile: profile,
        accumulate: accumulate,
        technicians: technicians,
        isInitialLoading: false,
      ));
    } on Exception catch (e) {
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }
}
