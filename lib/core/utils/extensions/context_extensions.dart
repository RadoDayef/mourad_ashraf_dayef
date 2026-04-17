import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';

extension ContextExtensions on BuildContext {
  bool get isMobile => screenWidth < 600;
}
