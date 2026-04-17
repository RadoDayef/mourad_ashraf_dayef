import 'package:flutter/material.dart';
import 'package:mourad_ashraf_dayef/core/theming/theming_colors.dart';

class ThemingTheme {
  ThemingTheme._();

  static ThemeData theme = ThemeData(
    hoverColor: ThemingColors.transparentColor,
    focusColor: ThemingColors.transparentColor,
    highlightColor: ThemingColors.transparentColor,
    scaffoldBackgroundColor: ThemingColors.greyColor,
  );
}
