part of 'notification_bloc.dart';

class NotificationState extends BaseBlocState {
  final NotificationsResponse? notifications;

  NotificationState({
    super.isInitialLoading,
    super.isLoading,
    super.errorMessage,
    this.notifications,
  });

  factory NotificationState.initialize() {
    return NotificationState(
      isLoading: false,
      isInitialLoading: true,
      errorMessage: null,
      notifications: null,
    );
  }

  NotificationState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    NotificationsResponse? notifications,
  }) {
    return NotificationState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      notifications: notifications ?? this.notifications,
    );
  }
}
