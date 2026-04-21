import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:mourad_ashraf_dayef/core/theming/theming_colors.dart';

extension NumExtensions on num {
  int get toAlpha => ((toDouble() / 100) * 255).toInt();

  Widget loading(Color color) => LoadingAnimationWidget.fourRotatingDots(color: color, size: toDouble());

  Widget get whiteLoading => LoadingAnimationWidget.fourRotatingDots(color: ThemingColors.whiteColor, size: toDouble());
}
