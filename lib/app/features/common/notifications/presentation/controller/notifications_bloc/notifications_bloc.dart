import 'package:doctor_hunt/app/core/error/failure.dart';
import 'package:doctor_hunt/app/features/common/notifications/data/models/app_notification_model.dart';
import 'package:doctor_hunt/app/features/common/notifications/data/repos/notifications_repo.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

part 'notifications_event.dart';
part 'notifications_state.dart';

@lazySingleton
class NotificationsBloc extends Bloc<NotificationsEvent, NotificationsState> {
  NotificationsBloc(this._repo) : super(const NotificationsState()) {
    on<LoadNotificationsEvent>(_onLoadNotifications);
    on<LoadMoreNotificationsEvent>(_onLoadMoreNotifications);
    on<StartNotificationsRealtimeEvent>(_onStartRealtime);
    on<StopNotificationsRealtimeEvent>(_onStopRealtime);
    on<NotificationReceivedEvent>(_onNotificationReceived);
    on<NotificationUpdatedEvent>(_onNotificationUpdated);
    on<MarkNotificationAsReadEvent>(_onMarkAsRead);
    on<MarkAllNotificationsAsReadEvent>(_onMarkAllAsRead);
    on<ResetNotificationsEvent>(_onReset);
  }

  static const int _pageSize = 20;

  final NotificationsRepo _repo;

  Future<void> _onLoadNotifications(
    LoadNotificationsEvent event,
    Emitter<NotificationsState> emit,
  ) async {
    emit(
      state.copyWith(
        status: NotificationsStatus.loading,
        clearFailure: true,
      ),
    );

    final listResult = await _repo.getNotifications(
      page: 1,
      limit: _pageSize,
    );
    final unreadResult = await _repo.getUnreadCount();

    listResult.fold(
      (failure) => emit(
        state.copyWith(
          status: NotificationsStatus.failure,
          failure: failure,
        ),
      ),
      (items) {
        final deduped = _dedupeAndSort(items);
        final unreadCount = unreadResult.fold(
          (_) => _countUnread(deduped),
          (count) => count,
        );

        emit(
          state.copyWith(
            status: NotificationsStatus.loaded,
            notifications: deduped,
            unreadCount: unreadCount,
            currentPage: 1,
            hasReachedMax: items.length < _pageSize,
            isLoadingMore: false,
            clearFailure: true,
          ),
        );
      },
    );
  }

