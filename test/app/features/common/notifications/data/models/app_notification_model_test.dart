import 'package:doctor_hunt/app/core/shared/notifications/notification_type.dart';
import 'package:doctor_hunt/app/features/common/notifications/data/models/app_notification_model.dart';
import 'package:doctor_hunt/generated/translations.g.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  tearDown(() async {
    await LocaleSettings.setLocale(AppLocale.en);
  });

  group('AppNotificationModel', () {
    final baseJson = {
      'id': '11111111-1111-4111-8111-111111111111',
      'recipient_user_id': '22222222-2222-4222-8222-222222222222',
      'type': 'appointment_booked',
      'title': 'Appointment Booked',
      'body': 'Your appointment is booked.',
      'data': {
        'appointment_id': '33333333-3333-4333-8333-333333333333',
        'title_ar': 'تم حجز الموعد',
        'body_ar': 'تم حجز موعدك بنجاح.',
      },
      'read_at': null,
      'created_at': '2026-12-28T12:00:00.000Z',
    };

    test(
      'reads and writes recipient_user_id and derives isRead from read_at',
      () {
        final unreadModel = AppNotificationModel.fromJson(baseJson);

        expect(unreadModel.userId, '22222222-2222-4222-8222-222222222222');
        expect(unreadModel.type, NotificationType.appointmentBooked);
        expect(unreadModel.isRead, isFalse);
        expect(unreadModel.toJson()['recipient_user_id'], unreadModel.userId);
        expect(unreadModel.toJson().containsKey('user_id'), isFalse);
        expect(unreadModel.toJson().containsKey('is_read'), isFalse);

        final readModel = AppNotificationModel.fromJson({
          ...baseJson,
          'read_at': '2026-12-28T12:05:00.000Z',
        });
        expect(readModel.isRead, isTrue);
        expect(readModel.readAt, isNotNull);
      },
    );

    test('returns English title and body when locale is English', () async {
      await LocaleSettings.setLocale(AppLocale.en);
      final model = AppNotificationModel.fromJson(baseJson);

      expect(model.localizedTitle(), 'Appointment Booked');
      expect(model.localizedBody(), 'Your appointment is booked.');
    });

    test('returns Arabic title_ar and body_ar when locale is Arabic', () async {
      await LocaleSettings.setLocale(AppLocale.ar);
      final model = AppNotificationModel.fromJson(baseJson);

      expect(model.localizedTitle(), 'تم حجز الموعد');
      expect(model.localizedBody(), 'تم حجز موعدك بنجاح.');
    });

    test('falls back to English when Arabic fields are missing', () async {
      await LocaleSettings.setLocale(AppLocale.ar);
      final model = AppNotificationModel.fromJson({
        ...baseJson,
        'data': const {
          'appointment_id': '33333333-3333-4333-8333-333333333333',
        },
      });

      expect(model.localizedTitle(), 'Appointment Booked');
      expect(model.localizedBody(), 'Your appointment is booked.');
    });

    test(
      'falls back to English when Arabic fields are empty or whitespace',
      () async {
        await LocaleSettings.setLocale(AppLocale.ar);
        final model = AppNotificationModel.fromJson({
          ...baseJson,
          'data': const {
            'appointment_id': '33333333-3333-4333-8333-333333333333',
            'title_ar': '   ',
            'body_ar': '',
          },
        });

        expect(model.localizedTitle(), 'Appointment Booked');
        expect(model.localizedBody(), 'Your appointment is booked.');
      },
    );

    test(
      'never returns whitespace-only text when English is blank and Arabic exists',
      () async {
        await LocaleSettings.setLocale(AppLocale.en);
        final model = AppNotificationModel.fromJson({
          ...baseJson,
          'title': '   ',
          'body': '',
        });

        expect(model.localizedTitle(), 'تم حجز الموعد');
        expect(model.localizedBody(), 'تم حجز موعدك بنجاح.');
      },
    );

    test(
      'supports appointment reminder 24h and 1h types with localization',
      () {
        for (final typeValue in [
          'appointment_reminder_24h',
          'appointment_reminder_1h',
        ]) {
          final model = AppNotificationModel.fromJson({
            ...baseJson,
            'type': typeValue,
            'title': 'Appointment Reminder',
            'body': 'Your appointment is coming up.',
            'data': const {
              'appointment_id': '33333333-3333-4333-8333-333333333333',
              'title_ar': 'تذكير بالموعد',
              'body_ar': 'موعدك قريب.',
            },
          });

          expect(model.type.value, typeValue);
          expect(model.type.isAppointmentEvent, isTrue);
          expect(model.toPayload.isSupported, isTrue);
          expect(model.toPayload.isValidAppointmentId, isTrue);
          expect(model.localizedTitle(AppLocale.en), 'Appointment Reminder');
          expect(
            model.localizedBody(AppLocale.en),
            'Your appointment is coming up.',
          );
          expect(model.localizedTitle(AppLocale.ar), 'تذكير بالموعد');
          expect(model.localizedBody(AppLocale.ar), 'موعدك قريب.');
        }
      },
    );
  });
}
