import 'package:material_ui/material_ui.dart';

abstract final class AppColors {
  static const Color primary = Color(0xFF0EBE7F);
  static const Color primaryLight = Color(0xFFE7F8F2);
  static const Color primaryDark = Color(0xFF03905E);

  static const Color secondary = Color(0xFF677294);
  static const Color secondaryLight = Color(0xFF94A3B8);
  static const Color secondaryDark = Color(0xFF475569);

  static const Color textMain = Color(0xFF333333);
  static const Color textSub = Color(0xFF677294);
  static const Color textPlaceholder = Color(0xFF94A3B8);
  static const Color textBorders = Color(0xFFE2E8F0);
  static const Color textDark = Color(0xFF222222);

  static const Color border = Color(0xFFF1F5F9);
  static const Color borderGreenSoft = Color(0xFFD1FAE5);

  static const Color danger = Color(0xFFBA1A1A);
  static const Color dangerLight = Color(0xFFFEE2E2);

  static const Color success = Color(0xFF10B981);
  static const Color successLight = Color(0xFFECFDF5);

  static const Color warning = Color(0xFFE9B02C);
  static const Color warningLight = Color(0xFFFFF7D6);

  static const Color inactive = Color(0xFFF15B5D);
  static const Color inactiveLight = Color(0xFFFFF0F0);

  static const Color activeLight = Color(0xFFE8F8F3);

  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);

  static const Color boxShadow = Color(0x1A000000);

  //others
  static const Color skyBlue = Color(0xFF61CEFF);
  static const Color green = Color(0xFF07D9AD);
  static const Color darkBlue = Color(0xFF17202A);
  static const Color deepBlue = Color(0xFF7B8490);
  static const Color lightGreen = Color(0xFFD5E6E1);
  static const Color greenDeep = Color(0xFF006C49);
  static const Color greenLighter = Color(0xFFE6ECEA);
  static const Color greenSoft = Color(0xFFFAFCFB);
  static const Color graySoft = Color(0xFFE8F0E8);
  static const Color unselectedIcon = Color(0xFF858EA9);
  static const Color red200 = Color(0xFFFA002F);
  static const Color yellow = Color(0xFFF6D060);
  static const Color gray200 = Color(0xFFE2E5EA);
  static const Color gray300 = Color(0xFFCBCBCB);
  static const Color lighterGreen = Color(0xFF0EBE7E);
  static const Color lightGray = Color(0xFFF9F8F8);
  static const Color lightGray2 = Color(0xFFEDEDED);
  static const Color successSoft = Color(0xFF059669);
  static const Color bottomSheetNotice = Color(0xffC4C4C4);
  static const Color red = Color(0xffEB5757);
  static const Color green1 = Color(0xff219653);
  static const Color orange = Color(0xffF2994A);
  static const Color gray1 = Color(0xffD1DED4);
  static const Color grayLight = Color(0xffEEF0F4);
  static const Color textThird = Color(0xff52625E);
  static const Color reviewLight = Color(0xffFFF8E8);

  static Color topGradient = skyBlue.withValues(alpha: .72);
  static Color bottomGradient = primary.withValues(alpha: .3);

  static const Color adminBackground = Color(0xFFF7FAF8);

  // doctor hunt specific
  static const Color dental = Color(0xFF2753F3);
  static const Color dentalLight = Color(0xFF765AFC);
  static const List<Color> dentalGradientColors = [dental, dentalLight];

  static const Color cardiology = Color(0xFF0EBE7F);
  static const Color cardiologyLight = Color(0xFF07D9AD);
  static const List<Color> cardiologyGradientColors = [
    cardiology,
    cardiologyLight,
  ];

  static const Color ophthalmology = Color(0xFFFE7F44);
  static const Color ophthalmologyLight = Color(0xFFFFCF68);
  static const List<Color> ophthalmologyGradientColors = [
    ophthalmology,
    ophthalmologyLight,
  ];

  static const Color dermatology = Color(0xFFFF484C);
  static const Color dermatologyLight = Color(0xFFFF6C60);
  static const List<Color> dermatologyGradientColors = [
    dermatology,
    dermatologyLight,
  ];

  // drawer colors
  static const Color drawerPrimary = Color(0xFF6F7FA1);
  static const Color drawerSecondary = Color(0xFF536184);
  static const List<Color> drawerColors = [drawerPrimary, drawerSecondary];
}
