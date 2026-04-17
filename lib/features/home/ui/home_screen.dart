import 'package:flutter/material.dart';
import 'package:mourad_ashraf_dayef/core/utils/extensions/context_extensions.dart';
import 'package:mourad_ashraf_dayef/features/home/ui/home_desktop.dart';
import 'package:mourad_ashraf_dayef/features/home/ui/home_mobile.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    if (context.isMobile) {
      return HomeMobile();
    } else {
      return HomeDesktop();
    }
  }
}
