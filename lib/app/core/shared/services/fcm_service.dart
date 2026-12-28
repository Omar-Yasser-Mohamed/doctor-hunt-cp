import 'dart:async';

import 'package:doctor_hunt/app/core/shared/services/device_registration_service.dart';
import 'package:doctor_hunt/app/core/shared/services/notification_permission_service.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

abstract class FcmService {
  void initializeRegistrationListener();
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
  );

  final FirebaseMessaging _firebaseMessaging;
  final NotificationPermissionService _notificationPermissionService;
  final DeviceRegistrationService _deviceRegistrationService;

  StreamSubscription<String>? _registeredSubscription;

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
  }
}
