import 'package:flutter/material.dart';

/// ---------------------------------------------------------------------
/// Noor-e-Yumi — "Daily Islamic Wisdom" App Theme
/// Central place for all colors, text styles, spacing and ThemeData.
/// ---------------------------------------------------------------------

class AppColors {
  AppColors._();

  static const darkGreen = Color(0xFF13402B);
  static const darkGreenGradientEnd = Color(0xFF0D2E1F);
  static const gold = Color(0xFFD9A94E);
  static const cream = Color(0xFFF3EEDD);
  static const textDark = Color(0xFF1F2A22);
  static const hintGrey = Color(0xFF9B9B93);
  static const fieldFill = Colors.white;
  static const fieldBorder = Color(0xFFE0DCC9);
  static const error = Color(0xFFD64545);
}

class AppGradients {
  AppGradients._();

  static const headerGreen = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [AppColors.darkGreen, AppColors.darkGreenGradientEnd],
  );
}

class AppTextStyles {
  AppTextStyles._();

  static const heading = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.bold,
    color: AppColors.darkGreen,
  );

  static const subheading = TextStyle(fontSize: 15, color: AppColors.hintGrey);

  static const fieldLabel = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.textDark,
  );

  static const hint = TextStyle(color: AppColors.hintGrey);

  static const brandTitle = TextStyle(
    color: Colors.white,
    fontSize: 24,
    fontWeight: FontWeight.bold,
  );

  static const brandSubtitle = TextStyle(color: Colors.white70, fontSize: 14);

  static const buttonLabel = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );

  static const link = TextStyle(
    color: AppColors.darkGreen,
    fontWeight: FontWeight.bold,
  );

  static const errorText = TextStyle(color: AppColors.error, fontSize: 13);
}

class AppDimens {
  AppDimens._();

  static const double fieldRadius = 28;
  static const double buttonRadius = 28;
  static const double buttonHeight = 54;
  static const double headerHeight = 220;
  static const double screenPadding = 24;
}

class IslamicColors {
  IslamicColors._();

  static const pageBg = AppColors.cream;
  static const deepGreen = AppColors.darkGreen;
  static const darkestGreen = Color(0xFF0D3D24);
  static const midGreen = Color(0xFF2E6A48);
  static const gold = AppColors.gold;
  static const cardBg = AppColors.fieldFill;
  static const cardBorder = AppColors.fieldBorder;
  static const mutedText = AppColors.hintGrey;
  static const inkDark = AppColors.textDark;
  static const inkBrown = Color(0xFF5B4636);
  static const flame = Color(0xFFFFB74D);
  static const flameLight = Color(0xFFFFE0B2);
}

/// Full ThemeData — plug into MaterialApp(theme: AppTheme.light).
class AppTheme {
  AppTheme._();

  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.cream,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.darkGreen,
        primary: AppColors.darkGreen,
        secondary: AppColors.gold,
        surface: AppColors.cream,
        error: AppColors.error,
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? AppColors.darkGreen
              : Colors.transparent,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.darkGreen,
          foregroundColor: Colors.white,
          disabledBackgroundColor: AppColors.darkGreen.withValues(alpha: 0.5),
          elevation: 0,
          minimumSize: const Size.fromHeight(AppDimens.buttonHeight),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimens.buttonRadius),
          ),
          textStyle: AppTextStyles.buttonLabel,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: AppColors.textDark,
          side: const BorderSide(color: AppColors.fieldBorder),
          minimumSize: const Size.fromHeight(50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.fieldFill,
        hintStyle: AppTextStyles.hint,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimens.fieldRadius),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimens.fieldRadius),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimens.fieldRadius),
          borderSide: const BorderSide(color: AppColors.darkGreen, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimens.fieldRadius),
          borderSide: const BorderSide(color: AppColors.error, width: 1.2),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimens.fieldRadius),
          borderSide: const BorderSide(color: AppColors.error, width: 1.5),
        ),
      ),
    );
  }
}
