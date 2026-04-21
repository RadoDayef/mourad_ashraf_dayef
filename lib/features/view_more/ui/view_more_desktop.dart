import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';

class ViewMoreDesktop extends StatelessWidget {
  const ViewMoreDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: 4.percentOf(context.screenWidth).allEdgeInsets,
      child: Column(children: [context.screenWidth.horizontalGap]),
    );
  }
}
