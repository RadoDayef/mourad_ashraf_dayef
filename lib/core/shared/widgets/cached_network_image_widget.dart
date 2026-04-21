import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:mourad_ashraf_dayef/core/theming/theming_colors.dart';
import 'package:mourad_ashraf_dayef/core/utils/extensions/num_extensions.dart';

class CachedNetworkImageWidget extends StatelessWidget {
  final BoxFit fit;
  final String imageUrl;
  final double? height, width;
  final Color? color, errorLoadingColor;
  final double size, errorLoadingSize;

  const CachedNetworkImageWidget(this.imageUrl, {this.height, this.width, this.color, this.errorLoadingColor, this.fit = BoxFit.cover, this.size = 24, this.errorLoadingSize = 18, super.key});

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      fit: fit,
      color: color,
      imageUrl: imageUrl,
      width: width ?? size,
      height: height ?? size,
      placeholder: (context, url) {
        return errorLoadingSize.loading(errorLoadingColor ?? ThemingColors.whiteColor);
      },
      errorWidget: (_, _, _) {
        return Icon(Icons.error_outline_rounded, color: errorLoadingColor ?? ThemingColors.whiteColor, size: errorLoadingSize);
      },
    );
  }
}
