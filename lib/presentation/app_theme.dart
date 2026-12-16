import 'package:cupertino_ui/cupertino_ui.dart';

/// クリムゾン案の配色(共通デザインシステムから変えるのは色だけ)。
abstract final class AppColors {
  static const primary = Color(0xFFBF001A);
  static const accentBg = Color(0xFFFDEAED);
  static const ink = Color(0xFF010101);
  static const sub = Color(0xFF595959);
  static const line = Color(0xFFD9D9D9);
  static const group = Color(0xFFF7F7F7);
  static const tile = Color(0xFFFFFFFF);
}

abstract final class AppSpacing {
  static const s2 = 8.0;
  static const s3 = 12.0;
  static const s4 = 16.0;
  static const s6 = 24.0;
  static const radius3xl = 24.0;
  static const buttonHeight = 50.0;
}

const appTheme = CupertinoThemeData(
  brightness: Brightness.light,
  primaryColor: AppColors.primary,
  scaffoldBackgroundColor: AppColors.group,
  barBackgroundColor: AppColors.tile,
);
