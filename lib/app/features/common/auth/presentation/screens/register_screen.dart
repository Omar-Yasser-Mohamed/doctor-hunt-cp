import 'package:doctor_hunt/app/core/widgets/patient_scaffold.dart';
import 'package:doctor_hunt/app/features/common/auth/presentation/widgets/register_screen_body.dart';
import 'package:material_ui/material_ui.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppScaffold(child: RegisterScreenBody());
  }
}
