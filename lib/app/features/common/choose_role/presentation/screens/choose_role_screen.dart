import 'package:doctor_hunt/app/core/widgets/patient_scaffold.dart';
import 'package:doctor_hunt/app/features/common/choose_role/presentation/widgets/choose_role_screen_body.dart';
import 'package:material_ui/material_ui.dart';

class ChooseRoleScreen extends StatelessWidget {
  const ChooseRoleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppScaffold(
      child: ChooseRoleScreenBody(),
    );
  }
}
