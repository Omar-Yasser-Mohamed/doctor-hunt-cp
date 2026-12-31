import 'package:doctor_hunt/app/core/shared/services/fcm_service.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

part 'notification_preferences_event.dart';
part 'notification_preferences_state.dart';

@lazySingleton
class NotificationPreferencesBloc
    extends Bloc<NotificationPreferencesEvent, NotificationPreferencesState> {
  NotificationPreferencesBloc(this._fcmService)
    : super(
        NotificationPreferencesState(
          isEnabled: _fcmService.getNotificationsPreference(),
        ),
      ) {
    on<LoadNotificationPreferencesEvent>(_onLoad);
    on<SyncNotificationPreferencesOnResumeEvent>(_onSyncOnResume);
    on<ToggleNotificationsEvent>(_onToggle);
  }

  final FcmService _fcmService;

  Future<void> _onLoad(
    LoadNotificationPreferencesEvent event,
    Emitter<NotificationPreferencesState> emit,
  ) async {
    final effectiveEnabled = await _fcmService
        .areNotificationsEffectivelyEnabled();
    if (effectiveEnabled != state.isEnabled) {
      emit(state.copyWith(isEnabled: effectiveEnabled));
    }
  }

  Future<void> _onSyncOnResume(
    SyncNotificationPreferencesOnResumeEvent event,
    Emitter<NotificationPreferencesState> emit,
  ) async {
    final previous = state.isEnabled;
    final effectiveEnabled = await _fcmService
        .areNotificationsEffectivelyEnabled();

    if (effectiveEnabled != state.isEnabled) {
      emit(state.copyWith(isEnabled: effectiveEnabled));
    }

    if (!effectiveEnabled && previous) {
      await _fcmService.deactivateCurrentDevice();
    } else if (effectiveEnabled && !previous) {
      await _fcmService.registerCurrentDeviceIfPermitted();
    }
  }

  Future<void> _onToggle(
    ToggleNotificationsEvent event,
    Emitter<NotificationPreferencesState> emit,
  ) async {
    if (state.isUpdating) return;

    emit(
      state.copyWith(
        isEnabled: event.enabled,
        isUpdating: true,
      ),
    );

    final result = await _fcmService.setNotificationsEnabled(event.enabled);

    final denied = event.enabled && !result;
    emit(
      state.copyWith(
        isEnabled: result,
        isUpdating: false,
        permissionDeniedCount: denied
            ? state.permissionDeniedCount + 1
            : state.permissionDeniedCount,
      ),
    );
  }
}
