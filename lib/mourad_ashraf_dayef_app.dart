import 'package:flutter/material.dart';
import 'package:flutter_navkit/flutter_navkit.dart';
import 'package:mourad_ashraf_dayef/core/routing/routing_router.dart';
import 'package:mourad_ashraf_dayef/core/theming/theming_theme.dart';
import 'package:mourad_ashraf_dayef/core/utils/constants/constant_strings.dart';

class MouradAshrafDayefApp extends StatelessWidget {
  const MouradAshrafDayefApp({super.key});

  @override
  Widget build(BuildContext context) {
    return NavkitMaterialApp.onGenerateRoute(
      observeWithStack: true,
      theme: ThemingTheme.theme,
      title: ConstantStrings.app,
      debugShowCheckedModeBanner: false,
      generatedRoutes: RoutingRouter.generatedRoutes,
      generatedFailureRoute: RoutingRouter.generatedFailureRoute,
    );
  }
}
