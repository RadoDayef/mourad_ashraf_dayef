import 'package:flutter/material.dart';
import 'package:mourad_ashraf_dayef/core/utils/extensions/context_extensions.dart';
import 'package:mourad_ashraf_dayef/features/failure/ui/failure_desktop.dart';
import 'package:mourad_ashraf_dayef/features/failure/ui/failure_mobile.dart';

class FailureScreen extends StatelessWidget {
  const FailureScreen({super.key});

  @override
  Widget build(BuildContext context) {
    if (context.isMobile) {
      return FailureMobile();
    } else {
      return FailureDesktop();
    }
  }
}
