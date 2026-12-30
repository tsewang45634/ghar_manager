import 'package:ghar_manager/theme/app_color.dart';
import 'package:material_ui/material_ui.dart';

ThemeData getApplicationThemeData() {
  final radius = BorderRadius.circular(8);

  return ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColor.primary,
      primary: AppColor.primary,
      secondary: AppColor.secondary,
      surface: AppColor.background,
    ),
    fontFamily: 'Figtree',
    appBarTheme: const AppBarThemeData(
      backgroundColor: AppColor.background,
      centerTitle: false,
    ),
    inputDecorationTheme: InputDecorationThemeData(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(borderRadius: radius),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(64, 48),
        shape: RoundedRectangleBorder(borderRadius: radius),
      ),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: AppColor.primary,
      unselectedItemColor: Colors.grey,
    ),
  );
}