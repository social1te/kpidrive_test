import 'dart:ui';

import 'package:flutter/cupertino.dart';

abstract class AppColors {
  const AppColors._();

  static const chineseBlack = Color(0xFF121212);
  static const charcoalBlack = Color(0xFF333333);
  static const seashellWhite = Color(0xFFFAF9F5);

  static const illusionBlue = Color(0xFF4D22B3);
  static const darkFuchsia = Color(0xFF993399);

  static const ateneoBlue = Color(0xFF003366);
  static const darkCobalt = Color(0xFF002E7A);

  static const mainGradient = LinearGradient(
    colors: [illusionBlue, darkFuchsia],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const secondaryGradient = LinearGradient(
    colors: [ateneoBlue, darkCobalt],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
