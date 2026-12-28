import 'package:material_ui/material_ui.dart';

class AppTheme {
  // SafeMarga brand colors
  static const Color primaryColor = Color(0xFF163D2B);
  static const Color secondaryColor = Color(0xFF087A5B);

  // Background and card colors
  static const Color backgroundColor = Color(0xFFF7F9F8);
  static const Color cardColor = Color(0xFFFFFFFF);

  // Text colors
  static const Color headingColor = Color(0xFF1C2924);
  static const Color bodyTextColor = Color(0xFF64716B);

  // Status colors
  static const Color lowRiskColor = Color(0xFF087A5B);
  static const Color moderateRiskColor = Color(0xFFF0A12B);
  static const Color highRiskColor = Color(0xFFB4234D);
  static const Color lowRiskBackgroundColor = Color(0xFFE1F3E8);
  static const Color moderateRiskBackgroundColor = Color(0xFFFFF1D6);
  static const Color highRiskBackgroundColor = Color(0xFFFDE2E2);

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,

    // Global font
    fontFamily: 'Poppins',

    // Application colors
    colorScheme: ColorScheme.light(
      primary: primaryColor,
      secondary: secondaryColor,
      surface: cardColor,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onSurface: headingColor,
      error: highRiskColor,
    ),

    primaryColor: primaryColor,
    scaffoldBackgroundColor: backgroundColor,

    // App bar theme
    appBarTheme: const AppBarTheme(
      backgroundColor: backgroundColor,
      foregroundColor: headingColor,
      elevation: 0,
      centerTitle: false,
    ),

    // Text theme
    textTheme: const TextTheme(
      headlineSmall: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        color: headingColor,
      ),

      titleLarge: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: headingColor,
      ),

      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: headingColor,
      ),

      bodyLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: bodyTextColor,
      ),

      bodyMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: bodyTextColor,
      ),

      bodySmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: bodyTextColor,
      ),
    ),

    // Elevated button theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(
          horizontal: 24,
          vertical: 14,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: const TextStyle(
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w600,
          fontSize: 14,
        ),
      ),
    ),

    // Input field theme
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: cardColor,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 14,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: Color(0xFFE5E9EC),
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: Color(0xFFE5E9EC),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: secondaryColor,
          width: 1.5,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: highRiskColor),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: highRiskColor, width: 1.5),
      ),
      hintStyle: const TextStyle(
        fontSize: 14,
        color: bodyTextColor,
      ),
    ),

    // Bottom navigation theme
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: cardColor,
      selectedItemColor: secondaryColor,
      unselectedItemColor: bodyTextColor,
      type: BottomNavigationBarType.fixed,
      elevation: 8,
    ),

    // Divider color
    dividerColor: const Color(0xFFE5E9EC),
  );
}