  Future<void> _onLoadMoreNotifications(
    LoadMoreNotificationsEvent event,
    Emitter<NotificationsState> emit,
  ) async {
    if (state.isLoadingMore ||
        state.hasReachedMax ||
        state.status != NotificationsStatus.loaded) {
      return;
    }

    emit(state.copyWith(isLoadingMore: true, clearFailure: true));

    final nextPage = state.currentPage + 1;
    final result = await _repo.getNotifications(
      page: nextPage,
      limit: _pageSize,
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          isLoadingMore: false,
          failure: failure,
        ),
      ),
      (items) {
        final merged = _dedupeAndSort([...state.notifications, ...items]);
        emit(
          state.copyWith(
            notifications: merged,
            currentPage: nextPage,
            hasReachedMax: items.length < _pageSize,
            isLoadingMore: false,
            clearFailure: true,
          ),
        );
      },
    );
  }

  void _onStartRealtime(
    StartNotificationsRealtimeEvent event,
    Emitter<NotificationsState> emit,
  ) {
    _repo.subscribeToNotifications(
      onInsert: (notification) {
        if (!isClosed) {
          add(NotificationReceivedEvent(notification));
        }
      },
      onUpdate: (notification) {
        if (!isClosed) {
          add(NotificationUpdatedEvent(notification));
        }
      },
    );
  }

  Future<void> _onStopRealtime(
    StopNotificationsRealtimeEvent event,
    Emitter<NotificationsState> emit,
  ) async {
    await _repo.unsubscribe();
  }

  void _onNotificationReceived(
    NotificationReceivedEvent event,
    Emitter<NotificationsState> emit,
  ) {
    final existingIndex = state.notifications.indexWhere(
      (n) => n.id == event.notification.id,
    );
    if (existingIndex != -1) {
      return;
    }

    final updatedList = _dedupeAndSort([
      event.notification,
      ...state.notifications,
    ]);
    final newUnreadCount = event.notification.isRead
        ? state.unreadCount
        : state.unreadCount + 1;

    emit(
      state.copyWith(
        status: state.status == NotificationsStatus.initial
            ? NotificationsStatus.loaded
            : state.status,
        notifications: updatedList,
        unreadCount: newUnreadCount,
        clearFailure: true,
      ),
    );
  }

  void _onNotificationUpdated(
    NotificationUpdatedEvent event,
    Emitter<NotificationsState> emit,
  ) {
    final index = state.notifications.indexWhere(
      (n) => n.id == event.notification.id,
    );
    if (index == -1) {
      return;
    }

    final previous = state.notifications[index];
    final updatedList = List<AppNotificationModel>.from(state.notifications);
    updatedList[index] = event.notification;

    var unreadCount = state.unreadCount;
    if (!previous.isRead && event.notification.isRead && unreadCount > 0) {
      unreadCount--;
    } else if (previous.isRead && !event.notification.isRead) {
      unreadCount++;
    }

    emit(
      state.copyWith(
        notifications: updatedList,
        unreadCount: unreadCount,
      ),
    );
  }

  Future<void> _onMarkAsRead(
    MarkNotificationAsReadEvent event,
    Emitter<NotificationsState> emit,
  ) async {
    final index = state.notifications.indexWhere(
      (n) => n.id == event.notificationId,
    );
    if (index == -1) {
      return;
    }

    final target = state.notifications[index];
    if (target.isRead) {
      return;
    }

    final result = await _repo.markAsRead(event.notificationId);

    result.fold(
      (failure) => emit(state.copyWith(failure: failure)),
      (_) {
        final updatedList = List<AppNotificationModel>.from(
          state.notifications,
        );
        updatedList[index] = target.copyWith(
          isRead: true,
          readAt: DateTime.now(),
        );
        final nextUnread = state.unreadCount > 0 ? state.unreadCount - 1 : 0;

        emit(
          state.copyWith(
            notifications: updatedList,
            unreadCount: nextUnread,
            clearFailure: true,
          ),
        );
      },
    );
  }

  Future<void> _onMarkAllAsRead(
    MarkAllNotificationsAsReadEvent event,
    Emitter<NotificationsState> emit,
  ) async {
    if (state.unreadCount == 0 && state.notifications.every((n) => n.isRead)) {
      return;
    }

    final result = await _repo.markAllAsRead();

    result.fold(
      (failure) => emit(state.copyWith(failure: failure)),
      (_) {
        final now = DateTime.now();
        final updatedList = state.notifications
            .map((n) => n.isRead ? n : n.copyWith(isRead: true, readAt: now))
            .toList();

        emit(
          state.copyWith(
            notifications: updatedList,
            unreadCount: 0,
            clearFailure: true,
          ),
        );
      },
    );
  }

  Future<void> _onReset(
    ResetNotificationsEvent event,
    Emitter<NotificationsState> emit,
  ) async {
    await _repo.unsubscribe();
    emit(const NotificationsState());
  }

  List<AppNotificationModel> _dedupeAndSort(List<AppNotificationModel> items) {
    final map = <String, AppNotificationModel>{};
    for (final item in items) {
      if (item.id.isEmpty) continue;
      map[item.id] = item;
    }
    final list = map.values.toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return list;
  }

  int _countUnread(List<AppNotificationModel> items) {
    return items.where((n) => !n.isRead).length;
  }

  @override
  Future<void> close() async {
    await _repo.unsubscribe();
    return super.close();
  }
}
