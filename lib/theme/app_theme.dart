import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_colors.dart';
import 'app_text_styles.dart';

class AppTheme {
  AppTheme._();

  static const double screenPadding = 24;
  static const double sectionSpacing = 16;
  static const double itemSpacing = 12;
  static const double cardRadius = 16;
  static const double inputRadius = 12;
  static const double buttonRadius = 100;

  static List<BoxShadow> get cardShadow => [
        BoxShadow(
          color: AppColors.kPrimary.withValues(alpha: 0.08),
          blurRadius: 20,
          offset: const Offset(0, 4),
        ),
      ];

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: AppColors.kBackground,
        colorScheme: ColorScheme.light(
          primary: AppColors.kPrimary,
          onPrimary: Colors.white,
          secondary: AppColors.kPrimaryDark,
          surface: AppColors.kSurface,
          error: AppColors.kError,
        ),
        appBarTheme: AppBarTheme(
          elevation: 0,
          scrolledUnderElevation: 0,
          backgroundColor: AppColors.kBackground,
          foregroundColor: AppColors.kTextPrimary,
          systemOverlayStyle: SystemUiOverlayStyle.dark,
          titleTextStyle: AppTextStyles.kHeading2,
          iconTheme: const IconThemeData(color: AppColors.kTextPrimary),
        ),
        dividerTheme: const DividerThemeData(
          color: AppColors.kDivider,
          thickness: 1,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: false,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(inputRadius),
            borderSide: const BorderSide(color: AppColors.kDivider),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(inputRadius),
            borderSide: const BorderSide(color: AppColors.kDivider),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(inputRadius),
            borderSide: const BorderSide(color: AppColors.kPrimary, width: 1.5),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(inputRadius),
            borderSide: const BorderSide(color: AppColors.kError),
          ),
          labelStyle: AppTextStyles.kBodyMedium,
          hintStyle: AppTextStyles.kBodyMedium.copyWith(
            color: AppColors.kTextHint,
          ),
        ),
        checkboxTheme: CheckboxThemeData(
          fillColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return AppColors.kPrimary;
            }
            return Colors.transparent;
          }),
          side: const BorderSide(color: AppColors.kPrimary),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        ),
      );
}
