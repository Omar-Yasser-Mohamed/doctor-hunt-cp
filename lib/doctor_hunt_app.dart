import 'package:doctor_hunt/app/core/di/injectable.dart';
import 'package:doctor_hunt/app/core/routing/app_routes.dart';
import 'package:doctor_hunt/app/core/theme/app_theme.dart';
import 'package:doctor_hunt/app/core/utils/app_toasts.dart';
import 'package:doctor_hunt/app/core/shared/controllers/locale_bloc/locale_bloc.dart';
import 'package:doctor_hunt/app/features/common/user/presentation/controller/bloc/user_bloc.dart';
import 'package:doctor_hunt/app/features/patient/patient_favorite_doctors/presentation/controller/patient_favorite_doctors_bloc/patient_favorite_doctors_bloc.dart';
import 'package:doctor_hunt/generated/translations.g.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:toastification/toastification.dart';

class DoctorHuntApp extends StatelessWidget {
  const DoctorHuntApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          lazy: false,
          create: (context) => getIt<UserBloc>()..add(const GetUserEvent()),
        ),
        BlocProvider(
          create: (context) =>
              getIt<LocaleBloc>()..add(const GetInitialLocaleEvent()),
        ),
        BlocProvider(
          create: (context) => getIt<PatientFavoriteDoctorsBloc>(),
        ),
      ],
      child: BlocBuilder<LocaleBloc, LocaleState>(
        buildWhen: (previous, current) => previous.locale != current.locale,
        builder: (context, state) {
          return TranslationProvider(
            child: ScreenUtilInit(
              designSize: const Size(375, 812),
              minTextAdapt: true,
              splitScreenMode: true,
              builder: (context, child) {
                return ToastificationWrapper(
                  child: MaterialApp.router(
                    title: 'Doctor Hunt',
                    debugShowCheckedModeBanner: false,
                    theme: AppTheme.lightTheme,
                    routerConfig: router,
                    localizationsDelegates:
                        GlobalMaterialLocalizations.delegates,
                    supportedLocales: AppLocaleUtils.supportedLocales,
                    locale: state.locale.flutterLocale,
                    builder: (context, child) {
                      return BlocListener<LocaleBloc, LocaleState>(
                        listenWhen: (previous, current) =>
                            current is LocaleSyncFailure,
                        listener: (context, state) {
                          if (state is LocaleSyncFailure) {
                            AppToasts.showError(
                              context,
                              state.failure.message,
                            );
                          }
                        },
                        child: child ?? const SizedBox.shrink(),
                      );
                    },
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
