import 'package:doctor_hunt/app/core/shared/notifications/notification_type.dart';
import 'package:doctor_hunt/app/features/common/notifications/data/models/app_notification_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppNotificationModel', () {
    test(
      'reads and writes recipient_user_id and derives isRead from read_at',
      () {
        final unreadJson = {
          'id': '11111111-1111-4111-8111-111111111111',
          'recipient_user_id': '22222222-2222-4222-8222-222222222222',
          'type': 'appointment_booked',
          'title': 'Appointment Booked',
          'body': 'Your appointment is booked.',
          'data': {'appointment_id': '33333333-3333-4333-8333-333333333333'},
          'read_at': null,
          'created_at': '2026-12-28T12:00:00.000Z',
        };

        final unreadModel = AppNotificationModel.fromJson(unreadJson);

        expect(unreadModel.userId, '22222222-2222-4222-8222-222222222222');
        expect(unreadModel.type, NotificationType.appointmentBooked);
        expect(unreadModel.isRead, isFalse);
        expect(unreadModel.toJson()['recipient_user_id'], unreadModel.userId);
        expect(unreadModel.toJson().containsKey('user_id'), isFalse);
        expect(unreadModel.toJson().containsKey('is_read'), isFalse);

        final readModel = AppNotificationModel.fromJson({
          ...unreadJson,
          'read_at': '2026-12-28T12:05:00.000Z',
        });
        expect(readModel.isRead, isTrue);
        expect(readModel.readAt, isNotNull);
      },
    );
  });
}
