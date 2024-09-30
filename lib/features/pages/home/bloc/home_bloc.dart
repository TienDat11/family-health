import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/domain/entities/banner_entity.dart';
import 'package:glasses/domain/usecases/banner_usecases.dart';
import 'package:glasses/domain/usecases/profile_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends BaseBloc<HomeEvent, HomeState> {
  final FetchAllBannerUseCase fetchAllBanners;
  final ProfileGetUseCase fetchProfile;
  HomeBloc({
    required this.fetchAllBanners,
    required this.fetchProfile,
  }) : super(InitialState()) {
    on<OnInitialize>(_onInitialize);
  }

  Future<void> _onInitialize(
    OnInitialize event,
    Emitter<HomeState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      // List<BannerEntity> banners = await fetchAllBanners.exec();
      UserModel profile = await fetchProfile.exec();
      LogUtils.d("profile: ${profile.toString()}");
      emit(state.copyWith(
        banners: [],
        profile: profile,
        isInitialLoading: false,
      ));
    } on Exception catch (e) {
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }
}
