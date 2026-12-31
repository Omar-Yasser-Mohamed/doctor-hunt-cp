import 'package:doctor_hunt/app/core/di/injectable.dart';
import 'package:doctor_hunt/app/core/shared/controllers/notification_preferences_bloc/notification_preferences_bloc.dart';
import 'package:doctor_hunt/app/core/theme/app_colors.dart';
import 'package:doctor_hunt/app/core/utils/app_toasts.dart';
import 'package:doctor_hunt/generated/translations.g.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class NotificationsSwitch extends StatefulWidget {
  const NotificationsSwitch({super.key});

  @override
  State<NotificationsSwitch> createState() => _NotificationsSwitchState();
}

class _NotificationsSwitchState extends State<NotificationsSwitch>
    with WidgetsBindingObserver {
  late final NotificationPreferencesBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = getIt<NotificationPreferencesBloc>()
      ..add(const LoadNotificationPreferencesEvent());
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _bloc.add(const SyncNotificationPreferencesOnResumeEvent());
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _bloc,
      child:
          BlocConsumer<
            NotificationPreferencesBloc,
            NotificationPreferencesState
          >(
            listenWhen: (previous, current) =>
                current.permissionDeniedCount > previous.permissionDeniedCount,
            listener: (context, state) {
              AppToasts.showWarning(context, t.notificationPermissionDenied);
            },
            builder: (context, state) {
              return SizedBox(
                height: 24,
                width: 44,
                child: Switch(
                  value: state.isEnabled,
                  onChanged: state.isUpdating
                      ? null
                      : (value) => _bloc.add(ToggleNotificationsEvent(value)),
                  thumbColor: const WidgetStatePropertyAll(AppColors.white),
                  activeTrackColor: AppColors.primary,
                  inactiveTrackColor: AppColors.gray1,
                  trackOutlineColor: WidgetStatePropertyAll(
                    state.isEnabled ? AppColors.primary : AppColors.gray1,
                  ),
                  trackOutlineWidth: const WidgetStatePropertyAll(2),
                  padding: EdgeInsets.zero,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              );
            },
          ),
    );
  }
}
