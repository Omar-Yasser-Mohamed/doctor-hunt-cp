import 'package:doctor_hunt/app/core/extensions/context_extentions.dart';
import 'package:doctor_hunt/app/core/theme/app_colors.dart';
import 'package:doctor_hunt/app/features/common/notifications/data/models/app_notification_model.dart';
import 'package:doctor_hunt/app/features/common/notifications/presentation/controller/notifications_bloc/notifications_bloc.dart';
import 'package:doctor_hunt/app/features/common/notifications/presentation/widgets/notification_card.dart';
import 'package:doctor_hunt/app/features/common/notifications/presentation/widgets/notifications_shimmer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class NotificationsListView extends StatefulWidget {
  const NotificationsListView({
    super.key,
    required this.notifications,
    required this.isLoadingMore,
    required this.hasReachedMax,
  });

  final List<AppNotificationModel> notifications;
  final bool isLoadingMore;
  final bool hasReachedMax;

  @override
  State<NotificationsListView> createState() => _NotificationsListViewState();
}

class _NotificationsListViewState extends State<NotificationsListView> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (widget.hasReachedMax || widget.isLoadingMore) {
      return;
    }

    final threshold = _scrollController.position.maxScrollExtent - 200;
    if (_scrollController.position.pixels >= threshold) {
      context.read<NotificationsBloc>().add(
        const LoadMoreNotificationsEvent(),
      );
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final itemCount =
        widget.notifications.length + (widget.isLoadingMore ? 1 : 0);

    return RefreshIndicator(
      color: AppColors.primary,
      onRefresh: () async {
        context.read<NotificationsBloc>().add(
          const LoadNotificationsEvent(refresh: true),
        );
      },
      child: ListView.builder(
        controller: _scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.only(
          left: 16.w,
          right: 16.w,
          top: 16,
          bottom: context.bottomPadding + 16,
        ),
        itemCount: itemCount,
        itemBuilder: (context, index) {
          final isLast = index == itemCount - 1;
          final child = index >= widget.notifications.length
              ? const NotificationCardShimmer()
              : NotificationCard(
                  key: ValueKey(widget.notifications[index].id),
                  notification: widget.notifications[index],
                );

          return Padding(
            padding: EdgeInsets.only(bottom: isLast ? 0 : 12.h),
            child: child,
          );
        },
      ),
    );
  }
}
