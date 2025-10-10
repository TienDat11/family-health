part of 'technician_notification_bloc.dart';

class TechnicianNotificationState extends BaseBlocState {
  final List<NotificationModel> notifications;
  final int total;
  final int limit;
  final int offset;
  final bool hasMore;
  final bool isRefreshing;

  TechnicianNotificationState({
    super.isInitialLoading,
    super.isLoading,
    super.errorMessage,
    this.notifications = const [],
    this.total = 0,
    this.limit = TechnicianNotificationBloc.defaultPageSize,
    this.offset = 0,
    this.hasMore = false,
    this.isRefreshing = false,
  });

  factory TechnicianNotificationState.initialize() {
    return TechnicianNotificationState(
      isInitialLoading: true,
      isLoading: false,
      errorMessage: null,
      notifications: const [],
      total: 0,
      limit: TechnicianNotificationBloc.defaultPageSize,
      offset: 0,
      hasMore: false,
      isRefreshing: false,
    );
  }

  TechnicianNotificationState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    bool resetError = false,
    List<NotificationModel>? notifications,
    int? total,
    int? limit,
    int? offset,
    bool? hasMore,
    bool? isRefreshing,
  }) {
    return TechnicianNotificationState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: resetError ? null : (errorMessage ?? this.errorMessage),
      notifications: notifications ?? this.notifications,
      total: total ?? this.total,
      limit: limit ?? this.limit,
      offset: offset ?? this.offset,
      hasMore: hasMore ?? this.hasMore,
      isRefreshing: isRefreshing ?? this.isRefreshing,
    );
  }
}
