import 'package:flutter/material.dart';

abstract class AppTypography {
  const AppTypography._();

  static const inter = 'inter';

  static const interRegular13 = TextStyle(
    fontFamily: inter,
    fontWeight: FontWeight.w400,
    fontSize: 13,
  );

  static const interRegular15 = TextStyle(
    fontFamily: inter,
    fontWeight: FontWeight.w400,
    fontSize: 15,
  );

  static const interRegular20 = TextStyle(
    fontFamily: inter,
    fontWeight: FontWeight.w400,
    fontSize: 20,
  );

  static const interMedium17 = TextStyle(
    fontFamily: inter,
    fontWeight: FontWeight.w500,
    fontSize: 17,
  );

  static const interSemibold15 = TextStyle(
    fontFamily: inter,
    fontWeight: FontWeight.w600,
    fontSize: 15,
  );

  static const interSemibold17 = TextStyle(
    fontFamily: inter,
    fontWeight: FontWeight.w600,
    fontSize: 17,
  );

  static const interSemibold20 = TextStyle(
    fontFamily: inter,
    fontWeight: FontWeight.w600,
    fontSize: 20,
  );

  static const interSemibold23 = TextStyle(
    fontFamily: inter,
    fontWeight: FontWeight.w600,
    fontSize: 23,
  );

  static const interBold28 = TextStyle(
    fontFamily: inter,
    fontWeight: FontWeight.w700,
    fontSize: 28,
  );

  static const interHeavy14 = TextStyle(
    fontFamily: inter,
    fontWeight: FontWeight.w800,
    fontSize: 14,
  );

  static const interHeavy17 = TextStyle(
    fontFamily: inter,
    fontWeight: FontWeight.w800,
    fontSize: 17,
  );

  static const interHeavy28 = TextStyle(
    fontFamily: inter,
    fontWeight: FontWeight.w800,
    fontSize: 28,
  );
}