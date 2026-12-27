import 'package:material_ui/material_ui.dart';

extension SizedBoxExtention on num {
  SizedBox get height => SizedBox(height: toDouble());
  SizedBox get width => SizedBox(width: toDouble());
}
