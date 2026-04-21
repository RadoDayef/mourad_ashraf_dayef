import 'package:flutter/material.dart';

extension WidgetExtensions on Widget {
  Center get center => Center(child: this);

  Align align({AlignmentGeometry alignment = .center}) => Align(alignment: alignment, child: this);

  Padding padding({required EdgeInsets padding}) => Padding(padding: padding, child: this);
}
