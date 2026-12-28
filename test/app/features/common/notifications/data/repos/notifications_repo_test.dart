import 'package:doctor_hunt/app/core/error/exceptions.dart';
import 'package:doctor_hunt/app/core/error/failure.dart';
import 'package:doctor_hunt/app/core/error/failure_code.dart';
import 'package:doctor_hunt/app/core/shared/notifications/notification_type.dart';
import 'package:doctor_hunt/app/core/utils/either.dart';
import 'package:doctor_hunt/app/features/common/notifications/data/models/app_notification_model.dart';
import 'package:doctor_hunt/app/features/common/notifications/data/repos/notifications_repo.dart';
import 'package:doctor_hunt/app/features/common/notifications/data/repos/notifications_repo_impl.dart';
import 'package:doctor_hunt/app/features/common/notifications/data/service/notifications_service.dart';
import 'package:doctor_hunt/generated/translations.g.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockNotificationsService extends Mock implements NotificationsService {}

void main() {
  late MockNotificationsService mockService;
  late NotificationsRepo repo;

  final notification = AppNotificationModel(
    id: '11111111-1111-4111-8111-111111111111',
    userId: 'user-1',
    type: NotificationType.appointmentBooked,
    title: 'Appointment Booked',
    body: 'Your appointment is booked.',
    data: const {'appointment_id': '33333333-3333-4333-8333-333333333333'},
    isRead: false,
    createdAt: DateTime(2026, 12, 28, 12, 0),
  );

  setUp(() {
    mockService = MockNotificationsService();
    repo = NotificationsRepoImpl(mockService);
    LocaleSettings.setLocale(AppLocale.en);
  });

  group('NotificationsRepoImpl', () {
    group('getNotifications', () {
      test('returns Right with list on success', () async {
        when(
          () => mockService.getNotifications(page: 2, limit: 10),
        ).thenAnswer((_) async => [notification]);

        final result = await repo.getNotifications(page: 2, limit: 10);

        expect(
          result,
          Right<Failure, List<AppNotificationModel>>([notification]),
        );
        verify(
          () => mockService.getNotifications(page: 2, limit: 10),
        ).called(1);
      });

      test('returns Left with mapped Failure on exception', () async {
        when(
          () => mockService.getNotifications(page: 1, limit: 20),
        ).thenThrow(const NoInternetException());

        final result = await repo.getNotifications();

        expect(
          result,
          Left<Failure, List<AppNotificationModel>>(
            AppFailure(message: t.errors.network, code: FailureCode.network),
          ),
        );
      });
    });

    group('getUnreadCount', () {
      test('returns Right with count on success', () async {
        when(() => mockService.getUnreadCount()).thenAnswer((_) async => 5);

        final result = await repo.getUnreadCount();

        expect(result, const Right<Failure, int>(5));
        verify(() => mockService.getUnreadCount()).called(1);
      });

      test('returns Left with mapped Failure on exception', () async {
        when(
          () => mockService.getUnreadCount(),
        ).thenThrow(const NoInternetException());

        final result = await repo.getUnreadCount();

        expect(
          result,
          Left<Failure, int>(
            AppFailure(message: t.errors.network, code: FailureCode.network),
          ),
        );
      });
    });

    group('markAsRead', () {
      test('returns Right(null) on success', () async {
        when(
          () => mockService.markAsRead(notification.id),
        ).thenAnswer((_) async {});

        final result = await repo.markAsRead(notification.id);

        expect(result, const Right<Failure, void>(null));
        verify(() => mockService.markAsRead(notification.id)).called(1);
      });

      test('returns Left with mapped Failure on exception', () async {
        when(
          () => mockService.markAsRead(notification.id),
        ).thenThrow(const NoInternetException());

        final result = await repo.markAsRead(notification.id);

        expect(
          result,
          Left<Failure, void>(
            AppFailure(message: t.errors.network, code: FailureCode.network),
          ),
        );
      });
    });

    group('markAllAsRead', () {
      test('returns Right(null) on success', () async {
        when(() => mockService.markAllAsRead()).thenAnswer((_) async {});

        final result = await repo.markAllAsRead();

        expect(result, const Right<Failure, void>(null));
        verify(() => mockService.markAllAsRead()).called(1);
      });

      test('returns Left with mapped Failure on exception', () async {
        when(
          () => mockService.markAllAsRead(),
        ).thenThrow(const NoInternetException());

        final result = await repo.markAllAsRead();

        expect(
          result,
          Left<Failure, void>(
            AppFailure(message: t.errors.network, code: FailureCode.network),
          ),
        );
      });
    });

    group('realtime subscription', () {
      test('forwards subscribeToNotifications callbacks to service', () {
        void onInsert(AppNotificationModel n) {}
        void onUpdate(AppNotificationModel n) {}

        when(
          () => mockService.subscribeToNotifications(
            onInsert: onInsert,
            onUpdate: onUpdate,
          ),
        ).thenReturn(null);

        repo.subscribeToNotifications(
          onInsert: onInsert,
          onUpdate: onUpdate,
        );

        verify(
          () => mockService.subscribeToNotifications(
            onInsert: onInsert,
            onUpdate: onUpdate,
          ),
        ).called(1);
      });

      test('forwards unsubscribe to service', () async {
        when(() => mockService.unsubscribe()).thenAnswer((_) async {});

        await repo.unsubscribe();

        verify(() => mockService.unsubscribe()).called(1);
      });
    });
  });
}
