part of 'notification_preferences_bloc.dart';

class NotificationPreferencesState extends Equatable {
  const NotificationPreferencesState({
    this.isEnabled = true,
    this.isUpdating = false,
    this.permissionDeniedCount = 0,
  });

  final bool isEnabled;
  final bool isUpdating;
  final int permissionDeniedCount;

  NotificationPreferencesState copyWith({
    bool? isEnabled,
    bool? isUpdating,
    int? permissionDeniedCount,
  }) {
    return NotificationPreferencesState(
      isEnabled: isEnabled ?? this.isEnabled,
      isUpdating: isUpdating ?? this.isUpdating,
      permissionDeniedCount:
          permissionDeniedCount ?? this.permissionDeniedCount,
    );
  }

  @override
  List<Object?> get props => [
    isEnabled,
    isUpdating,
    permissionDeniedCount,
  ];
}
