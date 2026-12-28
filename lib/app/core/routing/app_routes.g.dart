// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [
  $splashRoute,
  $onboardingRoute,
  $chooseRoleRoute,
  $loginRoute,
  $registerRoute,
  $patientShellRouteData,
  $patientDoctorDetailsRoute,
  $patientFindDoctorsRoute,
  $patientBookingAppointmentRoute,
  $patientDoctorsListRoute,
  $adminShellRouteData,
  $adminDoctorDetailsRoute,
  $createDoctorRoute,
  $editDoctorRoute,
  $adminDoctorAvailabilityRoute,
  $adminEditProfileRoute,
  $locationPickerRoute,
  $privacyPolicyRoute,
  $patientProfileRoute,
  $appointmentDetailsRoute,
  $changePasswordRoute,
  $notificationsRoute,
];

RouteBase get $splashRoute => GoRouteData.$route(
  path: '/',
  hasOverriddenOnExit: false,
  factory: $SplashRoute._fromState,
);

mixin $SplashRoute on GoRouteData {
  static SplashRoute _fromState(GoRouterState state) => const SplashRoute();

  @override
  String get location => GoRouteData.$location('/');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $onboardingRoute => GoRouteData.$route(
  path: '/onboarding',
  hasOverriddenOnExit: false,
  factory: $OnboardingRoute._fromState,
);

mixin $OnboardingRoute on GoRouteData {
  static OnboardingRoute _fromState(GoRouterState state) =>
      const OnboardingRoute();

  @override
  String get location => GoRouteData.$location('/onboarding');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $chooseRoleRoute => GoRouteData.$route(
  path: '/chooseRole',
  hasOverriddenOnExit: false,
  factory: $ChooseRoleRoute._fromState,
);

mixin $ChooseRoleRoute on GoRouteData {
  static ChooseRoleRoute _fromState(GoRouterState state) =>
      const ChooseRoleRoute();

  @override
  String get location => GoRouteData.$location('/chooseRole');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $loginRoute => GoRouteData.$route(
  path: '/login',
  hasOverriddenOnExit: false,
  factory: $LoginRoute._fromState,
);

mixin $LoginRoute on GoRouteData {
  static LoginRoute _fromState(GoRouterState state) => const LoginRoute();

  @override
  String get location => GoRouteData.$location('/login');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $registerRoute => GoRouteData.$route(
  path: '/register',
  hasOverriddenOnExit: false,
  factory: $RegisterRoute._fromState,
);

mixin $RegisterRoute on GoRouteData {
  static RegisterRoute _fromState(GoRouterState state) => const RegisterRoute();

  @override
  String get location => GoRouteData.$location('/register');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $patientShellRouteData => StatefulShellRouteData.$route(
  factory: $PatientShellRouteDataExtension._fromState,
  branches: [
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/patientHome',
          hasOverriddenOnExit: false,
          factory: $PatientHomeRoute._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/patientFavorite',
          hasOverriddenOnExit: false,
          factory: $PatientFavoriteRoute._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/patientAppointments',
          hasOverriddenOnExit: false,
          factory: $PatientAppointmentsRoute._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/patientSettings',
          hasOverriddenOnExit: false,
          factory: $PatientSettingsRoute._fromState,
        ),
      ],
    ),
  ],
);

extension $PatientShellRouteDataExtension on PatientShellRouteData {
  static PatientShellRouteData _fromState(GoRouterState state) =>
      const PatientShellRouteData();
}

mixin $PatientHomeRoute on GoRouteData {
  static PatientHomeRoute _fromState(GoRouterState state) =>
      const PatientHomeRoute();

  @override
  String get location => GoRouteData.$location('/patientHome');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $PatientFavoriteRoute on GoRouteData {
  static PatientFavoriteRoute _fromState(GoRouterState state) =>
      const PatientFavoriteRoute();

  @override
  String get location => GoRouteData.$location('/patientFavorite');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $PatientAppointmentsRoute on GoRouteData {
  static PatientAppointmentsRoute _fromState(GoRouterState state) =>
      const PatientAppointmentsRoute();

  @override
  String get location => GoRouteData.$location('/patientAppointments');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $PatientSettingsRoute on GoRouteData {
  static PatientSettingsRoute _fromState(GoRouterState state) =>
      const PatientSettingsRoute();

  @override
  String get location => GoRouteData.$location('/patientSettings');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $patientDoctorDetailsRoute => GoRouteData.$route(
  path: '/patientDoctorDetails',
  hasOverriddenOnExit: false,
  factory: $PatientDoctorDetailsRoute._fromState,
);

mixin $PatientDoctorDetailsRoute on GoRouteData {
  static PatientDoctorDetailsRoute _fromState(GoRouterState state) =>
      PatientDoctorDetailsRoute($extra: state.extra as String);

  PatientDoctorDetailsRoute get _self => this as PatientDoctorDetailsRoute;

  @override
  String get location => GoRouteData.$location('/patientDoctorDetails');

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

RouteBase get $patientFindDoctorsRoute => GoRouteData.$route(
  path: '/patientFindDoctors',
  hasOverriddenOnExit: false,
  factory: $PatientFindDoctorsRoute._fromState,
);

mixin $PatientFindDoctorsRoute on GoRouteData {
  static PatientFindDoctorsRoute _fromState(GoRouterState state) =>
      const PatientFindDoctorsRoute();

  @override
  String get location => GoRouteData.$location('/patientFindDoctors');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $patientBookingAppointmentRoute => GoRouteData.$route(
  path: '/patientBookingAppointment',
  hasOverriddenOnExit: false,
  factory: $PatientBookingAppointmentRoute._fromState,
);

mixin $PatientBookingAppointmentRoute on GoRouteData {
  static PatientBookingAppointmentRoute _fromState(GoRouterState state) =>
      PatientBookingAppointmentRoute($extra: state.extra as DoctorModel);

  PatientBookingAppointmentRoute get _self =>
      this as PatientBookingAppointmentRoute;

  @override
  String get location => GoRouteData.$location('/patientBookingAppointment');

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

RouteBase get $patientDoctorsListRoute => GoRouteData.$route(
  path: '/patientDoctorsList',
  hasOverriddenOnExit: false,
  factory: $PatientDoctorsListRoute._fromState,
);

mixin $PatientDoctorsListRoute on GoRouteData {
  static PatientDoctorsListRoute _fromState(GoRouterState state) =>
      PatientDoctorsListRoute($extra: state.extra as DoctorsFilter);

  PatientDoctorsListRoute get _self => this as PatientDoctorsListRoute;

  @override
  String get location => GoRouteData.$location('/patientDoctorsList');

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

RouteBase get $adminShellRouteData => StatefulShellRouteData.$route(
  factory: $AdminShellRouteDataExtension._fromState,
  branches: [
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/adminDoctors',
          hasOverriddenOnExit: false,
          factory: $AdminDoctorsRoute._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/adminAppointments',
          hasOverriddenOnExit: false,
          factory: $AdminAppointmentsRoute._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/adminSettings',
          hasOverriddenOnExit: false,
          factory: $AdminSettingsRoute._fromState,
        ),
      ],
    ),
  ],
);

extension $AdminShellRouteDataExtension on AdminShellRouteData {
  static AdminShellRouteData _fromState(GoRouterState state) =>
      const AdminShellRouteData();
}

mixin $AdminDoctorsRoute on GoRouteData {
  static AdminDoctorsRoute _fromState(GoRouterState state) =>
      const AdminDoctorsRoute();

  @override
  String get location => GoRouteData.$location('/adminDoctors');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $AdminAppointmentsRoute on GoRouteData {
  static AdminAppointmentsRoute _fromState(GoRouterState state) =>
      const AdminAppointmentsRoute();

  @override
  String get location => GoRouteData.$location('/adminAppointments');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $AdminSettingsRoute on GoRouteData {
  static AdminSettingsRoute _fromState(GoRouterState state) =>
      const AdminSettingsRoute();

  @override
  String get location => GoRouteData.$location('/adminSettings');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $adminDoctorDetailsRoute => GoRouteData.$route(
  path: '/adminDoctorDetails',
  hasOverriddenOnExit: false,
  factory: $AdminDoctorDetailsRoute._fromState,
);

mixin $AdminDoctorDetailsRoute on GoRouteData {
  static AdminDoctorDetailsRoute _fromState(GoRouterState state) =>
      AdminDoctorDetailsRoute($extra: state.extra as String);

  AdminDoctorDetailsRoute get _self => this as AdminDoctorDetailsRoute;

  @override
  String get location => GoRouteData.$location('/adminDoctorDetails');

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

RouteBase get $createDoctorRoute => GoRouteData.$route(
  path: '/adminCreateDoctor',
  hasOverriddenOnExit: false,
  factory: $CreateDoctorRoute._fromState,
);

mixin $CreateDoctorRoute on GoRouteData {
  static CreateDoctorRoute _fromState(GoRouterState state) =>
      const CreateDoctorRoute();

  @override
  String get location => GoRouteData.$location('/adminCreateDoctor');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $editDoctorRoute => GoRouteData.$route(
  path: '/adminEditDoctor',
  hasOverriddenOnExit: false,
  factory: $EditDoctorRoute._fromState,
);

mixin $EditDoctorRoute on GoRouteData {
  static EditDoctorRoute _fromState(GoRouterState state) =>
      EditDoctorRoute($extra: state.extra as DoctorModel);

  EditDoctorRoute get _self => this as EditDoctorRoute;

  @override
  String get location => GoRouteData.$location('/adminEditDoctor');

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

RouteBase get $adminDoctorAvailabilityRoute => GoRouteData.$route(
  path: '/adminDoctorAvailability',
  hasOverriddenOnExit: false,
  factory: $AdminDoctorAvailabilityRoute._fromState,
);

mixin $AdminDoctorAvailabilityRoute on GoRouteData {
  static AdminDoctorAvailabilityRoute _fromState(GoRouterState state) =>
      AdminDoctorAvailabilityRoute($extra: state.extra as DoctorModel);

  AdminDoctorAvailabilityRoute get _self =>
      this as AdminDoctorAvailabilityRoute;

  @override
  String get location => GoRouteData.$location('/adminDoctorAvailability');

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

RouteBase get $adminEditProfileRoute => GoRouteData.$route(
  path: '/adminEditProfile',
  hasOverriddenOnExit: false,
  factory: $AdminEditProfileRoute._fromState,
);

mixin $AdminEditProfileRoute on GoRouteData {
  static AdminEditProfileRoute _fromState(GoRouterState state) =>
      const AdminEditProfileRoute();

  @override
  String get location => GoRouteData.$location('/adminEditProfile');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $locationPickerRoute => GoRouteData.$route(
  path: '/locationPicker',
  hasOverriddenOnExit: false,
  factory: $LocationPickerRoute._fromState,
);

mixin $LocationPickerRoute on GoRouteData {
  static LocationPickerRoute _fromState(GoRouterState state) =>
      const LocationPickerRoute();

  @override
  String get location => GoRouteData.$location('/locationPicker');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $privacyPolicyRoute => GoRouteData.$route(
  path: '/privacyPolicy',
  hasOverriddenOnExit: false,
  factory: $PrivacyPolicyRoute._fromState,
);

mixin $PrivacyPolicyRoute on GoRouteData {
  static PrivacyPolicyRoute _fromState(GoRouterState state) =>
      const PrivacyPolicyRoute();

  @override
  String get location => GoRouteData.$location('/privacyPolicy');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $patientProfileRoute => GoRouteData.$route(
  path: '/patientProfile',
  hasOverriddenOnExit: false,
  factory: $PatientProfileRoute._fromState,
);

mixin $PatientProfileRoute on GoRouteData {
  static PatientProfileRoute _fromState(GoRouterState state) =>
      const PatientProfileRoute();

  @override
  String get location => GoRouteData.$location('/patientProfile');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $appointmentDetailsRoute => GoRouteData.$route(
  path: '/appointmentDetails/:appointmentId',
  hasOverriddenOnExit: false,
  factory: $AppointmentDetailsRoute._fromState,
);

mixin $AppointmentDetailsRoute on GoRouteData {
  static AppointmentDetailsRoute _fromState(GoRouterState state) =>
      AppointmentDetailsRoute(
        appointmentId: state.pathParameters['appointmentId']!,
      );

  AppointmentDetailsRoute get _self => this as AppointmentDetailsRoute;

  @override
  String get location => GoRouteData.$location(
    '/appointmentDetails/${Uri.encodeComponent(_self.appointmentId)}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $changePasswordRoute => GoRouteData.$route(
  path: '/changePassword',
  hasOverriddenOnExit: false,
  factory: $ChangePasswordRoute._fromState,
);

mixin $ChangePasswordRoute on GoRouteData {
  static ChangePasswordRoute _fromState(GoRouterState state) =>
      const ChangePasswordRoute();

  @override
  String get location => GoRouteData.$location('/changePassword');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $notificationsRoute => GoRouteData.$route(
  path: '/notifications',
  hasOverriddenOnExit: false,
  factory: $NotificationsRoute._fromState,
);

mixin $NotificationsRoute on GoRouteData {
  static NotificationsRoute _fromState(GoRouterState state) =>
      const NotificationsRoute();

  @override
  String get location => GoRouteData.$location('/notifications');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}
