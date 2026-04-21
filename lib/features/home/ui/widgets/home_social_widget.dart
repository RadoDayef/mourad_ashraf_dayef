import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:mourad_ashraf_dayef/core/shared/widgets/cached_network_image_widget.dart';
import 'package:mourad_ashraf_dayef/core/theming/theming_colors.dart';
import 'package:mourad_ashraf_dayef/core/utils/extensions/context_extensions.dart';
import 'package:mourad_ashraf_dayef/core/utils/extensions/string_extensions.dart';
import 'package:mourad_ashraf_dayef/features/home/data/models/social_model.dart';

class HomeSocialWidget extends StatelessWidget {
  final bool isLast;
  final SocialModel social;

  const HomeSocialWidget(this.social, {required this.isLast, super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: () => social.url.launch,
          child: Container(
            padding: (context.isMobile ? 2.6 : 0.6).percentOf(context.screenWidth).allEdgeInsets,
            decoration: BoxDecoration(
              border: .all(color: ThemingColors.whiteColor),
              shape: .circle,
            ),
            child: CachedNetworkImageWidget(social.icon, size: (context.isMobile ? 5 : 1.5).percentOf(context.screenWidth), color: ThemingColors.whiteColor),
          ),
        ),
        isLast ? 0.squareGap : (context.isMobile ? 3 : 0.6).percentOf(context.screenWidth).horizontalGap,
      ],
    );
  }
}
