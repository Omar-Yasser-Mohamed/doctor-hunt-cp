import 'package:doctor_hunt/app/core/constants/supabase_constants.dart';
import 'package:doctor_hunt/app/core/di/injectable.dart';
import 'package:doctor_hunt/app/core/shared/services/fcm_service.dart';
import 'package:doctor_hunt/app/core/shared/services/local_notification_service.dart';
import 'package:doctor_hunt/app/core/utils/app_bloc_observer.dart';
import 'package:doctor_hunt/doctor_hunt_app.dart';
import 'package:doctor_hunt/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: ".env");

  if (Firebase.apps.isEmpty) {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  }

  await Supabase.initialize(
    url: SupabaseConstants.supabaseUrl,
    publishableKey: SupabaseConstants.supabaseAnonKey,
  );

  Bloc.observer = const AppBlocObserver();

  await setupGetIt();

  await getIt<LocalNotificationService>().initialize();

  final fcmService = getIt<FcmService>();
  fcmService.initializeRegistrationListener();
  await fcmService.initializeNotificationListeners();

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  runApp(const DoctorHuntApp());
}
