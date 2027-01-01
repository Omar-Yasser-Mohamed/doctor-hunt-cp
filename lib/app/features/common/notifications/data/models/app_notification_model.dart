import 'package:doctor_hunt/app/core/shared/notifications/notification_payload.dart';
import 'package:doctor_hunt/app/core/shared/notifications/notification_type.dart';
import 'package:doctor_hunt/generated/translations.g.dart';
import 'package:equatable/equatable.dart';

class AppNotificationModel extends Equatable {
  const AppNotificationModel({
    required this.id,
    required this.userId,
    required this.type,
    required this.title,
    required this.body,
    required this.data,
    required this.isRead,
    required this.createdAt,
    this.readAt,
  });

  final String id;
  final String userId;
  final NotificationType type;
  final String title;
  final String body;
  final Map<String, dynamic> data;
  final bool isRead;
  final DateTime? readAt;
  final DateTime createdAt;

  factory AppNotificationModel.fromJson(Map<String, dynamic> json) {
    final rawData = json['data'];
    final parsedData = rawData is Map<String, dynamic>
        ? Map<String, dynamic>.unmodifiable(rawData)
        : rawData is Map
        ? Map<String, dynamic>.unmodifiable(
            rawData.map((k, v) => MapEntry(k.toString(), v)),
          )
        : const <String, dynamic>{};

    final readAtRaw = json['read_at'];
    final readAt = readAtRaw is String && readAtRaw.isNotEmpty
        ? DateTime.parse(readAtRaw).toLocal()
        : null;

    return AppNotificationModel(
      id: json['id']?.toString() ?? '',
      userId: json['recipient_user_id']?.toString() ?? '',
      type: NotificationType.fromValue(json['type']?.toString()),
      title: json['title']?.toString() ?? '',
      body: json['body']?.toString() ?? '',
      data: parsedData,
      isRead: readAt != null,
      readAt: readAt,
      createdAt: DateTime.parse(json['created_at'].toString()).toLocal(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'recipient_user_id': userId,
    'type': type.value,
    'title': title,
    'body': body,
    'data': data,
    'read_at': readAt?.toUtc().toIso8601String(),
    'created_at': createdAt.toUtc().toIso8601String(),
  };

  AppNotificationModel copyWith({
    String? id,
    String? userId,
    NotificationType? type,
    String? title,
    String? body,
    Map<String, dynamic>? data,
    bool? isRead,
    DateTime? readAt,
    DateTime? createdAt,
  }) {
    return AppNotificationModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      type: type ?? this.type,
      title: title ?? this.title,
      body: body ?? this.body,
      data: data ?? this.data,
      isRead: isRead ?? this.isRead,
      readAt: readAt ?? this.readAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  NotificationPayload get toPayload => NotificationPayload.fromMap({
    ...data,
    'notification_id': id,
    'type': type.value,
  });

  String localizedTitle([AppLocale? locale]) {
    final activeLocale = locale ?? LocaleSettings.currentLocale;
    final englishTitle = title.trim();
    final arabicTitle = _readNonEmptyDataString('title_ar');

    if (activeLocale == AppLocale.ar) {
      return arabicTitle ?? englishTitle;
    }

    return englishTitle.isNotEmpty ? englishTitle : (arabicTitle ?? '');
  }

  String localizedBody([AppLocale? locale]) {
    final activeLocale = locale ?? LocaleSettings.currentLocale;
    final englishBody = body.trim();
    final arabicBody = _readNonEmptyDataString('body_ar');

    if (activeLocale == AppLocale.ar) {
      return arabicBody ?? englishBody;
    }

    return englishBody.isNotEmpty ? englishBody : (arabicBody ?? '');
  }

  String? _readNonEmptyDataString(String key) {
    final value = data[key];
    if (value == null) return null;
    final trimmed = value.toString().trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  @override
  List<Object?> get props => [
    id,
    userId,
    type,
    title,
    body,
    data,
    isRead,
    readAt,
    createdAt,
  ];
}
