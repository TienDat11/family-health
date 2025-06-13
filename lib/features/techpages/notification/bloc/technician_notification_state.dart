part of 'technician_notification_bloc.dart';

class TechnicianNotificationState extends BaseBlocState {
  final NotificationsResponse? notifications;

  TechnicianNotificationState({
    super.isInitialLoading,
    super.isLoading,
    super.errorMessage,
    this.notifications,
  });

  factory TechnicianNotificationState.initialize() {
    return TechnicianNotificationState(
      isLoading: false,
      isInitialLoading: true,
      errorMessage: null,
      notifications: null,
    );
  }

  TechnicianNotificationState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    NotificationsResponse? notifications,
  }) {
    return TechnicianNotificationState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      notifications: notifications ?? this.notifications,
    );
  }
} 