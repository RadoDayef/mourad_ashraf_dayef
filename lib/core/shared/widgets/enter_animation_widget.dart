import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:mourad_ashraf_dayef/core/shared/logic/animation_direction.dart';
import 'package:mourad_ashraf_dayef/core/utils/extensions/context_extensions.dart';

class EnterAnimationWidget extends StatelessWidget {
  final Widget child;
  final bool startAnimation, reverseAnimation;
  final AnimationDirection direction;

  const EnterAnimationWidget({required this.child, required this.direction, required this.startAnimation, required this.reverseAnimation, super.key});

  @override
  Widget build(BuildContext context) {
    double position = direction == AnimationDirection.top
        ? -context.screenHeight
        : direction == AnimationDirection.right
        ? context.screenWidth
        : direction == AnimationDirection.bottom
        ? context.screenHeight
        : -context.screenWidth;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: reverseAnimation ? 0 : position, end: reverseAnimation ? position : (startAnimation ? 0 : position)),
      duration: context.isMobile ? 2.sec : 2.sec,
      curve: Curves.easeInOut,
      builder: (_, value, child) {
        Offset offset;
        switch (direction) {
          case AnimationDirection.left:
          case AnimationDirection.right:
            offset = Offset(value, 0);
          case AnimationDirection.top:
          case AnimationDirection.bottom:
            offset = Offset(0, value);
        }
        double opacity = (1 - (value.abs() / position)).clamp(0.0, 1.0);
        return Opacity(
          opacity: opacity,
          child: Transform.translate(offset: offset, child: child),
        );
      },
      child: child,
    );
  }
}
