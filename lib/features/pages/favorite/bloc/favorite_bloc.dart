import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/usecases/favourites_data_usecases.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/domain/entities/favourites_entity.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'favorite_event.dart';
part 'favorite_state.dart';

class FavoriteBloc extends Bloc<FavoriteEvent, FavoriteState> {
  final FetchFavouriteUserUseCase fetchFavouriteUserUseCase;
  final StorageRepository storageRepository;

  FavoriteBloc({
    required this.fetchFavouriteUserUseCase,
    required this.storageRepository,
  }) : super(FavoriteState(isInitialLoading: true)) {
    on<FetchFavoriteEvent>(_onFetchFavorite);
  }

  Future<void> _onFetchFavorite(FetchFavoriteEvent event, Emitter<FavoriteState> emit) async {
    LogUtils.d('FavoriteBloc: Received FetchFavoriteEvent');
    emit(state.copyWith(isInitialLoading: true, errorMessage: null));
    try {
      final userId = storageRepository.getProfileId();
      LogUtils.d('FavoriteBloc: userId=$userId');
      if (userId == null) throw Exception('User not logged in');
      fetchFavouriteUserUseCase.setParams(userId);
      final List<FavouriteEntity> result = await fetchFavouriteUserUseCase.exec();
      LogUtils.d('FavoriteBloc: result from usecase=$result');
      emit(state.copyWith(isInitialLoading: false, favorites: result));
      LogUtils.d('FavoriteBloc: emitted state with favorites=${result.length}');
    } catch (e) {
      LogUtils.d('FavoriteBloc: error=$e');
      emit(state.copyWith(isInitialLoading: false, errorMessage: e.toString()));
    }
  }
} 