import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_navkit/flutter_navkit.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:mourad_ashraf_dayef/core/routing/routing_names.dart';
import 'package:mourad_ashraf_dayef/core/shared/widgets/cached_network_image_widget.dart';
import 'package:mourad_ashraf_dayef/core/shared/widgets/enter_animation_widget.dart';
import 'package:mourad_ashraf_dayef/core/theming/theming_colors.dart';
import 'package:mourad_ashraf_dayef/core/utils/constants/constant_strings.dart';
import 'package:mourad_ashraf_dayef/core/utils/extensions/context_extensions.dart';
import 'package:mourad_ashraf_dayef/core/utils/extensions/num_extensions.dart';
import 'package:mourad_ashraf_dayef/core/utils/extensions/string_extensions.dart';
import 'package:mourad_ashraf_dayef/core/utils/extensions/widget_extensions.dart';
import 'package:mourad_ashraf_dayef/features/home/data/models/profile_model.dart';
import 'package:mourad_ashraf_dayef/features/home/logic/home_animation_cubit/home_animation_cubit.dart';
import 'package:mourad_ashraf_dayef/features/home/ui/widgets/home_button_widget.dart';
import 'package:mourad_ashraf_dayef/features/home/ui/widgets/home_experience_info_widget.dart';
import 'package:mourad_ashraf_dayef/features/home/ui/widgets/home_social_widget.dart';

class HomeDesktop extends StatelessWidget {
  final ProfileModel profile;

  const HomeDesktop(this.profile, {super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: 4.percentOf(context.screenWidth).allEdgeInsets,
      child: BlocBuilder<HomeAnimationCubit, List<bool>>(
        builder: (context, animation) {
          return Column(
            children: [
              Row(
                crossAxisAlignment: .center,
                children: [
                  Expanded(
                    child: Center(
                      child: EnterAnimationWidget(
                        direction: .left,
                        startAnimation: animation[0],
                        reverseAnimation: animation[1],
                        child: Column(
                          mainAxisAlignment: .center,
                          children: [
                            Column(
                              children: [
                                Text(
                                  profile.intro,
                                  style: TextStyle(color: ThemingColors.whiteColor.withAlpha(66.toAlpha), fontSize: context.fontSize(2.5), fontWeight: FontWeight.bold),
                                ).align(alignment: Alignment.centerLeft),
                                Text(
                                  profile.name,
                                  style: TextStyle(color: ThemingColors.whiteColor, fontSize: context.fontSize(3.5), fontWeight: FontWeight.bold),
                                ).align(alignment: Alignment.centerLeft),
                              ],
                            ),
                            Text(
                              profile.about,
                              textAlign: .justify,
                              style: TextStyle(color: ThemingColors.cyanColor, fontSize: context.fontSize(6)),
                            ).align(alignment: .centerLeft),
                            1.6.percentOf(context.screenWidth).verticalGap,
                            Row(children: profile.socials.map((social) => HomeSocialWidget(social, isLast: profile.socials.last == social)).toList()),
                            1.6.percentOf(context.screenWidth).verticalGap,
                            Container(
                              padding: 1.percentOf(context.screenWidth).allEdgeInsets,
                              decoration: BoxDecoration(color: ThemingColors.transparentColor.withAlpha(33.toAlpha), borderRadius: 1.percentOf(context.screenWidth).allBorderRadius),
                              child: Row(children: profile.experienceInfo.map((info) => HomeExperienceInfoWidget(info, isLast: profile.experienceInfo.last == info)).toList()),
                            ),
                            2.percentOf(context.screenWidth).verticalGap,
                            Row(
                              children: [
                                HomeButtonWidget.fill(
                                  onTap: animation[1]
                                      ? null
                                      : () async {
                                          void startAnimation() => context.read<HomeAnimationCubit>().startAnimation();
                                          Future<dynamic> navigate() => context.toNamed(RoutingNames.about.route);
                                          context.read<HomeAnimationCubit>().reverseAnimation();
                                          await Future.delayed(2.sec);
                                          if (await navigate() ?? true) {
                                            startAnimation();
                                          }
                                        },
                                  title: ConstantStrings.viewMore,
                                  color: ThemingColors.cyanColor.withAlpha(33.toAlpha),
                                ),
                                1.5.percentOf(context.screenWidth).horizontalGap,
                                HomeButtonWidget.outlined(
                                  onTap: () => profile.cv.launch,
                                  title: ConstantStrings.downloadCV,
                                  border: .all(color: ThemingColors.whiteColor),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Center(
                      child: EnterAnimationWidget(
                        direction: .right,
                        startAnimation: animation[0],
                        reverseAnimation: animation[1],
                        child: Container(
                          decoration: BoxDecoration(color: ThemingColors.cyanColor.withAlpha(33.toAlpha), borderRadius: 2.percentOf(context.screenWidth).allBorderRadius),
                          child: Transform.rotate(
                            angle: math.pi / 4,
                            child: ClipRRect(
                              borderRadius: 2.percentOf(context.screenWidth).allBorderRadius,
                              child: Container(
                                width: 24.percentOf(context.screenWidth),
                                height: 24.percentOf(context.screenWidth),
                                color: ThemingColors.cyanColor,
                                child: Transform.scale(
                                  scale: 1.4,
                                  child: Transform.rotate(
                                    angle: -math.pi / 4,
                                    child: CachedNetworkImageWidget(profile.img.desktop, fit: BoxFit.cover, width: 24.percentOf(context.screenWidth), height: 24.percentOf(context.screenWidth)),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    ).center;
  }
}
