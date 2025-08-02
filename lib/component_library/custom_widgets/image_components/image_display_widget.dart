import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'network_image_component.dart';

/// Widget to display Image
///
/// This widget will be used in the app wherever we need to show an image.

class ImageDisplayWidget extends StatelessWidget {
  final String imagePath;
  final String? type;
  final double? height;
  final double? width;
  final BoxFit? fitType;
  final Color? color;
  final bool? matchTextDirection;

  const ImageDisplayWidget(
      {Key? key,
        required this.imagePath,
        this.type = "Asset",
        this.height,
        this.width,
        this.fitType,
        this.matchTextDirection,
        this.color})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return type?.toLowerCase() == "Network".toLowerCase()
        ? NetworkImageComponent(
      imageUrl: imagePath,
      height: height??40.sp,
      width: width??22.sp,
    )
        : type?.toLowerCase() == "SVG".toLowerCase()
        ?

    SvgPicture.asset(
      imagePath,
      height: height,
      width: width,
      fit: fitType ?? BoxFit.contain,
      matchTextDirection: matchTextDirection ?? false,
      color: color,
    )

        : type?.toLowerCase() == "SVG_N".toLowerCase()
        ? SvgPicture.network(
      imagePath,
      height: height,
      width: width,
      fit: fitType ?? BoxFit.contain,
      color: color,
    )
        : type?.toLowerCase() == "File".toLowerCase()
        ? Image.file(File(imagePath),
        height: height, width: width, fit: fitType)
        : Image.asset(
      imagePath,
      height: height,
      width: width,
      fit: fitType,
      color: color,
    );
  }
}
