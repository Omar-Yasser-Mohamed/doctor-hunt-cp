import 'package:bloc_test/bloc_test.dart';
import 'package:doctor_hunt/app/core/di/injectable.dart';
import 'package:doctor_hunt/app/core/error/failure.dart';
import 'package:doctor_hunt/app/core/error/failure_code.dart';
import 'package:doctor_hunt/app/core/shared/enums/user_role.dart';
import 'package:doctor_hunt/app/core/shared/models/current_user_model.dart';
import 'package:doctor_hunt/app/core/shared/models/user_model.dart';
import 'package:doctor_hunt/app/core/shared/notifications/notification_router.dart';
import 'package:doctor_hunt/app/core/widgets/app_button.dart';
import 'package:doctor_hunt/app/core/widgets/app_text_field.dart';
import 'package:doctor_hunt/app/features/admin/admin_doctors/presentation/controller/admin_doctors_bloc/admin_doctors_bloc.dart';
import 'package:doctor_hunt/app/features/admin/admin_doctors/presentation/screens/admin_doctors_screen.dart';
import 'package:doctor_hunt/app/features/common/auth/presentation/controller/register_bloc/register_bloc.dart';
import 'package:doctor_hunt/app/features/common/auth/presentation/widgets/register_form.dart';
import 'package:doctor_hunt/app/features/common/user/presentation/controller/bloc/user_bloc.dart';
import 'package:doctor_hunt/app/features/patient/patient_home/presentation/controller/patient_home_bloc/patient_home_bloc.dart';
import 'package:doctor_hunt/app/features/patient/patient_home/presentation/screens/patient_home_screen.dart';
import 'package:doctor_hunt/generated/translations.g.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';

class MockRegisterBloc extends MockBloc<RegisterEvent, RegisterState>
    implements RegisterBloc {}

class MockUserBloc extends MockBloc<UserEvent, UserState> implements UserBloc {}

class MockPatientHomeBloc extends MockBloc<PatientHomeEvent, PatientHomeState>
    implements PatientHomeBloc {}

class MockAdminDoctorsBloc
    extends MockBloc<AdminDoctorsEvent, AdminDoctorsState>
    implements AdminDoctorsBloc {}

class MockNotificationRouter extends Mock implements NotificationRouter {}

class FakeRegisterRequest extends Fake implements RegisterEvent {}

class FakeCurrentUserModel extends Fake implements CurrentUserModel {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late MockRegisterBloc registerBloc;
  late MockUserBloc userBloc;
  late MockPatientHomeBloc patientHomeBloc;
  late MockAdminDoctorsBloc adminDoctorsBloc;
  late MockNotificationRouter notificationRouter;
  late GoRouter testRouter;

  setUp(() {
    registerBloc = MockRegisterBloc();
    userBloc = MockUserBloc();
    patientHomeBloc = MockPatientHomeBloc();
    adminDoctorsBloc = MockAdminDoctorsBloc();
    notificationRouter = MockNotificationRouter();

    if (getIt.isRegistered<NotificationRouter>()) {
      getIt.unregister<NotificationRouter>();
    }
    getIt.registerSingleton<NotificationRouter>(notificationRouter);

    when(() => registerBloc.state).thenReturn(RegisterInitial());
    when(() => userBloc.state).thenReturn(const UserInitial());
    when(() => patientHomeBloc.state).thenReturn(PatientHomeInitial());
    when(() => adminDoctorsBloc.state).thenReturn(AdminDoctorsInitial());
    when(
      () => notificationRouter.resolvePendingNavigation(
        user: any(named: 'user'),
        establishBaseRoute: any(named: 'establishBaseRoute'),
      ),
    ).thenReturn(false);

    testRouter = GoRouter(
      initialLocation: '/register',
      initialExtra: UserRole.patient,
      routes: [
        GoRoute(
          path: '/register',
          builder: (context, state) {
            return MultiBlocProvider(
              providers: [
                BlocProvider<RegisterBloc>.value(value: registerBloc),
                BlocProvider<UserBloc>.value(value: userBloc),
              ],
              child: const Scaffold(
                body: RegisterForm(),
              ),
            );
          },
        ),
        GoRoute(
          path: '/patientHome',
          builder: (context, state) {
            return BlocProvider<PatientHomeBloc>.value(
              value: patientHomeBloc,
              child: const PatientHomeScreen(),
            );
          },
        ),
        GoRoute(
          path: '/adminDoctors',
          builder: (context, state) {
            return BlocProvider<AdminDoctorsBloc>.value(
              value: adminDoctorsBloc,
              child: const AdminDoctorsScreen(),
            );
          },
        ),
      ],
    );
  });

  setUpAll(() {
    registerFallbackValue(FakeRegisterRequest());
    registerFallbackValue(FakeCurrentUserModel());
    LocaleSettings.setLocale(AppLocale.en);
  });

  tearDown(() {
    if (getIt.isRegistered<NotificationRouter>()) {
      getIt.unregister<NotificationRouter>();
    }
    registerBloc.close();
    userBloc.close();
    patientHomeBloc.close();
    adminDoctorsBloc.close();
  });

