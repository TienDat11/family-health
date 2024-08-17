part of 'user_type_bloc.dart';

class UserTypeState extends BaseBlocState {
  final UserType type;

  UserTypeState({
    required this.type,
    super.isInitialLoading,
    super.errorMessage,
  });

  factory UserTypeState.initialize() {
    return UserTypeState(
      type: UserType.client,
    );
  }

  UserTypeState load() {
    return copyWith(isInitialLoading: true);
  }

  UserTypeState unload() {
    return copyWith(isInitialLoading: false);
  }

  UserTypeState copyWith({
    UserType? type,
    bool? isInitialLoading,
    String? errorMessage,
  }) {
    return UserTypeState(
      type: type ?? this.type,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
