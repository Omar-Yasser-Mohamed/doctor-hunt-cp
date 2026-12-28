import 'package:doctor_hunt/app/core/error/failure.dart';
import 'package:doctor_hunt/app/core/utils/either.dart';
import 'package:doctor_hunt/app/features/common/notifications/data/models/app_notification_model.dart';

abstract class NotificationsRepo {
  Future<Either<Failure, List<AppNotificationModel>>> getNotifications({
    int page = 1,
    int limit = 20,
  });
  Future<Either<Failure, int>> getUnreadCount();
  Future<Either<Failure, void>> markAsRead(String notificationId);
  Future<Either<Failure, void>> markAllAsRead();
  void subscribeToNotifications({
    required void Function(AppNotificationModel notification) onInsert,
    required void Function(AppNotificationModel notification) onUpdate,
  });
  Future<void> unsubscribe();
}
