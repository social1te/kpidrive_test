// theme_typography.dart
import 'package:flutter/material.dart';

@immutable
class ThemeTypography extends ThemeExtension<ThemeTypography> {
  const ThemeTypography._({
    required this.interRegular13,
    required this.interRegular15,
    required this.interRegular20,
    required this.interMedium17,
    required this.interSemibold15,
    required this.interSemibold17,
    required this.interSemibold20,
    required this.interSemibold23,
    required this.interBold28,
    required this.interHeavy14,
    required this.interHeavy17,
    required this.interHeavy28,
  });

  ThemeTypography.dark([Color color = const Color(0xFFE6E6E6)])
      : interRegular13 = const TextStyle(fontFamily: 'inter', fontWeight: FontWeight.w400, fontSize: 13).copyWith(color: color),
        interRegular15 = const TextStyle(fontFamily: 'inter', fontWeight: FontWeight.w400, fontSize: 15).copyWith(color: color),
        interRegular20 = const TextStyle(fontFamily: 'inter', fontWeight: FontWeight.w400, fontSize: 20).copyWith(color: color),
        interMedium17 = const TextStyle(fontFamily: 'inter', fontWeight: FontWeight.w500, fontSize: 17).copyWith(color: color),
        interSemibold15 = const TextStyle(fontFamily: 'inter', fontWeight: FontWeight.w600, fontSize: 15).copyWith(color: color),
        interSemibold17 = const TextStyle(fontFamily: 'inter', fontWeight: FontWeight.w600, fontSize: 17).copyWith(color: color),
        interSemibold20 = const TextStyle(fontFamily: 'inter', fontWeight: FontWeight.w600, fontSize: 20).copyWith(color: color),
        interSemibold23 = const TextStyle(fontFamily: 'inter', fontWeight: FontWeight.w600, fontSize: 23).copyWith(color: color),
        interBold28 = const TextStyle(fontFamily: 'inter', fontWeight: FontWeight.w700, fontSize: 28).copyWith(color: color),
        interHeavy14 = const TextStyle(fontFamily: 'inter', fontWeight: FontWeight.w800, fontSize: 14).copyWith(color: color),
        interHeavy17 = const TextStyle(fontFamily: 'inter', fontWeight: FontWeight.w800, fontSize: 17).copyWith(color: color), // ✅ Исправлен баг
        interHeavy28 = const TextStyle(fontFamily: 'inter', fontWeight: FontWeight.w800, fontSize: 28).copyWith(color: color);

  final TextStyle interRegular13;
  final TextStyle interRegular15;
  final TextStyle interRegular20;
  final TextStyle interMedium17;
  final TextStyle interSemibold15;
  final TextStyle interSemibold17;
  final TextStyle interSemibold20;
  final TextStyle interSemibold23;
  final TextStyle interBold28;
  final TextStyle interHeavy14;
  final TextStyle interHeavy17;
  final TextStyle interHeavy28;

  @override
  ThemeExtension<ThemeTypography> copyWith({
    TextStyle? interRegular13,
    TextStyle? interRegular15,
    TextStyle? interRegular20,
    TextStyle? interMedium17,
    TextStyle? interSemibold15,
    TextStyle? interSemibold17,
    TextStyle? interSemibold20,
    TextStyle? interSemibold23,
    TextStyle? interBold28,
    TextStyle? interHeavy14,
    TextStyle? interHeavy17,
    TextStyle? interHeavy28,
  }) {
    return ThemeTypography._(
      interRegular13: interRegular13 ?? this.interRegular13,
      interRegular15: interRegular15 ?? this.interRegular15,
      interRegular20: interRegular20 ?? this.interRegular20,
      interMedium17: interMedium17 ?? this.interMedium17,
      interSemibold15: interSemibold15 ?? this.interSemibold15,
      interSemibold17: interSemibold17 ?? this.interSemibold17,
      interSemibold20: interSemibold20 ?? this.interSemibold20,
      interSemibold23: interSemibold23 ?? this.interSemibold23,
      interBold28: interBold28 ?? this.interBold28,
      interHeavy14: interHeavy14 ?? this.interHeavy14,
      interHeavy17: interHeavy17 ?? this.interHeavy17,
      interHeavy28: interHeavy28 ?? this.interHeavy28,
    );
  }

  @override
  ThemeExtension<ThemeTypography> lerp(
      ThemeExtension<ThemeTypography>? other,
      double t,
      ) {
    if (other is! ThemeTypography) return this;
    return ThemeTypography._(
      interRegular13: TextStyle.lerp(interRegular13, other.interRegular13, t)!,
      interRegular15: TextStyle.lerp(interRegular15, other.interRegular15, t)!,
      interRegular20: TextStyle.lerp(interRegular20, other.interRegular20, t)!,
      interMedium17: TextStyle.lerp(interMedium17, other.interMedium17, t)!,
      interSemibold15: TextStyle.lerp(interSemibold15, other.interSemibold15, t)!,
      interSemibold17: TextStyle.lerp(interSemibold17, other.interSemibold17, t)!,
      interSemibold20: TextStyle.lerp(interSemibold20, other.interSemibold20, t)!,
      interSemibold23: TextStyle.lerp(interSemibold23, other.interSemibold23, t)!,
      interBold28: TextStyle.lerp(interBold28, other.interBold28, t)!,
      interHeavy14: TextStyle.lerp(interHeavy14, other.interHeavy14, t)!,
      interHeavy17: TextStyle.lerp(interHeavy17, other.interHeavy17, t)!,
      interHeavy28: TextStyle.lerp(interHeavy28, other.interHeavy28, t)!,
    );
  }

  static ThemeTypography of(BuildContext context) => Theme.of(context).extension<ThemeTypography>()!;
}