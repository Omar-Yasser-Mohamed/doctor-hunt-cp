part of 'notification_preferences_bloc.dart';

sealed class NotificationPreferencesEvent extends Equatable {
  const NotificationPreferencesEvent();

  @override
  List<Object?> get props => [];
}

final class LoadNotificationPreferencesEvent
    extends NotificationPreferencesEvent {
  const LoadNotificationPreferencesEvent();
}

final class SyncNotificationPreferencesOnResumeEvent
    extends NotificationPreferencesEvent {
  const SyncNotificationPreferencesOnResumeEvent();
}

final class ToggleNotificationsEvent extends NotificationPreferencesEvent {
  const ToggleNotificationsEvent(this.enabled);

  final bool enabled;

  @override
  List<Object?> get props => [enabled];
}
