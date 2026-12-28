import 'package:doctor_hunt/app/core/error/error_handler.dart';
import 'package:doctor_hunt/app/core/error/failure.dart';
import 'package:doctor_hunt/app/core/utils/either.dart';
import 'package:doctor_hunt/app/features/common/notifications/data/models/app_notification_model.dart';
import 'package:doctor_hunt/app/features/common/notifications/data/repos/notifications_repo.dart';
import 'package:doctor_hunt/app/features/common/notifications/data/service/notifications_service.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: NotificationsRepo)
class NotificationsRepoImpl implements NotificationsRepo {
  NotificationsRepoImpl(this._service);

  final NotificationsService _service;

  @override
  Future<Either<Failure, List<AppNotificationModel>>> getNotifications({
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final items = await _service.getNotifications(page: page, limit: limit);
      return Right(items);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, int>> getUnreadCount() async {
    try {
      final count = await _service.getUnreadCount();
      return Right(count);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, void>> markAsRead(String notificationId) async {
    try {
      await _service.markAsRead(notificationId);
      return const Right(null);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, void>> markAllAsRead() async {
    try {
      await _service.markAllAsRead();
      return const Right(null);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  void subscribeToNotifications({
    required void Function(AppNotificationModel notification) onInsert,
    required void Function(AppNotificationModel notification) onUpdate,
  }) {
    _service.subscribeToNotifications(
      onInsert: onInsert,
      onUpdate: onUpdate,
    );
  }

  @override
  Future<void> unsubscribe() {
    return _service.unsubscribe();
  }
}
