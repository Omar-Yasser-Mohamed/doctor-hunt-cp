import 'package:doctor_hunt/app/core/shared/enums/user_role.dart';
import 'package:doctor_hunt/app/core/shared/models/current_user_model.dart';
import 'package:doctor_hunt/app/core/shared/models/user_model.dart';
import 'package:doctor_hunt/app/core/shared/notifications/notification_payload.dart';
import 'package:doctor_hunt/app/core/shared/notifications/notification_router.dart';
import 'package:doctor_hunt/app/features/common/user/presentation/controller/bloc/user_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';

class MockGoRouter extends Mock implements GoRouter {}

class MockGoRouterDelegate extends Mock implements GoRouterDelegate {}

class MockUserBloc extends Mock implements UserBloc {}

void main() {
  late MockGoRouter mockRouter;
  late MockGoRouterDelegate mockDelegate;
  late MockUserBloc mockUserBloc;
  late NotificationRouter notificationRouter;

  const validAppointmentId = '11111111-1111-4111-8111-111111111111';
  final patientUser = CurrentUserModel(
    user: UserModel(
      id: 'patient-1',
      email: 'patient@example.com',
      name: 'Patient',
      userRole: UserRole.patient,
      image: null,
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    ),
  );
  final adminUser = CurrentUserModel(
    user: UserModel(
      id: 'admin-1',
      email: 'admin@example.com',
      name: 'Admin',
      userRole: UserRole.admin,
      image: null,
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    ),
  );

  void setCurrentPath(String path) {
    final config = RouteMatchList(
      matches: const [],
      uri: Uri.parse(path),
      pathParameters: const {},
    );
    when(() => mockDelegate.currentConfiguration).thenReturn(config);
  }

  setUp(() {
    mockRouter = MockGoRouter();
    mockDelegate = MockGoRouterDelegate();
    mockUserBloc = MockUserBloc();

    when(() => mockRouter.routerDelegate).thenReturn(mockDelegate);
    when(() => mockRouter.go(any())).thenReturn(null);
    when(() => mockRouter.push<Object?>(any())).thenAnswer((_) async => null);
    setCurrentPath('/patientHome');

    notificationRouter = NotificationRouter(mockRouter, mockUserBloc);
  });

  group('NotificationRouter', () {
    test('routes patient appointment notification on foreground tap', () {
      notificationRouter.markRouterReady();
      when(() => mockUserBloc.user).thenReturn(patientUser);

      final payload = NotificationPayload.fromMap(const {
        'type': 'appointment_booked',
        'appointment_id': validAppointmentId,
      });

      final handled = notificationRouter.handleNotificationTap(
        payload,
        source: NotificationNavigationSource.foreground,
      );

      expect(handled, isTrue);
      verify(
        () => mockRouter.push('/appointmentDetails/$validAppointmentId'),
      ).called(1);
      verifyNever(() => mockRouter.go(any()));
    });

    test('routes admin appointment notification on background tap', () {
      notificationRouter.markRouterReady();
      when(() => mockUserBloc.user).thenReturn(adminUser);
      setCurrentPath('/adminDoctors');

      final payload = NotificationPayload.fromMap(const {
        'type': 'appointment_cancelled',
        'appointment_id': validAppointmentId,
      });

      final handled = notificationRouter.handleNotificationTap(
        payload,
        source: NotificationNavigationSource.background,
      );

      expect(handled, isTrue);
      verify(
        () => mockRouter.push('/appointmentDetails/$validAppointmentId'),
      ).called(1);
    });

    test('establishes role base route on cold start for patient', () {
      notificationRouter.markRouterReady();
      when(() => mockUserBloc.user).thenReturn(patientUser);

      final payload = NotificationPayload.fromMap(const {
        'type': 'appointment_reminder_1h',
        'appointment_id': validAppointmentId,
      });

      final handled = notificationRouter.handleNotificationTap(
        payload,
        source: NotificationNavigationSource.terminated,
      );

      expect(handled, isTrue);
      verifyInOrder([
        () => mockRouter.go('/patientHome'),
        () => mockRouter.push('/appointmentDetails/$validAppointmentId'),
      ]);
    });

    test('establishes role base route on cold start for admin', () {
      notificationRouter.markRouterReady();
      when(() => mockUserBloc.user).thenReturn(adminUser);

      final payload = NotificationPayload.fromMap(const {
        'type': 'review_submitted',
        'appointment_id': validAppointmentId,
      });

      final handled = notificationRouter.handleNotificationTap(
        payload,
        source: NotificationNavigationSource.terminated,
      );

      expect(handled, isTrue);
      verifyInOrder([
        () => mockRouter.go('/adminDoctors'),
        () => mockRouter.push('/appointmentDetails/$validAppointmentId'),
      ]);
    });

    test('defers notification when logged out and resolves after login', () {
      notificationRouter.markRouterReady();
      when(() => mockUserBloc.user).thenReturn(null);

      final payload = NotificationPayload.fromMap(const {
        'type': 'appointment_booked',
        'appointment_id': validAppointmentId,
      });

      final handledBeforeLogin = notificationRouter.handleNotificationTap(
        payload,
        source: NotificationNavigationSource.background,
      );

      expect(handledBeforeLogin, isFalse);
      expect(notificationRouter.hasPendingPayload, isTrue);
      verify(() => mockRouter.go('/login')).called(1);

      final handledAfterLogin = notificationRouter.resolvePendingNavigation(
        user: patientUser,
        establishBaseRoute: true,
      );

      expect(handledAfterLogin, isTrue);
      expect(notificationRouter.hasPendingPayload, isFalse);
      verifyInOrder([
        () => mockRouter.go('/patientHome'),
        () => mockRouter.push('/appointmentDetails/$validAppointmentId'),
      ]);
    });

    test(
      'ignores payload role and blocks admin-only notification for patient',
      () {
        notificationRouter.markRouterReady();
        when(() => mockUserBloc.user).thenReturn(patientUser);

        final payload = NotificationPayload.fromMap(const {
          'type': 'daily_appointments_summary',
          'role': 'admin',
        });

        final handled = notificationRouter.handleNotificationTap(
          payload,
          source: NotificationNavigationSource.background,
        );

        expect(handled, isFalse);
        verifyNever(() => mockRouter.go(any()));
        verifyNever(() => mockRouter.push(any()));
      },
    );

    test('ignores missing or invalid appointment_id', () {
      notificationRouter.markRouterReady();
      when(() => mockUserBloc.user).thenReturn(patientUser);

      final payload = NotificationPayload.fromMap(const {
        'type': 'appointment_booked',
        'appointment_id': 'not-a-uuid',
      });

      final handled = notificationRouter.handleNotificationTap(
        payload,
        source: NotificationNavigationSource.foreground,
      );

      expect(handled, isFalse);
      verifyNever(() => mockRouter.push(any()));
    });

    test('ignores unsupported notification type', () {
      notificationRouter.markRouterReady();
      when(() => mockUserBloc.user).thenReturn(patientUser);

      final payload = NotificationPayload.fromMap(const {
        'type': 'some_unknown_event',
        'appointment_id': validAppointmentId,
      });

      final handled = notificationRouter.handleNotificationTap(
        payload,
        source: NotificationNavigationSource.foreground,
      );

      expect(handled, isFalse);
      verifyNever(() => mockRouter.push(any()));
    });

    test(
      'supports live dispatch-notifications payload using action and reference_id',
      () {
        notificationRouter.markRouterReady();
        when(() => mockUserBloc.user).thenReturn(adminUser);
        setCurrentPath('/adminDoctors');

        final payload = NotificationPayload.fromMap(const {
          'notification_id': '22222222-2222-4222-8222-222222222222',
          'action': 'view_review',
          'reference_type': 'appointment',
          'reference_id': validAppointmentId,
        });

        final handled = notificationRouter.handleNotificationTap(
          payload,
          source: NotificationNavigationSource.background,
        );

        expect(handled, isTrue);
        verify(
          () => mockRouter.push('/appointmentDetails/$validAppointmentId'),
        ).called(1);
      },
    );

    test(
      'supports live dispatch-notifications payload using action and reference_id',
      () {
        notificationRouter.markRouterReady();
        when(() => mockUserBloc.user).thenReturn(adminUser);
        setCurrentPath('/adminDoctors');

        final payload = NotificationPayload.fromMap(const {
          'notification_id': '22222222-2222-4222-8222-222222222222',
          'action': 'view_review',
          'reference_type': 'appointment',
          'reference_id': validAppointmentId,
        });

        final handled = notificationRouter.handleNotificationTap(
          payload,
          source: NotificationNavigationSource.background,
        );

        expect(handled, isTrue);
        verify(
          () => mockRouter.push('/appointmentDetails/$validAppointmentId'),
        ).called(1);
      },
    );

    test(
      'preserves pending payload when router is not ready and resolves after both router and user are ready',
      () {
        final payload = NotificationPayload.fromMap(const {
          'type': 'appointment_reminder_24h',
          'appointment_id': validAppointmentId,
        });

        // Terminated notification arrives before router or user is ready.
        when(() => mockUserBloc.user).thenReturn(null);
        final handledAtStart = notificationRouter.handleNotificationTap(
          payload,
          source: NotificationNavigationSource.terminated,
        );

        expect(handledAtStart, isFalse);
        expect(notificationRouter.hasPendingPayload, isTrue);

        // User loads before router is ready -> must NOT consume payload yet.
        when(() => mockUserBloc.user).thenReturn(patientUser);
        final resolvedBeforeRouterReady = notificationRouter
            .resolvePendingNavigation(
              user: patientUser,
              establishBaseRoute: true,
            );

        expect(resolvedBeforeRouterReady, isFalse);
        expect(notificationRouter.hasPendingPayload, isTrue);
        verifyNever(() => mockRouter.go(any()));
        verifyNever(() => mockRouter.push(any()));

        // Router becomes ready -> pending navigation now resolves once.
        notificationRouter.markRouterReady();
        final resolvedAfterRouterReady = notificationRouter
            .resolvePendingNavigation(
              user: patientUser,
              establishBaseRoute: true,
            );

        expect(resolvedAfterRouterReady, isTrue);
        expect(notificationRouter.hasPendingPayload, isFalse);
        verifyInOrder([
          () => mockRouter.go('/patientHome'),
          () => mockRouter.push('/appointmentDetails/$validAppointmentId'),
        ]);

        // Subsequent calls must not navigate again.
        clearInteractions(mockRouter);
        final resolvedAgain = notificationRouter.resolvePendingNavigation(
          user: patientUser,
          establishBaseRoute: true,
        );
        expect(resolvedAgain, isFalse);
        verifyNever(() => mockRouter.go(any()));
        verifyNever(() => mockRouter.push(any()));
      },
    );

    test(
      'resolves pending payload when router becomes ready before user loads',
      () {
        final payload = NotificationPayload.fromMap(const {
          'type': 'appointment_reminder_1h',
          'appointment_id': validAppointmentId,
        });

        when(() => mockUserBloc.user).thenReturn(null);
        notificationRouter.handleNotificationTap(
          payload,
          source: NotificationNavigationSource.terminated,
        );

        // Router becomes ready while user is still loading.
        notificationRouter.markRouterReady();
        final resolvedWithoutUser = notificationRouter.resolvePendingNavigation(
          establishBaseRoute: true,
        );
        expect(resolvedWithoutUser, isFalse);
        expect(notificationRouter.hasPendingPayload, isTrue);

        // User finishes loading -> pending navigation resolves.
        final resolvedWithUser = notificationRouter.resolvePendingNavigation(
          user: patientUser,
          establishBaseRoute: true,
        );
        expect(resolvedWithUser, isTrue);
        expect(notificationRouter.hasPendingPayload, isFalse);
        verifyInOrder([
          () => mockRouter.go('/patientHome'),
          () => mockRouter.push('/appointmentDetails/$validAppointmentId'),
        ]);
      },
    );

    test('does not push duplicate route when already viewing destination', () {
      notificationRouter.markRouterReady();
      when(() => mockUserBloc.user).thenReturn(patientUser);
      setCurrentPath('/appointmentDetails/$validAppointmentId');

      final payload = NotificationPayload.fromMap(const {
        'type': 'appointment_booked',
        'appointment_id': validAppointmentId,
      });

      final handled = notificationRouter.handleNotificationTap(
        payload,
        source: NotificationNavigationSource.foreground,
      );

      expect(handled, isTrue);
      verifyNever(() => mockRouter.push(any()));
    });

    test(
      'blocks admin-only pending payload when patient user loads after cold start',
      () {
        final payload = NotificationPayload.fromMap(const {
          'type': 'daily_appointments_summary',
        });

        notificationRouter.handleNotificationTap(
          payload,
          source: NotificationNavigationSource.terminated,
        );
        notificationRouter.markRouterReady();

        final handled = notificationRouter.resolvePendingNavigation(
          user: patientUser,
          establishBaseRoute: true,
        );

        expect(handled, isFalse);
        expect(notificationRouter.hasPendingPayload, isFalse);
        verifyNever(() => mockRouter.go(any()));
        verifyNever(() => mockRouter.push(any()));
      },
    );
  });
}
