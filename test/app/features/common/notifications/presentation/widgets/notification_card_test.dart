import 'package:doctor_hunt/app/core/shared/notifications/notification_type.dart';
import 'package:doctor_hunt/app/features/common/notifications/data/models/app_notification_model.dart';
import 'package:doctor_hunt/app/features/common/notifications/presentation/widgets/notification_card.dart';
import 'package:doctor_hunt/generated/translations.g.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  setUpAll(() async {
    await LocaleSettings.setLocale(AppLocale.ar);
    await LocaleSettings.setLocale(AppLocale.en);
  });

  tearDown(() {
    LocaleSettings.setLocaleSync(AppLocale.en);
  });

  Widget buildSubject(AppNotificationModel notification) {
    return TranslationProvider(
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (context, child) {
          return MaterialApp(
            localizationsDelegates: GlobalMaterialLocalizations.delegates,
            supportedLocales: AppLocaleUtils.supportedLocales,
            home: Scaffold(
              body: NotificationCard(notification: notification),
            ),
          );
        },
      ),
    );
  }

  testWidgets('updates displayed notification text when locale changes', (
    tester,
  ) async {
    LocaleSettings.setLocaleSync(AppLocale.en);

    final notification = AppNotificationModel(
      id: '11111111-1111-4111-8111-111111111111',
      userId: '22222222-2222-4222-8222-222222222222',
      type: NotificationType.appointmentReminder24h,
      title: 'Appointment Reminder',
      body: 'Your appointment is tomorrow.',
      data: const {
        'appointment_id': '33333333-3333-4333-8333-333333333333',
        'title_ar': 'تذكير بالموعد',
        'body_ar': 'موعدك غدًا.',
      },
      isRead: false,
      createdAt: DateTime.now(),
    );

    await tester.pumpWidget(buildSubject(notification));
    await tester.pumpAndSettle();

    expect(find.text('Appointment Reminder'), findsOneWidget);
    expect(find.text('Your appointment is tomorrow.'), findsOneWidget);
    expect(find.byIcon(Icons.notifications_active_rounded), findsOneWidget);

    LocaleSettings.setLocaleSync(AppLocale.ar);
    await tester.pumpAndSettle();

    expect(find.text('تذكير بالموعد'), findsOneWidget);
    expect(find.text('موعدك غدًا.'), findsOneWidget);
    expect(find.text('Appointment Reminder'), findsNothing);
    expect(find.text('Your appointment is tomorrow.'), findsNothing);
  });
}
