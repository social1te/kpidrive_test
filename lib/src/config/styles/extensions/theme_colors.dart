import 'package:flutter/material.dart';
import 'package:kpidrive_test/src/config/styles/colors.dart';

@immutable
class ThemeColors extends ThemeExtension<ThemeColors> {
  const ThemeColors._({
    required this.primaryBackgroundColor,
    required this.secondaryBackgroundColor,
    required this.surfaceColor,
    required this.mainGradient,
    required this.accentColor,
  });

  const ThemeColors.dark()
      : primaryBackgroundColor = AppColors.sensationalBlack,
        secondaryBackgroundColor = AppColors.frostBlack,
        surfaceColor = AppColors.heatherBlack,
        mainGradient = const LinearGradient(
          colors: [AppColors.illusionBlue, AppColors.darkFuchsia],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        accentColor = AppColors.ladyBlue;

  final Color primaryBackgroundColor;
  final Color secondaryBackgroundColor;
  final Color surfaceColor;
  final Gradient mainGradient;
  final Color accentColor;

  @override
  ThemeExtension<ThemeColors> copyWith({
    Color? primaryBackgroundColor,
    Color? secondaryBackgroundColor,
    Color? surfaceColor,
    Gradient? mainGradient,
    Color? accentColor,
  }) {
    return ThemeColors._(
      primaryBackgroundColor: primaryBackgroundColor ?? this.primaryBackgroundColor,
      secondaryBackgroundColor: secondaryBackgroundColor ?? this.secondaryBackgroundColor,
      surfaceColor: surfaceColor ?? this.surfaceColor,
      mainGradient: mainGradient ?? this.mainGradient,
      accentColor: accentColor ?? this.accentColor,
    );
  }

  @override
  ThemeExtension<ThemeColors> lerp(
      ThemeExtension<ThemeColors>? other,
      double t,
      ) {
    if (other is! ThemeColors) return this;
    return ThemeColors._(
      primaryBackgroundColor: Color.lerp(primaryBackgroundColor, other.primaryBackgroundColor, t)!,
      secondaryBackgroundColor: Color.lerp(secondaryBackgroundColor, other.secondaryBackgroundColor, t)!,
      surfaceColor: Color.lerp(surfaceColor, other.surfaceColor, t)!,
      mainGradient: Gradient.lerp(mainGradient, other.mainGradient, t)!,
      accentColor: Color.lerp(accentColor, other.accentColor, t)!,
    );
  }

  static ThemeColors of(BuildContext context) => Theme.of(context).extension<ThemeColors>()!;
}