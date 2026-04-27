import 'dart:ui';

import 'package:flutter/cupertino.dart';

abstract class AppColors {
  const AppColors._();

  static const sensationalBlack = Color(0xFF0F0F13);
  static const frostBlack = Color(0xFF1A1A20);
  static const heatherBlack = Color(0xFF24242B);

  static const ladyBlue = Color(0xFF6B5CE7);

  static const illusionBlue = Color(0xFF4D22B3);
  static const darkFuchsia = Color(0xFF993399);

  static const mainGradient = LinearGradient(
    colors: [illusionBlue, darkFuchsia],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
