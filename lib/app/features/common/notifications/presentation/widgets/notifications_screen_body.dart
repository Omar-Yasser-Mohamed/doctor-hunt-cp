import 'package:doctor_hunt/app/core/widgets/app_error_widget.dart';
import 'package:doctor_hunt/app/features/common/notifications/presentation/controller/notifications_bloc/notifications_bloc.dart';
import 'package:doctor_hunt/app/features/common/notifications/presentation/widgets/no_notifications_widget.dart';
import 'package:doctor_hunt/app/features/common/notifications/presentation/widgets/notifications_list_view.dart';
import 'package:doctor_hunt/app/features/common/notifications/presentation/widgets/notifications_shimmer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class NotificationsScreenBody extends StatelessWidget {
  const NotificationsScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotificationsBloc, NotificationsState>(
      builder: (context, state) {
        if (state.status == NotificationsStatus.initial ||
            (state.status == NotificationsStatus.loading &&
                state.notifications.isEmpty)) {
          return const NotificationsListShimmer();
        }

        if (state.status == NotificationsStatus.failure &&
            state.notifications.isEmpty &&
            state.failure != null) {
          return AppErrorWidget.fromFailure(
            failure: state.failure!,
            onRetry: () {
              context.read<NotificationsBloc>().add(
                const LoadNotificationsEvent(refresh: true),
              );
            },
          );
        }

        if (state.notifications.isEmpty) {
          return const NoNotificationsWidget();
        }

        return NotificationsListView(
          notifications: state.notifications,
          isLoadingMore: state.isLoadingMore,
          hasReachedMax: state.hasReachedMax,
        );
      },
    );
  }
}
