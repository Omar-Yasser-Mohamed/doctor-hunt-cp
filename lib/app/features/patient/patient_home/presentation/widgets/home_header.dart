import 'package:doctor_hunt/app/core/routing/app_routes.dart';
import 'package:doctor_hunt/app/core/shared/controllers/locale_bloc/locale_bloc.dart';
import 'package:doctor_hunt/app/core/theme/app_text_styles.dart';
import 'package:doctor_hunt/app/core/widgets/notification_button.dart';
import 'package:doctor_hunt/app/core/widgets/patient_nav_bar.dart';
import 'package:doctor_hunt/app/features/common/user/presentation/controller/bloc/user_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:doctor_hunt/app/core/theme/app_colors.dart';
import 'package:doctor_hunt/app/core/extensions/context_extentions.dart';
import 'package:doctor_hunt/app/core/extensions/sized_box_extentions.dart';
import 'package:doctor_hunt/app/core/widgets/app_text_field.dart';
import 'package:doctor_hunt/generated/translations.g.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.only(
            top: context.topPadding + 16,
            left: 20.w,
            right: 20.w,
            bottom: 52.h,
          ),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: context.isArabic
                  ? Alignment.centerRight
                  : Alignment.centerLeft,
              end: context.isArabic
                  ? Alignment.centerLeft
                  : Alignment.centerRight,
              colors: const [
                AppColors.lighterGreen,
                AppColors.green,
              ],
            ),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(24.r),
              bottomRight: Radius.circular(24.r),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BlocBuilder<UserBloc, UserState>(
                      builder: (context, state) {
                        if (state is UserSuccess) {
                          return Text(
                            t.hi(name: state.user.user.name),
                            overflow: TextOverflow.ellipsis,
                            style: context.light20White,
                          );
                        }
                        return const SizedBox.shrink();
                      },
                    ),

                    2.height,

                    Text(
                      t.findYourDoctor,
                      style: context.bold24White,
                    ),
                  ],
                ),
              ),

              8.width,

              const _HeaderActionBox(
                child: NotificationButton(
                  iconColor: AppColors.white,
                  iconSize: 24,
                  positionRight: -10,
                  positionTop: -10,
                ),
              ),

              8.width,

              const _HomeDrawerButton(),
            ],
          ),
        ),

        const _HomeSearchButton(),
      ],
    );
  }
}

class _HeaderActionBox extends StatelessWidget {
  const _HeaderActionBox({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(12),
      ),
      child: child,
    );
  }
}

class _HomeDrawerButton extends StatelessWidget {
  const _HomeDrawerButton();

  @override
  Widget build(BuildContext context) {
    return _HeaderActionBox(
      child: GestureDetector(
        onTap: () {
          DrawerControllerProvider.of(context).showDrawer();
        },
        behavior: HitTestBehavior.opaque,
        child: const Padding(
          padding: EdgeInsets.all(8.0),
          child: Icon(
            Icons.menu_rounded,
            color: AppColors.white,
            size: 24,
          ),
        ),
      ),
    );
  }
}

class _HomeSearchButton extends StatelessWidget {
  const _HomeSearchButton();

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: Offset(0, -28.h),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withValues(alpha: .08),
              blurRadius: 20,
              offset: const Offset(0, 0),
            ),
          ],
        ),
        child: BlocBuilder<LocaleBloc, LocaleState>(
          builder: (context, state) {
            return AppTextField(
              hintText: t.search,
              readOnly: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6.r),
                borderSide: BorderSide.none,
              ),
              suffixIcon: const Icon(
                Icons.close,
                color: AppColors.textSub,
              ),
              prefixIcon: const Icon(
                Icons.search_rounded,
                color: AppColors.textSub,
              ),
              onTap: () {
                const PatientFindDoctorsRoute().push(context);
              },
            );
          },
        ),
      ),
    );
  }
}
