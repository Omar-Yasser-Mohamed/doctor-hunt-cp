import 'dart:convert';

import 'package:doctor_hunt/app/core/shared/notifications/notification_payload.dart';
import 'package:doctor_hunt/app/core/shared/notifications/notification_router.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:injectable/injectable.dart';

abstract class LocalNotificationService {
  Future<void> initialize();
  Future<void> showFromRemoteMessage(RemoteMessage message);
}

@LazySingleton(as: LocalNotificationService)
class LocalNotificationServiceImpl implements LocalNotificationService {
  LocalNotificationServiceImpl(
    this._plugin,
    this._notificationRouter,
  );

  static const AndroidNotificationChannel _defaultChannel =
      AndroidNotificationChannel(
        'doctor_hunt_notifications',
        'Doctor Hunt Notifications',
        description: 'Appointment updates and reminders',
        importance: Importance.high,
      );

  final FlutterLocalNotificationsPlugin _plugin;
  final NotificationRouter _notificationRouter;
  bool _initialized = false;

  @override
  Future<void> initialize() async {
    if (_initialized) {
      return;
    }

    const androidSettings = AndroidInitializationSettings(
      '@mipmap/launcher_icon',
    );
    const darwinSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );

    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: darwinSettings,
    );

    await _plugin.initialize(
      settings: initSettings,
      onDidReceiveNotificationResponse: _onNotificationResponse,
    );

    final androidImplementation = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    await androidImplementation?.createNotificationChannel(_defaultChannel);

    _initialized = true;
  }

  @override
  Future<void> showFromRemoteMessage(RemoteMessage message) async {
    final title = message.notification?.title?.trim();
    final body = message.notification?.body?.trim();

    if ((title == null || title.isEmpty) && (body == null || body.isEmpty)) {
      return;
    }

    if (!_initialized) {
      await initialize();
    }

    final notificationDetails = NotificationDetails(
      android: AndroidNotificationDetails(
        _defaultChannel.id,
        _defaultChannel.name,
        channelDescription: _defaultChannel.description,
        importance: Importance.high,
        priority: Priority.high,
        icon: '@mipmap/launcher_icon',
      ),
      iOS: const DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      ),
    );

    final payloadJson = message.data.isEmpty ? null : jsonEncode(message.data);
    final notificationId =
        message.data['notification_id']?.hashCode ??
        message.messageId?.hashCode ??
        DateTime.now().millisecondsSinceEpoch.remainder(1 << 31);

    await _plugin.show(
      id: notificationId & 0x7fffffff,
      title: title,
      body: body,
      notificationDetails: notificationDetails,
      payload: payloadJson,
    );
  }

  void _onNotificationResponse(NotificationResponse response) {
    final rawPayload = response.payload;
    if (rawPayload == null || rawPayload.trim().isEmpty) {
      return;
    }

    try {
      final decoded = jsonDecode(rawPayload);
      if (decoded is Map) {
        final data = decoded.map((k, v) => MapEntry(k.toString(), v));
        final payload = NotificationPayload.fromMap(data);
        _notificationRouter.handleNotificationTap(
          payload,
          source: NotificationNavigationSource.foreground,
        );
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Failed to parse local notification payload: $e');
      }
    }
  }
}
