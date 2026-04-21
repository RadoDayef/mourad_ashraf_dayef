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
import 'package:mourad_ashraf_dayef/core/utils/extensions/widget_extensions.dart';
import 'package:mourad_ashraf_dayef/features/home/data/models/profile_model.dart';
import 'package:mourad_ashraf_dayef/features/home/logic/home_animation_cubit/home_animation_cubit.dart';
import 'package:mourad_ashraf_dayef/features/home/ui/widgets/home_button_widget.dart';
import 'package:mourad_ashraf_dayef/features/home/ui/widgets/home_experience_info_widget.dart';
import 'package:mourad_ashraf_dayef/features/home/ui/widgets/home_social_widget.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeMobile extends StatelessWidget {
  final ProfileModel profile;

  const HomeMobile(this.profile, {super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: 2.5.percentOf(context.screenWidth).allEdgeInsets,
      child: BlocBuilder<HomeAnimationCubit, List<bool>>(
        builder: (context, animation) {
          return Column(
            children: [
              EnterAnimationWidget(
                direction: .right,
                startAnimation: animation[0],
                reverseAnimation: animation[1],
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: 0.horizontalBorderRadius(left: 999),
                    border: Border(
                      top: BorderSide(color: ThemingColors.cyanColor.withAlpha(33.toAlpha), width: 0.5.percentOf(context.screenWidth)),
                      left: BorderSide(color: ThemingColors.cyanColor.withAlpha(33.toAlpha), width: 0.5.percentOf(context.screenWidth)),
                      bottom: BorderSide(color: ThemingColors.cyanColor.withAlpha(33.toAlpha), width: 0.5.percentOf(context.screenWidth)),
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: 0.horizontalBorderRadius(left: 999),
                    child: CachedNetworkImageWidget(profile.img.mobile, width: 65.percentOf(context.screenWidth), height: 50.percentOf(context.screenWidth)),
                  ),
                ).align(alignment: .centerRight),
              ),
              18.verticalGap,
              Column(
                children: [
                  EnterAnimationWidget(
                    direction: .left,
                    startAnimation: animation[0],
                    reverseAnimation: animation[1],
                    child: Column(
                      children: [
                        Text(
                          profile.intro,
                          style: TextStyle(color: ThemingColors.whiteColor.withAlpha(66.toAlpha), fontSize: context.fontSize(5), fontWeight: FontWeight.bold),
                        ).align(alignment: Alignment.centerLeft),
                        Text(
                          profile.name,
                          style: TextStyle(color: ThemingColors.whiteColor, fontSize: context.fontSize(6), fontWeight: FontWeight.bold),
                        ).align(alignment: Alignment.centerLeft),
                        Text(
                          profile.about,
                          textAlign: .justify,
                          style: TextStyle(color: ThemingColors.cyanColor, fontSize: context.fontSize(8)),
                        ).align(alignment: .centerLeft),
                        4.percentOf(context.screenWidth).verticalGap,
                        Row(children: profile.socials.map((social) => HomeSocialWidget(social, isLast: profile.socials.last == social)).toList()),
                        4.percentOf(context.screenWidth).verticalGap,
                      ],
                    ),
                  ),
                  EnterAnimationWidget(
                    direction: .bottom,
                    startAnimation: animation[0],
                    reverseAnimation: animation[1],
                    child: Column(
                      children: [
                        Container(
                          padding: 4.percentOf(context.screenWidth).allEdgeInsets,
                          decoration: BoxDecoration(color: ThemingColors.transparentColor.withAlpha(33.toAlpha), borderRadius: 4.percentOf(context.screenWidth).allBorderRadius),
                          child: Row(children: profile.experienceInfo.map((info) => HomeExperienceInfoWidget(info, isLast: profile.experienceInfo.last == info)).toList()),
                        ),
                        6.percentOf(context.screenWidth).verticalGap,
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
                            3.percentOf(context.screenWidth).horizontalGap,
                            HomeButtonWidget.outlined(
                              title: ConstantStrings.downloadCV,
                              onTap: () => launchUrl(Uri.parse(profile.cv)),
                              border: .all(color: ThemingColors.whiteColor),
                            ),
                          ],
                        ),
                      ],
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
