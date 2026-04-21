import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:mourad_ashraf_dayef/core/theming/theming_colors.dart';
import 'package:mourad_ashraf_dayef/core/utils/extensions/context_extensions.dart';

class HomeButtonWidget extends StatelessWidget {
  final String title;
  final Border? border;
  final VoidCallback? onTap;
  final Color? color, titleColor;

  const HomeButtonWidget.fill({required this.title, required this.onTap, required this.color, this.titleColor, super.key}) : border = null;

  const HomeButtonWidget.outlined({required this.title, required this.onTap, required this.border, this.titleColor, super.key}) : color = null;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          alignment: .center,
          padding: (context.isMobile ? 4 : 0.8).percentOf(context.screenWidth).allEdgeInsets,
          decoration: BoxDecoration(color: color, border: border, borderRadius: (context.isMobile ? 4 : 1).percentOf(context.screenWidth).allBorderRadius),
          child: Text(
            title,
            style: TextStyle(color: titleColor ?? ThemingColors.whiteColor, fontSize: context.fontSize(context.isMobile ? 3 : 2)),
          ),
        ),
      ),
    );
  }
}
