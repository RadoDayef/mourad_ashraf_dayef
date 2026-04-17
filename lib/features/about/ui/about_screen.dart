import 'package:flutter/material.dart';
import 'package:mourad_ashraf_dayef/core/utils/extensions/context_extensions.dart';
import 'package:mourad_ashraf_dayef/features/about/ui/about_desktop.dart';
import 'package:mourad_ashraf_dayef/features/about/ui/about_mobile.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    if (context.isMobile) {
      return AboutMobile();
    } else {
      return AboutDesktop();
    }
  }
}
