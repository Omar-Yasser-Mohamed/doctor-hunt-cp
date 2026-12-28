import 'package:doctor_hunt/app/core/shared/notifications/notification_type.dart';
import 'package:equatable/equatable.dart';
import 'package:uuid/uuid.dart';

class NotificationPayload extends Equatable {
  const NotificationPayload({
    required this.type,
    this.notificationId,
    this.appointmentId,
    this.doctorId,
    this.cancelledBy,
    this.rawData = const {},
  });

  final String? notificationId;
  final NotificationType type;
  final String? appointmentId;
  final String? doctorId;
  final String? cancelledBy;
  final Map<String, dynamic> rawData;

  factory NotificationPayload.fromMap(Map<String, dynamic> data) {
    String? readString(String key) {
      final value = data[key];
      if (value == null) return null;
      final trimmed = value.toString().trim();
      return trimmed.isEmpty ? null : trimmed;
    }

    final rawType = readString('type');
    final referenceType = readString('reference_type');
    final referenceId = readString('reference_id');
    final action = readString('action');
    final appointmentId =
        readString('appointment_id') ??
        (referenceType == 'appointment' ? referenceId : null);

    var type = NotificationType.fromValue(rawType);
    if (type == NotificationType.unknown && referenceType == 'appointment') {
      type = switch (action) {
        'write_review' => NotificationType.appointmentCompleted,
        'view_review' => NotificationType.reviewSubmitted,
        'open_appointment' => NotificationType.appointmentBooked,
        _ => NotificationType.unknown,
      };
    }

    return NotificationPayload(
      notificationId: readString('notification_id'),
      type: type,
      appointmentId: appointmentId,
      doctorId: readString('doctor_id'),
      cancelledBy: readString('cancelled_by'),
      rawData: Map<String, dynamic>.unmodifiable(data),
    );
  }

  bool get isValidAppointmentId =>
      appointmentId != null && Uuid.isValidUUID(fromString: appointmentId!);

  bool get isSupported => type != NotificationType.unknown;

  @override
  List<Object?> get props => [
    notificationId,
    type,
    appointmentId,
    doctorId,
    cancelledBy,
  ];
}
