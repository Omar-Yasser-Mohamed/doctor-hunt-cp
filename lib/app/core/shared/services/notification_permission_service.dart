import 'package:doctor_hunt/app/core/constants/hive_constants.dart';
import 'package:doctor_hunt/app/core/shared/services/storage_service.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

abstract class NotificationPermissionService {
  Future<AuthorizationStatus> getPermissionStatus();
  Future<bool> isPermissionGranted();
  Future<AuthorizationStatus> requestPermission({bool force = false});
}

@LazySingleton(as: NotificationPermissionService)
class NotificationPermissionServiceImpl
    implements NotificationPermissionService {
  NotificationPermissionServiceImpl(
    this._firebaseMessaging,
    this._storageService,
  );

  final FirebaseMessaging _firebaseMessaging;
  final StorageService _storageService;

  @override
  Future<AuthorizationStatus> getPermissionStatus() async {
    try {
      final settings = await _firebaseMessaging.getNotificationSettings();
      return settings.authorizationStatus;
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Failed to get notification settings: $e');
      }
      return AuthorizationStatus.notDetermined;
    }
  }

  @override
  Future<bool> isPermissionGranted() async {
    final status = await getPermissionStatus();
    return status == AuthorizationStatus.authorized ||
        status == AuthorizationStatus.provisional;
  }

  @override
  Future<AuthorizationStatus> requestPermission({bool force = false}) async {
    try {
      final currentStatus = await getPermissionStatus();

      if (currentStatus == AuthorizationStatus.authorized ||
          currentStatus == AuthorizationStatus.provisional) {
        await _storageService.saveBool(
          HiveConstants.notificationPermissionRequestedKey,
          true,
        );
        return currentStatus;
      }

      final alreadyRequested =
          _storageService.getBool(
            HiveConstants.notificationPermissionRequestedKey,
          ) ??
          false;

      if (!force &&
          (alreadyRequested || currentStatus == AuthorizationStatus.denied)) {
        return currentStatus;
      }

      final settings = await _firebaseMessaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );

      await _storageService.saveBool(
        HiveConstants.notificationPermissionRequestedKey,
        true,
      );

      if (kDebugMode) {
        debugPrint(
          'Notification permission status: ${settings.authorizationStatus.name}',
        );
      }

      return settings.authorizationStatus;
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Failed to request notification permission: $e');
      }
      return AuthorizationStatus.denied;
    }
  }
}
