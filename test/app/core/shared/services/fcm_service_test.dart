import 'dart:async';

import 'package:doctor_hunt/app/core/constants/hive_constants.dart';
import 'package:doctor_hunt/app/core/shared/notifications/notification_payload.dart';
import 'package:doctor_hunt/app/core/shared/notifications/notification_router.dart';
import 'package:doctor_hunt/app/core/shared/services/device_registration_service.dart';
import 'package:doctor_hunt/app/core/shared/services/fcm_service.dart';
import 'package:doctor_hunt/app/core/shared/services/local_notification_service.dart';
import 'package:doctor_hunt/app/core/shared/services/notification_permission_service.dart';
import 'package:doctor_hunt/app/core/shared/services/storage_service.dart';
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

class MockStorageService extends Mock implements StorageService {}

class FakeNotificationPayload extends Fake implements NotificationPayload {}

class FakeRemoteMessage extends Fake implements RemoteMessage {}

void main() {
  late MockFirebaseMessaging mockMessaging;
  late MockPermissionService mockPermissionService;
  late MockDeviceRegistrationService mockDeviceService;
  late MockNotificationRouter mockRouter;
  late MockLocalNotificationService mockLocalNotificationService;
  late MockStorageService mockStorageService;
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
    mockStorageService = MockStorageService();
    onMessageController = StreamController<RemoteMessage>.broadcast();
    onMessageOpenedAppController = StreamController<RemoteMessage>.broadcast();

    when(
      () => mockStorageService.getBool(HiveConstants.notificationsEnabledKey),
    ).thenReturn(null);
    when(
      () => mockStorageService.saveBool(any(), any()),
    ).thenAnswer((_) async {});
    when(
      () => mockDeviceService.deactivateCurrentDevice(),
    ).thenAnswer((_) async {});
    when(
      () => mockMessaging.onRegistered,
    ).thenAnswer((_) => const Stream<String>.empty());
    when(() => mockMessaging.register()).thenAnswer((_) async {});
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
      mockStorageService,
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

  group('FcmServiceImpl notification preference toggle', () {
    test('defaults preference to true when unset', () {
      expect(fcmService.getNotificationsPreference(), isTrue);
    });

    test('returns false effectively when OS permission is denied', () async {
      when(
        () => mockPermissionService.isPermissionGranted(),
      ).thenAnswer((_) async => false);

      expect(await fcmService.areNotificationsEffectivelyEnabled(), isFalse);
    });

    test('deactivates device and persists false when disabled', () async {
      final result = await fcmService.setNotificationsEnabled(false);

      expect(result, isFalse);
      verify(
        () => mockStorageService.saveBool(
          HiveConstants.notificationsEnabledKey,
          false,
        ),
      ).called(1);
      verify(() => mockDeviceService.deactivateCurrentDevice()).called(1);
    });

    test('does not enable when OS permission is denied', () async {
      when(
        () => mockPermissionService.requestPermission(force: true),
      ).thenAnswer((_) async => AuthorizationStatus.denied);

      final result = await fcmService.setNotificationsEnabled(true);

      expect(result, isFalse);
      verifyNever(() => mockMessaging.register());
    });

    test('saves true and registers device when enabled and permitted', () async {
      when(
        () => mockPermissionService.requestPermission(force: true),
      ).thenAnswer((_) async => AuthorizationStatus.authorized);
      when(
        () => mockPermissionService.isPermissionGranted(),
      ).thenAnswer((_) async => true);

      final result = await fcmService.setNotificationsEnabled(true);

      expect(result, isTrue);
      verify(
        () => mockStorageService.saveBool(
          HiveConstants.notificationsEnabledKey,
          true,
        ),
      ).called(1);
      verify(() => mockMessaging.register()).called(1);
    });
  });
}
