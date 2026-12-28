import 'package:bloc_test/bloc_test.dart';
import 'package:doctor_hunt/app/core/error/failure.dart';
import 'package:doctor_hunt/app/core/error/failure_code.dart';
import 'package:doctor_hunt/app/core/shared/notifications/notification_type.dart';
import 'package:doctor_hunt/app/core/utils/either.dart';
import 'package:doctor_hunt/app/features/common/notifications/data/models/app_notification_model.dart';
import 'package:doctor_hunt/app/features/common/notifications/data/repos/notifications_repo.dart';
import 'package:doctor_hunt/app/features/common/notifications/presentation/controller/notifications_bloc/notifications_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockNotificationsRepo extends Mock implements NotificationsRepo {}

void main() {
  late MockNotificationsRepo mockRepo;

  final now = DateTime(2026, 12, 28, 12, 0);
  final older = DateTime(2026, 12, 28, 10, 0);

  final n1 = AppNotificationModel(
    id: '11111111-1111-4111-8111-111111111111',
    userId: 'user-1',
    type: NotificationType.appointmentBooked,
    title: 'Appointment Booked',
    body: 'Your appointment is scheduled.',
    data: const {'appointment_id': 'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa'},
    isRead: false,
    createdAt: now,
  );

  final n2 = AppNotificationModel(
    id: '22222222-2222-4222-8222-222222222222',
    userId: 'user-1',
    type: NotificationType.appointmentCompleted,
    title: 'Appointment Completed',
    body: 'Your appointment is completed.',
    data: const {'appointment_id': 'bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb'},
    isRead: true,
    createdAt: older,
  );

  const failure = AppFailure(
    message: 'Server error',
    code: FailureCode.serverError,
  );

  setUp(() {
    mockRepo = MockNotificationsRepo();
    when(() => mockRepo.unsubscribe()).thenAnswer((_) async {});
  });

  group('NotificationsBloc', () {
    blocTest<NotificationsBloc, NotificationsState>(
      'loads initial notifications and unread count',
      build: () {
        when(
          () => mockRepo.getNotifications(page: 1, limit: 20),
        ).thenAnswer((_) async => Right([n1, n2]));
        when(
          () => mockRepo.getUnreadCount(),
        ).thenAnswer((_) async => const Right(1));
        return NotificationsBloc(mockRepo);
      },
      act: (bloc) => bloc.add(const LoadNotificationsEvent()),
      expect: () => [
        const NotificationsState(status: NotificationsStatus.loading),
        NotificationsState(
          status: NotificationsStatus.loaded,
          notifications: [n1, n2],
          unreadCount: 1,
          currentPage: 1,
          hasReachedMax: true,
        ),
      ],
    );

    blocTest<NotificationsBloc, NotificationsState>(
      'handles empty notification list',
      build: () {
        when(
          () => mockRepo.getNotifications(page: 1, limit: 20),
        ).thenAnswer((_) async => const Right([]));
        when(
          () => mockRepo.getUnreadCount(),
        ).thenAnswer((_) async => const Right(0));
        return NotificationsBloc(mockRepo);
      },
      act: (bloc) => bloc.add(const LoadNotificationsEvent()),
      expect: () => [
        const NotificationsState(status: NotificationsStatus.loading),
        const NotificationsState(
          status: NotificationsStatus.loaded,
          notifications: [],
          unreadCount: 0,
          currentPage: 1,
          hasReachedMax: true,
        ),
      ],
    );

    blocTest<NotificationsBloc, NotificationsState>(
      'emits failure when loading notifications fails',
      build: () {
        when(
          () => mockRepo.getNotifications(page: 1, limit: 20),
        ).thenAnswer((_) async => const Left(failure));
        when(
          () => mockRepo.getUnreadCount(),
        ).thenAnswer((_) async => const Right(0));
        return NotificationsBloc(mockRepo);
      },
      act: (bloc) => bloc.add(const LoadNotificationsEvent()),
      expect: () => [
        const NotificationsState(status: NotificationsStatus.loading),
        const NotificationsState(
          status: NotificationsStatus.failure,
          failure: failure,
        ),
      ],
    );

    blocTest<NotificationsBloc, NotificationsState>(
      'inserts new realtime notification and increments unread count',
      build: () => NotificationsBloc(mockRepo),
      seed: () => NotificationsState(
        status: NotificationsStatus.loaded,
        notifications: [n2],
        unreadCount: 0,
      ),
      act: (bloc) => bloc.add(NotificationReceivedEvent(n1)),
      expect: () => [
        NotificationsState(
          status: NotificationsStatus.loaded,
          notifications: [n1, n2],
          unreadCount: 1,
        ),
      ],
    );

    blocTest<NotificationsBloc, NotificationsState>(
      'ignores duplicate realtime notification',
      build: () => NotificationsBloc(mockRepo),
      seed: () => NotificationsState(
        status: NotificationsStatus.loaded,
        notifications: [n1, n2],
        unreadCount: 1,
      ),
      act: (bloc) => bloc.add(NotificationReceivedEvent(n1)),
      expect: () => const <NotificationsState>[],
    );

    blocTest<NotificationsBloc, NotificationsState>(
      'marks single notification as read and decrements unread count',
      build: () {
        when(
          () => mockRepo.markAsRead(n1.id),
        ).thenAnswer((_) async => const Right(null));
        return NotificationsBloc(mockRepo);
      },
      seed: () => NotificationsState(
        status: NotificationsStatus.loaded,
        notifications: [n1, n2],
        unreadCount: 1,
      ),
      act: (bloc) => bloc.add(MarkNotificationAsReadEvent(n1.id)),
      expect: () => [
        isA<NotificationsState>()
            .having((s) => s.unreadCount, 'unreadCount', 0)
            .having(
              (s) => s.notifications.firstWhere((n) => n.id == n1.id).isRead,
              'n1.isRead',
              true,
            ),
      ],
    );

    blocTest<NotificationsBloc, NotificationsState>(
      'marks all notifications as read and sets unread count to 0',
      build: () {
        when(
          () => mockRepo.markAllAsRead(),
        ).thenAnswer((_) async => const Right(null));
        return NotificationsBloc(mockRepo);
      },
      seed: () => NotificationsState(
        status: NotificationsStatus.loaded,
        notifications: [n1, n2],
        unreadCount: 1,
      ),
      act: (bloc) => bloc.add(const MarkAllNotificationsAsReadEvent()),
      expect: () => [
        isA<NotificationsState>()
            .having((s) => s.unreadCount, 'unreadCount', 0)
            .having(
              (s) => s.notifications.every((n) => n.isRead),
              'all read',
              true,
            ),
      ],
    );

    blocTest<NotificationsBloc, NotificationsState>(
      'emits failure when markAsRead fails',
      build: () {
        when(
          () => mockRepo.markAsRead(n1.id),
        ).thenAnswer((_) async => const Left(failure));
        return NotificationsBloc(mockRepo);
      },
      seed: () => NotificationsState(
        status: NotificationsStatus.loaded,
        notifications: [n1, n2],
        unreadCount: 1,
      ),
      act: (bloc) => bloc.add(MarkNotificationAsReadEvent(n1.id)),
      expect: () => [
        NotificationsState(
          status: NotificationsStatus.loaded,
          notifications: [n1, n2],
          unreadCount: 1,
          failure: failure,
        ),
      ],
    );

    blocTest<NotificationsBloc, NotificationsState>(
      'falls back to local unread count when getUnreadCount fails',
      build: () {
        when(
          () => mockRepo.getNotifications(page: 1, limit: 20),
        ).thenAnswer((_) async => Right([n2, n1, n1]));
        when(
          () => mockRepo.getUnreadCount(),
        ).thenAnswer((_) async => const Left(failure));
        return NotificationsBloc(mockRepo);
      },
      act: (bloc) => bloc.add(const LoadNotificationsEvent()),
      expect: () => [
        const NotificationsState(status: NotificationsStatus.loading),
        NotificationsState(
          status: NotificationsStatus.loaded,
          notifications: [n1, n2],
          unreadCount: 1,
          currentPage: 1,
          hasReachedMax: true,
        ),
      ],
    );

    blocTest<NotificationsBloc, NotificationsState>(
      'sets hasReachedMax to false when page is full',
      build: () {
        final fullPage = List.generate(
          20,
          (i) => n1.copyWith(
            id: 'notif-$i',
            createdAt: now.subtract(Duration(minutes: i)),
          ),
        );
        when(
          () => mockRepo.getNotifications(page: 1, limit: 20),
        ).thenAnswer((_) async => Right(fullPage));
        when(
          () => mockRepo.getUnreadCount(),
        ).thenAnswer((_) async => const Right(20));
        return NotificationsBloc(mockRepo);
      },
      act: (bloc) => bloc.add(const LoadNotificationsEvent()),
      expect: () => [
        const NotificationsState(status: NotificationsStatus.loading),
        isA<NotificationsState>()
            .having((s) => s.status, 'status', NotificationsStatus.loaded)
            .having((s) => s.notifications.length, 'length', 20)
            .having((s) => s.hasReachedMax, 'hasReachedMax', false)
            .having((s) => s.currentPage, 'currentPage', 1),
      ],
    );

    blocTest<NotificationsBloc, NotificationsState>(
      'loads more notifications and merges without duplicates',
      build: () {
        when(
          () => mockRepo.getNotifications(page: 2, limit: 20),
        ).thenAnswer((_) async => Right([n2]));
        return NotificationsBloc(mockRepo);
      },
      seed: () => NotificationsState(
        status: NotificationsStatus.loaded,
        notifications: [n1],
        unreadCount: 1,
        currentPage: 1,
        hasReachedMax: false,
      ),
      act: (bloc) => bloc.add(const LoadMoreNotificationsEvent()),
      expect: () => [
        NotificationsState(
          status: NotificationsStatus.loaded,
          notifications: [n1],
          unreadCount: 1,
          currentPage: 1,
          hasReachedMax: false,
          isLoadingMore: true,
        ),
        NotificationsState(
          status: NotificationsStatus.loaded,
          notifications: [n1, n2],
          unreadCount: 1,
          currentPage: 2,
          hasReachedMax: true,
          isLoadingMore: false,
        ),
      ],
    );

    blocTest<NotificationsBloc, NotificationsState>(
      'emits failure and clears isLoadingMore when load more fails',
      build: () {
        when(
          () => mockRepo.getNotifications(page: 2, limit: 20),
        ).thenAnswer((_) async => const Left(failure));
        return NotificationsBloc(mockRepo);
      },
      seed: () => NotificationsState(
        status: NotificationsStatus.loaded,
        notifications: [n1],
        unreadCount: 1,
        currentPage: 1,
        hasReachedMax: false,
      ),
      act: (bloc) => bloc.add(const LoadMoreNotificationsEvent()),
      expect: () => [
        NotificationsState(
          status: NotificationsStatus.loaded,
          notifications: [n1],
          unreadCount: 1,
          currentPage: 1,
          hasReachedMax: false,
          isLoadingMore: true,
        ),
        NotificationsState(
          status: NotificationsStatus.loaded,
          notifications: [n1],
          unreadCount: 1,
          currentPage: 1,
          hasReachedMax: false,
          isLoadingMore: false,
          failure: failure,
        ),
      ],
    );

    blocTest<NotificationsBloc, NotificationsState>(
      'skips load more when hasReachedMax is true',
      build: () => NotificationsBloc(mockRepo),
      seed: () => NotificationsState(
        status: NotificationsStatus.loaded,
        notifications: [n1],
        hasReachedMax: true,
      ),
      act: (bloc) => bloc.add(const LoadMoreNotificationsEvent()),
      expect: () => const <NotificationsState>[],
    );

    blocTest<NotificationsBloc, NotificationsState>(
      'does not increment unread count when receiving already read notification',
      build: () => NotificationsBloc(mockRepo),
      act: (bloc) => bloc.add(NotificationReceivedEvent(n2)),
      expect: () => [
        NotificationsState(
          status: NotificationsStatus.loaded,
          notifications: [n2],
          unreadCount: 0,
        ),
      ],
    );

    blocTest<NotificationsBloc, NotificationsState>(
      'updates notification and decrements unread count on realtime mark read',
      build: () => NotificationsBloc(mockRepo),
      seed: () => NotificationsState(
        status: NotificationsStatus.loaded,
        notifications: [n1, n2],
        unreadCount: 1,
      ),
      act: (bloc) => bloc.add(
        NotificationUpdatedEvent(n1.copyWith(isRead: true)),
      ),
      expect: () => [
        NotificationsState(
          status: NotificationsStatus.loaded,
          notifications: [n1.copyWith(isRead: true), n2],
          unreadCount: 0,
        ),
      ],
    );

    blocTest<NotificationsBloc, NotificationsState>(
      'updates notification and increments unread count on realtime mark unread',
      build: () => NotificationsBloc(mockRepo),
      seed: () => NotificationsState(
        status: NotificationsStatus.loaded,
        notifications: [n1, n2],
        unreadCount: 1,
      ),
      act: (bloc) => bloc.add(
        NotificationUpdatedEvent(n2.copyWith(isRead: false)),
      ),
      expect: () => [
        NotificationsState(
          status: NotificationsStatus.loaded,
          notifications: [n1, n2.copyWith(isRead: false)],
          unreadCount: 2,
        ),
      ],
    );

    blocTest<NotificationsBloc, NotificationsState>(
      'ignores realtime update for unknown notification id',
      build: () => NotificationsBloc(mockRepo),
      seed: () => NotificationsState(
        status: NotificationsStatus.loaded,
        notifications: [n1],
        unreadCount: 1,
      ),
      act: (bloc) => bloc.add(NotificationUpdatedEvent(n2)),
      expect: () => const <NotificationsState>[],
    );

    blocTest<NotificationsBloc, NotificationsState>(
      'ignores markAsRead for already read or missing notification',
      build: () => NotificationsBloc(mockRepo),
      seed: () => NotificationsState(
        status: NotificationsStatus.loaded,
        notifications: [n2],
        unreadCount: 0,
      ),
      act: (bloc) {
        bloc.add(MarkNotificationAsReadEvent(n2.id));
        bloc.add(const MarkNotificationAsReadEvent('missing-id'));
      },
      expect: () => const <NotificationsState>[],
      verify: (_) {
        verifyNever(() => mockRepo.markAsRead(any()));
      },
    );

    blocTest<NotificationsBloc, NotificationsState>(
      'skips markAllAsRead when all notifications are already read',
      build: () => NotificationsBloc(mockRepo),
      seed: () => NotificationsState(
        status: NotificationsStatus.loaded,
        notifications: [n2],
        unreadCount: 0,
      ),
      act: (bloc) => bloc.add(const MarkAllNotificationsAsReadEvent()),
      expect: () => const <NotificationsState>[],
      verify: (_) {
        verifyNever(() => mockRepo.markAllAsRead());
      },
    );

    blocTest<NotificationsBloc, NotificationsState>(
      'emits failure when markAllAsRead fails',
      build: () {
        when(
          () => mockRepo.markAllAsRead(),
        ).thenAnswer((_) async => const Left(failure));
        return NotificationsBloc(mockRepo);
      },
      seed: () => NotificationsState(
        status: NotificationsStatus.loaded,
        notifications: [n1],
        unreadCount: 1,
      ),
      act: (bloc) => bloc.add(const MarkAllNotificationsAsReadEvent()),
      expect: () => [
        NotificationsState(
          status: NotificationsStatus.loaded,
          notifications: [n1],
          unreadCount: 1,
          failure: failure,
        ),
      ],
    );

    blocTest<NotificationsBloc, NotificationsState>(
      'subscribes and dispatches realtime callbacks',
      build: () {
        when(
          () => mockRepo.subscribeToNotifications(
            onInsert: any(named: 'onInsert'),
            onUpdate: any(named: 'onUpdate'),
          ),
        ).thenAnswer((invocation) {
          final onInsert =
              invocation.namedArguments[#onInsert]
                  as void Function(AppNotificationModel);
          final onUpdate =
              invocation.namedArguments[#onUpdate]
                  as void Function(AppNotificationModel);
          onInsert(n1);
          onUpdate(n1.copyWith(isRead: true));
        });
        return NotificationsBloc(mockRepo);
      },
      act: (bloc) => bloc.add(const StartNotificationsRealtimeEvent()),
      expect: () => [
        NotificationsState(
          status: NotificationsStatus.loaded,
          notifications: [n1],
          unreadCount: 1,
        ),
        NotificationsState(
          status: NotificationsStatus.loaded,
          notifications: [n1.copyWith(isRead: true)],
          unreadCount: 0,
        ),
      ],
    );

    blocTest<NotificationsBloc, NotificationsState>(
      'unsubscribes and resets state on ResetNotificationsEvent',
      build: () => NotificationsBloc(mockRepo),
      seed: () => NotificationsState(
        status: NotificationsStatus.loaded,
        notifications: [n1, n2],
        unreadCount: 1,
        currentPage: 2,
        hasReachedMax: true,
      ),
      act: (bloc) => bloc.add(const ResetNotificationsEvent()),
      expect: () => [const NotificationsState()],
      verify: (_) {
        verify(() => mockRepo.unsubscribe()).called(greaterThanOrEqualTo(1));
      },
    );
  });
}
