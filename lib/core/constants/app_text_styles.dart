import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract class AppTextStyles {
  static const display = TextStyle(
    fontSize: 44,
    fontWeight: FontWeight.w700,
    color: AppColors.ink,
    letterSpacing: -1,
    fontFeatures: [FontFeature.tabularFigures()],
  );
  static const headline = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.w700,
    color: AppColors.ink,
    letterSpacing: -0.4,
  );
  static const title = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.ink,
  );
  static const body = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    color: AppColors.ink,
  );
  static const bodySecondary = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.inkSecondary,
  );
  static const label = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: AppColors.ink,
  );
  static const labelSm = TextStyle(
    fontSize: 11.5,
    fontWeight: FontWeight.w500,
    color: AppColors.inkSecondary,
  );
}
