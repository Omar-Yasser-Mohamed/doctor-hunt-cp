import 'package:doctor_hunt/app/core/widgets/admin_scaffold.dart';
import 'package:doctor_hunt/app/features/common/notifications/presentation/controller/notifications_bloc/notifications_bloc.dart';
import 'package:doctor_hunt/app/features/common/notifications/presentation/widgets/notifications_app_bar.dart';
import 'package:doctor_hunt/app/features/common/notifications/presentation/widgets/notifications_screen_body.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<NotificationsBloc>().add(const LoadNotificationsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return const AdminScaffold(
      appBar: NotificationsAppBar(),
      body: NotificationsScreenBody(),
    );
  }
}
