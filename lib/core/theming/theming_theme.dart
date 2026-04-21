import 'package:flutter/material.dart';
import 'package:mourad_ashraf_dayef/core/theming/theming_colors.dart';
import 'package:mourad_ashraf_dayef/core/utils/constants/constant_fonts.dart';

class ThemingTheme {
  ThemingTheme._();

  static ThemeData theme = ThemeData(
    fontFamily: ConstantFonts.philosopher,
    hoverColor: ThemingColors.transparentColor,
    focusColor: ThemingColors.transparentColor,
    splashColor: ThemingColors.transparentColor,
    highlightColor: ThemingColors.transparentColor,
    scaffoldBackgroundColor: ThemingColors.greyColor,
  );
}
