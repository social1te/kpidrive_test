import 'package:flutter/material.dart';
import 'package:kpidrive_test/src/config/styles/colors.dart';

@immutable
class ThemeColors extends ThemeExtension<ThemeColors> {
  const ThemeColors._({
    required this.primaryBackgroundColor,
    required this.secondaryBackgroundColor,
    required this.mainGradient,
    required this.secondaryGradient,
  });

  const ThemeColors.light()
    : primaryBackgroundColor = AppColors.seashellWhite,
      secondaryBackgroundColor = AppColors.charcoalBlack,
      mainGradient = AppColors.mainGradient,
      secondaryGradient = AppColors.secondaryGradient;

  final Color primaryBackgroundColor;
  final Color secondaryBackgroundColor;
  final Gradient mainGradient;
  final Gradient secondaryGradient;

  @override
  ThemeExtension<ThemeColors> copyWith({
    Color? primaryBackgroundColor,
    Color? secondaryBackgroundColor,
    Gradient? mainGradient,
    Gradient? secondaryGradient,
  }) {
    return ThemeColors._(
      primaryBackgroundColor:
          primaryBackgroundColor ?? this.primaryBackgroundColor,
      secondaryBackgroundColor:
          secondaryBackgroundColor ?? this.secondaryBackgroundColor,
      mainGradient: mainGradient ?? this.mainGradient,
      secondaryGradient: secondaryGradient ?? this.secondaryGradient,
    );
  }

  @override
  ThemeExtension<ThemeColors> lerp(
    ThemeExtension<ThemeColors>? other,
    double t,
  ) {
    if (other is! ThemeColors) {
      return this;
    }
    return ThemeColors._(
      primaryBackgroundColor: Color.lerp(
        primaryBackgroundColor,
        other.primaryBackgroundColor,
        t,
      )!,
      secondaryBackgroundColor: Color.lerp(
        secondaryBackgroundColor,
        other.secondaryBackgroundColor,
        t,
      )!,
      mainGradient: Gradient.lerp(mainGradient, other.mainGradient, t)!,
      secondaryGradient: Gradient.lerp(
        secondaryGradient,
        other.secondaryGradient,
        t,
      )!,
    );
  }

  static ThemeColors of(BuildContext context) =>
      Theme.of(context).extension<ThemeColors>()!;
}
