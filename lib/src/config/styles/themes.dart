import 'package:flutter/material.dart';
import 'package:kpidrive_test/src/config/styles/colors.dart';
import 'package:kpidrive_test/src/config/styles/extensions/theme_colors.dart';
import 'package:kpidrive_test/src/config/styles/extensions/theme_typography.dart';

abstract class AppThemes {
  const AppThemes._();

  static final light = ThemeData(
    extensions: [
      ThemeColors.dark(),
      ThemeTypography.dark(),
    ],
    scaffoldBackgroundColor: AppColors.sensationalBlack,
  );
}