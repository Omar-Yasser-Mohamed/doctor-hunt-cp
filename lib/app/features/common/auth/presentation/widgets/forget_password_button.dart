import 'package:doctor_hunt/app/core/theme/app_text_styles.dart';
import 'package:doctor_hunt/app/features/common/auth/presentation/widgets/forget_password_bottom_sheet.dart';
import 'package:doctor_hunt/generated/translations.g.dart';
import 'package:material_ui/material_ui.dart';

class ForgetPasswordButton extends StatelessWidget {
  const ForgetPasswordButton({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        ForgetPasswordBottomSheet.show(context);
      },
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text(
          t.forgotPassword,
          style: context.regular14Primary,
        ),
      ),
    );
  }
}
