import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static const TextStyle heading = TextStyle(
    fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textPrimary,
  );
  static const TextStyle subHeading = TextStyle(
    fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.textPrimary,
  );
  static const TextStyle sectionTitle = TextStyle(
    fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.textPrimary,
  );
  static const TextStyle bodyMedium = TextStyle(
    fontSize: 12, color: AppColors.textPrimary,
  );
  static const TextStyle bodySmall = TextStyle(
    fontSize: 11, color: AppColors.textSecondary,
  );
  static const TextStyle caption = TextStyle(
    fontSize: 9, color: AppColors.textSecondary,
  );
  static const TextStyle labelBlue = TextStyle(
    fontSize: 12, color: AppColors.primary,
  );
  static const TextStyle tabSelected = TextStyle(
    fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.white,
  );
  static const TextStyle tabUnselected = TextStyle(
    fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textPrimary,
  );
  static const TextStyle subtitle = TextStyle(
    fontSize: 12, color: AppColors.textSecondary,
  );
  static const TextStyle saveBtn = TextStyle(
    fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.white,
  );
}