part of 'notifications_bloc.dart';

enum NotificationsStatus {
  initial,
  loading,
  loaded,
  failure,
}

class NotificationsState extends Equatable {
  const NotificationsState({
    this.status = NotificationsStatus.initial,
    this.notifications = const [],
    this.unreadCount = 0,
    this.currentPage = 1,
    this.hasReachedMax = false,
    this.isLoadingMore = false,
    this.failure,
  });

  final NotificationsStatus status;
  final List<AppNotificationModel> notifications;
  final int unreadCount;
  final int currentPage;
  final bool hasReachedMax;
  final bool isLoadingMore;
  final Failure? failure;

  NotificationsState copyWith({
    NotificationsStatus? status,
    List<AppNotificationModel>? notifications,
    int? unreadCount,
    int? currentPage,
    bool? hasReachedMax,
    bool? isLoadingMore,
    Failure? failure,
    bool clearFailure = false,
  }) {
    return NotificationsState(
      status: status ?? this.status,
      notifications: notifications ?? this.notifications,
      unreadCount: unreadCount ?? this.unreadCount,
      currentPage: currentPage ?? this.currentPage,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      failure: clearFailure ? null : (failure ?? this.failure),
    );
  }

  @override
  List<Object?> get props => [
    status,
    notifications,
    unreadCount,
    currentPage,
    hasReachedMax,
    isLoadingMore,
    failure,
  ];
}
