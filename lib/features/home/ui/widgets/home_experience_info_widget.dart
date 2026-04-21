import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:mourad_ashraf_dayef/core/theming/theming_colors.dart';
import 'package:mourad_ashraf_dayef/core/utils/extensions/context_extensions.dart';
import 'package:mourad_ashraf_dayef/core/utils/extensions/num_extensions.dart';
import 'package:mourad_ashraf_dayef/features/home/data/models/experience_info_model.dart';

class HomeExperienceInfoWidget extends StatelessWidget {
  final bool isLast;
  final ExperienceInfoModel info;

  const HomeExperienceInfoWidget(this.info, {required this.isLast, super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Row(
        children: [
          Expanded(
            child: Center(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    "${info.value}+",
                    style: TextStyle(color: ThemingColors.cyanColor, fontSize: context.fontSize(context.isMobile ? 4 : 3.5)),
                  ),
                  Text(
                    info.title,
                    style: TextStyle(color: ThemingColors.whiteColor.withAlpha(66.toAlpha), fontSize: context.fontSize(context.isMobile ? 3 : 2.5)),
                  ),
                ],
              ),
            ),
          ),

          isLast
              ? 0.squareGap
              : SizedBox(
                  height: (context.isMobile ? 8 : 4).percentOf(context.screenWidth),
                  child: VerticalDivider(color: ThemingColors.whiteColor.withAlpha(66.toAlpha)),
                ),
        ],
      ),
    );
  }
}
