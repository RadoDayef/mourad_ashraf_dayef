import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:mourad_ashraf_dayef/core/theming/theming_colors.dart';
import 'package:mourad_ashraf_dayef/core/utils/extensions/context_extensions.dart';
import 'package:mourad_ashraf_dayef/core/utils/extensions/num_extensions.dart';
import 'package:mourad_ashraf_dayef/core/utils/extensions/widget_extensions.dart';
import 'package:mourad_ashraf_dayef/features/home/logic/home_cubit/home_cubit.dart';
import 'package:mourad_ashraf_dayef/features/home/ui/home_desktop.dart';
import 'package:mourad_ashraf_dayef/features/home/ui/home_mobile.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        alignment: .center,
        children: [
          Positioned(
            top: -0,
            right: -0,
            child: Container(
              width: 0,
              height: 0,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: ThemingColors.cyanColor.withAlpha(25.toAlpha),
                boxShadow: [BoxShadow(color: ThemingColors.cyanColor.withAlpha(25.toAlpha), blurRadius: context.screenWidth / 3, spreadRadius: context.screenWidth / 6)],
              ),
            ),
          ),

          SafeArea(
            child: BlocBuilder<HomeCubit, HomeState>(
              builder: (_, state) {
                return state.when(
                  loading: () => (context.isMobile ? 6 : 3).percentOf(context.screenWidth).loading(ThemingColors.cyanColor).center,
                  success: (profile) => context.isMobile ? HomeMobile(profile) : HomeDesktop(profile),
                  failure: (exception) => Text(
                    exception,
                    style: TextStyle(color: ThemingColors.whiteColor, fontSize: context.fontSize(3.5)),
                  ).center,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
