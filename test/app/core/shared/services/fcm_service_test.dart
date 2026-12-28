import 'dart:async';

import 'package:doctor_hunt/app/core/shared/notifications/notification_payload.dart';
import 'package:doctor_hunt/app/core/shared/notifications/notification_router.dart';
import 'package:doctor_hunt/app/core/shared/services/device_registration_service.dart';
import 'package:doctor_hunt/app/core/shared/services/fcm_service.dart';
import 'package:doctor_hunt/app/core/shared/services/local_notification_service.dart';
import 'package:doctor_hunt/app/core/shared/services/notification_permission_service.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockFirebaseMessaging extends Mock implements FirebaseMessaging {}

class MockPermissionService extends Mock
    implements NotificationPermissionService {}

class MockDeviceRegistrationService extends Mock
    implements DeviceRegistrationService {}

class MockNotificationRouter extends Mock implements NotificationRouter {}

class MockLocalNotificationService extends Mock
    implements LocalNotificationService {}

class FakeNotificationPayload extends Fake implements NotificationPayload {}

class FakeRemoteMessage extends Fake implements RemoteMessage {}

void main() {
  late MockFirebaseMessaging mockMessaging;
  late MockPermissionService mockPermissionService;
  late MockDeviceRegistrationService mockDeviceService;
  late MockNotificationRouter mockRouter;
  late MockLocalNotificationService mockLocalNotificationService;
  late StreamController<RemoteMessage> onMessageController;
  late StreamController<RemoteMessage> onMessageOpenedAppController;
  late FcmServiceImpl fcmService;

  const appointmentId = '11111111-1111-4111-8111-111111111111';

  setUpAll(() {
    registerFallbackValue(FakeNotificationPayload());
    registerFallbackValue(FakeRemoteMessage());
    registerFallbackValue(NotificationNavigationSource.background);
  });

  setUp(() {
    mockMessaging = MockFirebaseMessaging();
    mockPermissionService = MockPermissionService();
    mockDeviceService = MockDeviceRegistrationService();
    mockRouter = MockNotificationRouter();
    mockLocalNotificationService = MockLocalNotificationService();
    onMessageController = StreamController<RemoteMessage>.broadcast();
    onMessageOpenedAppController = StreamController<RemoteMessage>.broadcast();

    when(
      () => mockMessaging.getInitialMessage(),
    ).thenAnswer((_) async => null);
    when(
      () => mockRouter.handleNotificationTap(
        any(),
        source: any(named: 'source'),
      ),
    ).thenReturn(true);
    when(
      () => mockLocalNotificationService.showFromRemoteMessage(any()),
    ).thenAnswer((_) async {});

    fcmService = FcmServiceImpl.withStreams(
      mockMessaging,
      mockPermissionService,
      mockDeviceService,
      mockRouter,
      mockLocalNotificationService,
      onMessageStream: onMessageController.stream,
      onMessageOpenedAppStream: onMessageOpenedAppController.stream,
    );
  });

  tearDown(() async {
    await fcmService.dispose();
    await onMessageController.close();
    await onMessageOpenedAppController.close();
  });

  group('FcmServiceImpl notification listeners', () {
    test('initializes listeners only once', () async {
      await fcmService.initializeNotificationListeners();
      await fcmService.initializeNotificationListeners();

      verify(() => mockMessaging.getInitialMessage()).called(1);
    });

    test('displays foreground messages via LocalNotificationService', () async {
      await fcmService.initializeNotificationListeners();

      const message = RemoteMessage(
        data: {
          'type': 'appointment_booked',
          'appointment_id': appointmentId,
        },
      );

      onMessageController.add(message);
      await Future<void>.delayed(Duration.zero);

      verify(
        () => mockLocalNotificationService.showFromRemoteMessage(message),
      ).called(1);
    });

    test('routes background opened messages via NotificationRouter', () async {
      await fcmService.initializeNotificationListeners();

      const message = RemoteMessage(
        data: {
          'type': 'appointment_cancelled',
          'appointment_id': appointmentId,
        },
      );

      onMessageOpenedAppController.add(message);
      await Future<void>.delayed(Duration.zero);

      verify(
        () => mockRouter.handleNotificationTap(
          any(
            that: predicate<NotificationPayload>(
              (p) => p.appointmentId == appointmentId,
            ),
          ),
          source: NotificationNavigationSource.background,
        ),
      ).called(1);
    });

    test('routes initial terminated message via NotificationRouter', () async {
      when(() => mockMessaging.getInitialMessage()).thenAnswer(
        (_) async => const RemoteMessage(
          data: {
            'type': 'appointment_reminder_24h',
            'appointment_id': appointmentId,
          },
        ),
      );

      await fcmService.initializeNotificationListeners();

      verify(
        () => mockRouter.handleNotificationTap(
          any(
            that: predicate<NotificationPayload>(
              (p) => p.appointmentId == appointmentId,
            ),
          ),
          source: NotificationNavigationSource.terminated,
        ),
      ).called(1);
    });
  });
}
