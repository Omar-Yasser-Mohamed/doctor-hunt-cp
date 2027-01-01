import 'package:doctor_hunt/app/core/di/injectable.dart';
import 'package:doctor_hunt/app/core/extensions/sized_box_extentions.dart';
import 'package:doctor_hunt/app/core/shared/notifications/notification_router.dart';
import 'package:doctor_hunt/app/core/shared/notifications/notification_type.dart';
import 'package:doctor_hunt/app/core/theme/app_colors.dart';
import 'package:doctor_hunt/app/core/theme/app_text_styles.dart';
import 'package:doctor_hunt/app/features/common/notifications/data/models/app_notification_model.dart';
import 'package:doctor_hunt/app/features/common/notifications/presentation/controller/notifications_bloc/notifications_bloc.dart';
import 'package:doctor_hunt/generated/translations.g.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:material_ui/material_ui.dart';

class NotificationCard extends StatelessWidget {
  const NotificationCard({
    super.key,
    required this.notification,
  });

  final AppNotificationModel notification;

  @override
  Widget build(BuildContext context) {
    final isUnread = !notification.isRead;
    final visual = _resolveVisual(notification.type);
    final locale = TranslationProvider.of(context).locale;
    final displayTitle = notification.localizedTitle(locale);
    final displayBody = notification.localizedBody(locale);

    return Slidable(
      key: ValueKey(notification.id),
      enabled: isUnread,
      endActionPane: ActionPane(
        motion: const ScrollMotion(),
        extentRatio: 0.28,
        children: [
          SlidableAction(
            onPressed: (_) {
              context.read<NotificationsBloc>().add(
                MarkNotificationAsReadEvent(notification.id),
              );
            },
            backgroundColor: AppColors.primary,
            foregroundColor: AppColors.white,
            icon: Icons.done_all_rounded,
            label: t.markAsRead,
            borderRadius: BorderRadius.circular(14.r),
            padding: const EdgeInsets.symmetric(horizontal: 6),
          ),
        ],
      ),
      child: Material(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14.r),
        child: InkWell(
          borderRadius: BorderRadius.circular(14.r),
          onTap: () => _onTap(context),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14.r),
              border: Border.all(
                color: isUnread
                    ? AppColors.primary.withValues(alpha: 0.28)
                    : AppColors.border,
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.black.withValues(
                    alpha: isUnread ? 0.05 : 0.025,
                  ),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: visual.backgroundColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    visual.icon,
                    size: 22,
                    color: visual.iconColor,
                  ),
                ),
                12.width,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: displayTitle.isNotEmpty
                                ? Text(
                                    displayTitle,
                                    style: isUnread
                                        ? context.semiBold14TextMain
                                        : context.medium14TextMain,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  )
                                : const SizedBox.shrink(),
                          ),
                          if (isUnread) ...[
                            8.width,
                            Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                color: AppColors.primary,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ],
                        ],
                      ),
                      if (displayBody.isNotEmpty) ...[
                        4.height,
                        Text(
                          displayBody,
                          style: context.regular12TextSub,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                      6.height,
                      Text(
                        _formatTimeAgo(notification.createdAt),
                        style: context.regular11TextPlaceholder,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _onTap(BuildContext context) {
    if (!notification.isRead) {
      context.read<NotificationsBloc>().add(
        MarkNotificationAsReadEvent(notification.id),
      );
    }

    getIt<NotificationRouter>().handleNotificationTap(
      notification.toPayload,
      source: NotificationNavigationSource.foreground,
    );
  }

  String _formatTimeAgo(DateTime dateTime) {
    final diff = DateTime.now().difference(dateTime);
    if (diff.inSeconds < 60) {
      return t.justNow;
    }
    if (diff.inMinutes < 60) {
      return t.minutesAgo(count: diff.inMinutes);
    }
    if (diff.inHours < 24) {
      return t.hoursAgo(count: diff.inHours);
    }
    return t.daysAgo(count: diff.inDays);
  }

  _NotificationVisual _resolveVisual(NotificationType type) {
    return switch (type) {
      NotificationType.appointmentBooked => const _NotificationVisual(
        icon: Icons.calendar_today_rounded,
        iconColor: AppColors.primary,
        backgroundColor: AppColors.primaryLight,
      ),
      NotificationType.appointmentCancelled => const _NotificationVisual(
        icon: Icons.event_busy_rounded,
        iconColor: AppColors.danger,
        backgroundColor: AppColors.dangerLight,
      ),
      NotificationType.appointmentCompleted => const _NotificationVisual(
        icon: Icons.check_circle_outline_rounded,
        iconColor: AppColors.success,
        backgroundColor: AppColors.successLight,
      ),
      NotificationType.reviewSubmitted => const _NotificationVisual(
        icon: Icons.star_rounded,
        iconColor: AppColors.warning,
        backgroundColor: AppColors.warningLight,
      ),
      NotificationType.appointmentReminder24h ||
      NotificationType.appointmentReminder1h => _NotificationVisual(
        icon: Icons.notifications_active_rounded,
        iconColor: AppColors.dental,
        backgroundColor: AppColors.dental.withValues(alpha: 0.1),
      ),
      NotificationType.doctorDeactivated => const _NotificationVisual(
        icon: Icons.person_off_rounded,
        iconColor: AppColors.inactive,
        backgroundColor: AppColors.inactiveLight,
      ),
      NotificationType.dailyAppointmentsSummary => const _NotificationVisual(
        icon: Icons.summarize_rounded,
        iconColor: AppColors.primaryDark,
        backgroundColor: AppColors.activeLight,
      ),
      NotificationType.unknown => const _NotificationVisual(
        icon: Icons.notifications_rounded,
        iconColor: AppColors.secondary,
        backgroundColor: AppColors.grayLight,
      ),
    };
  }
}

class _NotificationVisual {
  const _NotificationVisual({
    required this.icon,
    required this.iconColor,
    required this.backgroundColor,
  });

  final IconData icon;
  final Color iconColor;
  final Color backgroundColor;
}
