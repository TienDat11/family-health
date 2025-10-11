part of 'notification_bloc.dart';

class NotificationState extends BaseBlocState {
  final List<NotificationModel> notifications;
  final int total;
  final int limit;
  final int offset;
  final bool hasMore;
  final bool isRefreshing;

  NotificationState({
    super.isInitialLoading,
    super.isLoading,
    super.errorMessage,
    this.notifications = const [],
    this.total = 0,
    this.limit = NotificationBloc.defaultPageSize,
    this.offset = 0,
    this.hasMore = false,
    this.isRefreshing = false,
  });

  factory NotificationState.initialize() {
    return NotificationState(
      isInitialLoading: true,
      isLoading: false,
      errorMessage: null,
      notifications: const [],
      total: 0,
      limit: NotificationBloc.defaultPageSize,
      offset: 0,
      hasMore: false,
      isRefreshing: false,
    );
  }

  NotificationState copyWith({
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
    return NotificationState(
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