  Widget makeTestableWidget({
    required RegisterBloc registerBloc,
  }) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      child: MaterialApp.router(
        routerConfig: testRouter,
        builder: (context, child) {
          return BlocProvider<RegisterBloc>.value(
            value: registerBloc,
            child: child,
          );
        },
      ),
    );
  }

  testWidgets('register form render success', (tester) async {
    await tester.pumpWidget(makeTestableWidget(registerBloc: registerBloc));
    expect(find.byType(AppTextField), findsNWidgets(3));
    expect(find.byType(TermsAgreeButton), findsOneWidget);
    expect(find.byType(AppButton), findsOneWidget);
  });

  testWidgets(
    'invalid validation',
    (tester) async {
      await tester.pumpWidget(
        makeTestableWidget(
          registerBloc: registerBloc,
        ),
      );

      // Agree to terms so button becomes active
      await tester.tap(find.byType(TermsAgreeButton));
      await tester.pump();

      await tester.tap(find.byType(AppButton));
      await tester.pump();

      verifyNever(
        () => registerBloc.add(any()),
      );
    },
  );

  testWidgets(
    'submit register when form is valid',
    (tester) async {
      await tester.pumpWidget(
        makeTestableWidget(
          registerBloc: registerBloc,
        ),
      );

      final textFields = find.byType(AppTextField);

      await tester.enterText(
        textFields.at(0),
        'Omar',
      );

      await tester.enterText(
        textFields.at(1),
        'omar@gmail.com',
      );

      await tester.enterText(
        textFields.at(2),
        'Omar123!',
      );

      await tester.tap(find.byType(TermsAgreeButton));
      await tester.pump();

      await tester.tap(find.byType(AppButton));
      await tester.pump();

      verify(
        () => registerBloc.add(
          RegisterSubmitted(
            email: "omar@gmail.com",
            name: "Omar",
            password: 'Omar123!',
          ),
        ),
      ).called(1);
    },
  );

  testWidgets(
    'passes loading state to AppButton to showing loading indecator',
    (tester) async {
      when(() => registerBloc.state).thenReturn(RegisterLoading());

      await tester.pumpWidget(
        makeTestableWidget(registerBloc: registerBloc),
      );

      final button = tester.widget<AppButton>(
        find.byType(AppButton),
      );

      expect(button.isLoading, isTrue);
    },
  );

  testWidgets(
    'showing snake bar in failure state',
    (tester) async {
      final failure = AppFailure(
        message: t.errors.userNotFound,
        code: FailureCode.userNotFound,
      );

      whenListen(
        registerBloc,
        Stream.fromIterable([
          RegisterLoading(),
          RegisterFailure(failure),
        ]),
        initialState: RegisterInitial(),
      );

      await tester.pumpWidget(
        makeTestableWidget(
          registerBloc: registerBloc,
        ),
      );

      await tester.pump();
      await tester.pump();

      expect(
        find.text(t.errors.userNotFound),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'navigate to patient home on success register',
    (tester) async {
      tester.view.physicalSize = const Size(375, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final user = CurrentUserModel(
        user: UserModel(
          id: '1',
          email: 'omar@gmail.com',
          name: 'Omar',
          userRole: UserRole.patient,
          image: null,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
      );

      whenListen(
        registerBloc,
        Stream.fromIterable([
          RegisterLoading(),
          RegisterSuccess(user),
        ]),
        initialState: RegisterInitial(),
      );

      await tester.pumpWidget(
        makeTestableWidget(
          registerBloc: registerBloc,
        ),
      );

      // Bounded pumps instead of pumpAndSettle: the destination screen
      // shows a shimmer with an infinite animation that never settles.
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pump(const Duration(seconds: 1));

      verify(() => userBloc.add(const GetUserEvent())).called(1);
      verify(
        () => notificationRouter.resolvePendingNavigation(
          user: user,
          establishBaseRoute: true,
        ),
      ).called(1);
      expect(
        find.byType(PatientHomeScreen),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'skips default navigation when pending notification handles register success',
    (tester) async {
      final user = CurrentUserModel(
        user: UserModel(
          id: '1',
          email: 'omar@gmail.com',
          name: 'Omar',
          userRole: UserRole.patient,
          image: null,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
      );

      when(
        () => notificationRouter.resolvePendingNavigation(
          user: user,
          establishBaseRoute: true,
        ),
      ).thenReturn(true);

      whenListen(
        registerBloc,
        Stream.fromIterable([
          RegisterLoading(),
          RegisterSuccess(user),
        ]),
        initialState: RegisterInitial(),
      );

      await tester.pumpWidget(
        makeTestableWidget(
          registerBloc: registerBloc,
        ),
      );

      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));

      verify(() => userBloc.add(const GetUserEvent())).called(1);
      verify(
        () => notificationRouter.resolvePendingNavigation(
          user: user,
          establishBaseRoute: true,
        ),
      ).called(1);
      expect(find.byType(PatientHomeScreen), findsNothing);
      expect(find.byType(AdminDoctorsScreen), findsNothing);
    },
  );

  testWidgets(
    'navigate to admin home on success register',
    (tester) async {
      tester.view.physicalSize = const Size(375, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final user = CurrentUserModel(
        user: UserModel(
          id: '1',
          email: 'omar@gmail.com',
          name: 'Omar',
          userRole: UserRole.admin,
          image: null,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
      );

      whenListen(
        registerBloc,
        Stream.fromIterable([
          RegisterLoading(),
          RegisterSuccess(user),
        ]),
        initialState: RegisterInitial(),
      );

      await tester.pumpWidget(
        makeTestableWidget(
          registerBloc: registerBloc,
        ),
      );

      // Bounded pumps instead of pumpAndSettle: the destination screen
      // shows a shimmer with an infinite animation that never settles.
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pump(const Duration(seconds: 1));

      verify(() => userBloc.add(const GetUserEvent())).called(1);
      expect(
        find.byType(AdminDoctorsScreen),
        findsOneWidget,
      );
    },
  );
}
