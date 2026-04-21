import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:mourad_ashraf_dayef/core/theming/theming_colors.dart';
import 'package:mourad_ashraf_dayef/core/utils/extensions/context_extensions.dart';
import 'package:mourad_ashraf_dayef/core/utils/extensions/num_extensions.dart';
import 'package:mourad_ashraf_dayef/features/view_more/logic/view_more_cubit/view_more_cubit.dart';
import 'package:mourad_ashraf_dayef/features/view_more/ui/view_more_desktop.dart';
import 'package:mourad_ashraf_dayef/features/view_more/ui/view_more_mobile.dart';

class ViewMoreScreen extends StatelessWidget {
  const ViewMoreScreen({super.key});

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
            child: BlocBuilder<ViewMoreCubit, ViewMoreState>(
              builder: (_, state) {
                return context.isMobile ? ViewMoreMobile() : ViewMoreDesktop();
              },
            ),
          ),
        ],
      ),
    );
  }
}
