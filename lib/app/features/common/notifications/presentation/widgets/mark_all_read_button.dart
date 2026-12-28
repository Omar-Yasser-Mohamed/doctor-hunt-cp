import 'package:doctor_hunt/app/core/theme/app_text_styles.dart';
import 'package:doctor_hunt/app/features/common/notifications/presentation/controller/notifications_bloc/notifications_bloc.dart';
import 'package:doctor_hunt/generated/translations.g.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class MarkAllReadButton extends StatelessWidget {
  const MarkAllReadButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotificationsBloc, NotificationsState>(
      buildWhen: (previous, current) =>
          previous.unreadCount != current.unreadCount,
      builder: (context, state) {
        if (state.unreadCount == 0) {
          return const SizedBox.shrink();
        }

        return Padding(
          padding: EdgeInsetsDirectional.only(end: 12.w),
          child: TextButton(
            onPressed: () {
              context.read<NotificationsBloc>().add(
                const MarkAllNotificationsAsReadEvent(),
              );
            },
            child: Text(
              t.markAllAsRead,
              style: context.medium12Primary,
            ),
          ),
        );
      },
    );
  }
}
