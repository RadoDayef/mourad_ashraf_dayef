import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';

class ViewMoreMobile extends StatelessWidget {
  const ViewMoreMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: 2.5.percentOf(context.screenWidth).allEdgeInsets,
      child: Column(children: [context.screenWidth.horizontalGap]),
    );
  }
}
