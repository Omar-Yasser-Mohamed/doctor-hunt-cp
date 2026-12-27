import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

extension ContextExtention on BuildContext {
  Size get screenSize => MediaQuery.sizeOf(this);
  double get screenHeight => MediaQuery.sizeOf(this).height;
  double get screenWidth => MediaQuery.sizeOf(this).width;
  double get bottomPadding => MediaQuery.viewPaddingOf(this).bottom;
  double get topPadding => MediaQuery.viewPaddingOf(this).top;

  bool get isArabic => Localizations.localeOf(this).languageCode == 'ar';
  bool get isEnglish => Localizations.localeOf(this).languageCode == 'en';

  bool get isLandscape =>
      MediaQuery.of(this).orientation == Orientation.landscape;
  bool get isPortrait =>
      MediaQuery.of(this).orientation == Orientation.portrait;

  T extra<T>() => GoRouterState.of(this).extra as T;
}
