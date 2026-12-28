import 'package:doctor_hunt/app/core/routing/app_routes.dart';
import 'package:doctor_hunt/app/core/theme/app_colors.dart';
import 'package:doctor_hunt/app/core/theme/app_text_styles.dart';
import 'package:doctor_hunt/app/features/common/notifications/presentation/controller/notifications_bloc/notifications_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class NotificationButton extends StatelessWidget {
  const NotificationButton({
    super.key,
    this.iconColor = AppColors.secondaryDark,
    this.iconSize = 26,
    this.positionTop,
    this.positionRight,
  });

  final Color iconColor;
  final double iconSize;
  final double? positionTop;
  final double? positionRight;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => const NotificationsRoute().push(context),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: BlocBuilder<NotificationsBloc, NotificationsState>(
          buildWhen: (previous, current) =>
              previous.unreadCount != current.unreadCount,
          builder: (context, state) {
            final unreadCount = state.unreadCount;
            final badgeText = unreadCount > 9 ? '+9' : '$unreadCount';

            return Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(
                  Icons.notifications_none_rounded,
                  color: iconColor,
                  size: iconSize,
                ),
                if (unreadCount > 0)
                  Positioned(
                    top: positionTop ?? -4,
                    right: positionRight ?? -1,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 3,
                        vertical: 1,
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 15,
                        minHeight: 15,
                      ),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.danger,
                        borderRadius: BorderRadius.circular(9999),
                        border: Border.all(
                          color: AppColors.white,
                          width: 1,
                        ),
                      ),
                      child: Text(
                        badgeText,
                        style: context.bold8White.copyWith(height: 1),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
