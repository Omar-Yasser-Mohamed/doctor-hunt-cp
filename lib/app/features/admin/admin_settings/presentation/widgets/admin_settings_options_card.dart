import 'package:doctor_hunt/app/core/extensions/context_extentions.dart';
import 'package:doctor_hunt/app/core/extensions/sized_box_extentions.dart';
import 'package:doctor_hunt/app/core/routing/app_routes.dart';
import 'package:doctor_hunt/app/core/theme/app_colors.dart';
import 'package:doctor_hunt/app/core/theme/app_text_styles.dart';
import 'package:doctor_hunt/app/core/widgets/app_language_bottom_sheet.dart';
import 'package:doctor_hunt/app/core/widgets/notifications_switch.dart';
import 'package:doctor_hunt/app/features/admin/admin_settings/presentation/widgets/admin_settings_option_tile.dart';
import 'package:doctor_hunt/generated/translations.g.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdminSettingsOptionsCard extends StatelessWidget {
  const AdminSettingsOptionsCard({super.key});

  Widget _buildDivider() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Divider(
        height: 1,
        thickness: 1,
        color: AppColors.graySoft,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.05),
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        children: [
          AdminSettingsOptionTile(
            icon: Icons.manage_accounts_outlined,
            title: t.adminProfile,
            subtitle: t.adminProfileSubtitle,
            onTap: () => const AdminEditProfileRoute().push(context),
          ),

          _buildDivider(),

          AdminSettingsOptionTile(
            icon: Icons.lock_reset_rounded,
            title: t.changePassword,
            subtitle: t.changePasswordSubtitle,
            onTap: () => const ChangePasswordRoute().push(context),
          ),

          _buildDivider(),

          AdminSettingsOptionTile(
            icon: Icons.notifications_outlined,
            title: t.notifications,
            subtitle: t.notificationsSubtitle,
            trailing: const NotificationsSwitch(),
          ),

          _buildDivider(),

          AdminSettingsOptionTile(
            icon: Icons.language_rounded,
            title: t.languages,
            subtitle: t.choosePreferredLanguage,
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  context.isArabic ? t.arabic : t.english,
                  style: context.regular12TextSub,
                ),
                4.width,
                const Icon(
                  Icons.chevron_right_rounded,
                  color: AppColors.textSub,
                  size: 20,
                ),
              ],
            ),
            onTap: () => AppLanguageBottomSheet.show(context),
          ),

          _buildDivider(),

          AdminSettingsOptionTile(
            icon: Icons.privacy_tip_outlined,
            title: t.privacyPolicy,
            subtitle: t.privacyPolicySubtitle,
            onTap: () => const PrivacyPolicyRoute().push(context),
          ),

          _buildDivider(),

          AdminSettingsOptionTile(
            icon: Icons.info_outline_rounded,
            title: t.appInformation,
            subtitle: t.buildVersion,
            trailing: Text(
              'v1.0.0',
              style: context.regular12TextSub,
            ),
          ),
        ],
      ),
    );
  }
}
