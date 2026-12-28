part of 'notifications_bloc.dart';

sealed class NotificationsEvent extends Equatable {
  const NotificationsEvent();

  @override
  List<Object?> get props => [];
}

class LoadNotificationsEvent extends NotificationsEvent {
  const LoadNotificationsEvent({this.refresh = false});

  final bool refresh;

  @override
  List<Object?> get props => [refresh];
}

class LoadMoreNotificationsEvent extends NotificationsEvent {
  const LoadMoreNotificationsEvent();
}

class StartNotificationsRealtimeEvent extends NotificationsEvent {
  const StartNotificationsRealtimeEvent();
}

class StopNotificationsRealtimeEvent extends NotificationsEvent {
  const StopNotificationsRealtimeEvent();
}

class NotificationReceivedEvent extends NotificationsEvent {
  const NotificationReceivedEvent(this.notification);

  final AppNotificationModel notification;

  @override
  List<Object?> get props => [notification];
}

class NotificationUpdatedEvent extends NotificationsEvent {
  const NotificationUpdatedEvent(this.notification);

  final AppNotificationModel notification;

  @override
  List<Object?> get props => [notification];
}

class MarkNotificationAsReadEvent extends NotificationsEvent {
  const MarkNotificationAsReadEvent(this.notificationId);

  final String notificationId;

  @override
  List<Object?> get props => [notificationId];
}

class MarkAllNotificationsAsReadEvent extends NotificationsEvent {
  const MarkAllNotificationsAsReadEvent();
}

class ResetNotificationsEvent extends NotificationsEvent {
  const ResetNotificationsEvent();
}
