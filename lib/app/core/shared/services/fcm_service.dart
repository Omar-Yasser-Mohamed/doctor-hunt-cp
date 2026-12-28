import 'dart:async';

import 'package:doctor_hunt/app/core/shared/notifications/notification_payload.dart';
import 'package:doctor_hunt/app/core/shared/notifications/notification_router.dart';
import 'package:doctor_hunt/app/core/shared/services/device_registration_service.dart';
import 'package:doctor_hunt/app/core/shared/services/local_notification_service.dart';
import 'package:doctor_hunt/app/core/shared/services/notification_permission_service.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

abstract class FcmService {
  void initializeRegistrationListener();
  Future<void> initializeNotificationListeners();
  void startPostAuthDeviceRegistration();
  Future<void> deactivateCurrentDevice();
  Future<void> dispose();
}

@LazySingleton(as: FcmService)
class FcmServiceImpl implements FcmService {
  FcmServiceImpl(
    this._firebaseMessaging,
    this._notificationPermissionService,
    this._deviceRegistrationService,
    this._notificationRouter,
    this._localNotificationService,
  ) : _onMessageStream = FirebaseMessaging.onMessage,
      _onMessageOpenedAppStream = FirebaseMessaging.onMessageOpenedApp;

  @visibleForTesting
  FcmServiceImpl.withStreams(
    this._firebaseMessaging,
    this._notificationPermissionService,
    this._deviceRegistrationService,
    this._notificationRouter,
    this._localNotificationService, {
    required Stream<RemoteMessage> onMessageStream,
    required Stream<RemoteMessage> onMessageOpenedAppStream,
  }) : _onMessageStream = onMessageStream,
       _onMessageOpenedAppStream = onMessageOpenedAppStream;

  final FirebaseMessaging _firebaseMessaging;
  final NotificationPermissionService _notificationPermissionService;
  final DeviceRegistrationService _deviceRegistrationService;
  final NotificationRouter _notificationRouter;
  final LocalNotificationService _localNotificationService;
  final Stream<RemoteMessage> _onMessageStream;
  final Stream<RemoteMessage> _onMessageOpenedAppStream;

  StreamSubscription<String>? _registeredSubscription;
  StreamSubscription<RemoteMessage>? _onMessageSubscription;
  StreamSubscription<RemoteMessage>? _onMessageOpenedAppSubscription;
  bool _notificationListenersInitialized = false;

  @override
  void initializeRegistrationListener() {
    if (_registeredSubscription != null) {
      return;
    }

    _registeredSubscription = _firebaseMessaging.onRegistered.listen(
      (fid) {
        unawaited(
          _deviceRegistrationService.registerCurrentDevice(fid: fid),
        );
      },
      onError: (Object error) {
        if (kDebugMode) {
          debugPrint('FCM registration stream error: $error');
        }
      },
    );
  }

  @override
  Future<void> initializeNotificationListeners() async {
    if (_notificationListenersInitialized) {
      return;
    }
    _notificationListenersInitialized = true;

    _onMessageSubscription = _onMessageStream.listen(
      (message) {
        unawaited(_localNotificationService.showFromRemoteMessage(message));
      },
      onError: (Object error) {
        if (kDebugMode) {
          debugPrint('FCM onMessage stream error: $error');
        }
      },
    );

    _onMessageOpenedAppSubscription = _onMessageOpenedAppStream.listen(
      (message) {
        final payload = NotificationPayload.fromMap(message.data);
        _notificationRouter.handleNotificationTap(
          payload,
          source: NotificationNavigationSource.background,
        );
      },
      onError: (Object error) {
        if (kDebugMode) {
          debugPrint('FCM onMessageOpenedApp stream error: $error');
        }
      },
    );

    try {
      final initialMessage = await _firebaseMessaging.getInitialMessage();
      if (initialMessage != null) {
        final payload = NotificationPayload.fromMap(initialMessage.data);
        _notificationRouter.handleNotificationTap(
          payload,
          source: NotificationNavigationSource.terminated,
        );
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('FCM getInitialMessage failed: $e');
      }
    }
  }

  @override
  void startPostAuthDeviceRegistration() {
    unawaited(_requestPermissionAndRegister());
  }

  Future<void> _requestPermissionAndRegister() async {
    try {
      final status = await _notificationPermissionService.requestPermission();
      if (status == AuthorizationStatus.authorized ||
          status == AuthorizationStatus.provisional) {
        initializeRegistrationListener();
        await _firebaseMessaging.register();
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Post-auth FID registration failed: $e');
      }
    }
  }

  @override
  Future<void> deactivateCurrentDevice() {
    return _deviceRegistrationService.deactivateCurrentDevice();
  }

  @override
  Future<void> dispose() async {
    await _registeredSubscription?.cancel();
    _registeredSubscription = null;
    await _onMessageSubscription?.cancel();
    _onMessageSubscription = null;
    await _onMessageOpenedAppSubscription?.cancel();
    _onMessageOpenedAppSubscription = null;
    _notificationListenersInitialized = false;
  }
}
