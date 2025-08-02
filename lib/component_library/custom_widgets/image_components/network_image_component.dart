import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../assets_names/images_names.dart';
import '../../utils/constants/size_config.dart';

/// Network Image Component
///
/// This widget shows an image which opens up a url on clicking.

class NetworkImageComponent extends StatefulWidget {
  final String? imageUrl;
  final BoxFit? fittingP;
  final double? height;
  final double? width;
  final Color? color;

  const NetworkImageComponent({
    Key? key,
    this.imageUrl = "",
    this.fittingP,
    this.height,
    this.color,
    this.width,
  }) : super(key: key);

  @override
  State<NetworkImageComponent> createState() => _NetworkImageComponentState();
}

class _NetworkImageComponentState extends State<NetworkImageComponent> {
  String imageUrl = "";

  @override
  void initState() {
    super.initState();
    try {
      if (widget.imageUrl != null && widget.imageUrl!.isNotEmpty) {
        if (widget.imageUrl!.contains('http')) {
          imageUrl = widget.imageUrl!;
        } else {
          // Handle the case where the URL is not valid
          imageUrl = Images.appLogo; // Replace with a valid fallback URL
        }
      } else {
        // Provide a default image URL if widget.imageUrl is empty
        imageUrl = Images.appLogo; // Replace with a valid fallback URL
      }
    } catch (e) {
      print('Error in initState: $e');
      // Provide a fallback image in case of error
      imageUrl = "default_fallback_image_url"; // Replace with a valid fallback URL
    }
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);

    if (imageUrl.isNotEmpty && imageUrl.contains('http') == true) {
      if (imageUrl.contains(".svg")) {
        return kIsWeb
            ? Image.network(
          imageUrl,
          color: widget.color,
          fit: BoxFit.contain,
          frameBuilder: (_, image, loadingBuilder, __) {
            if (loadingBuilder == null) {
              return const SizedBox(
                child: Center(child: CircularProgressIndicator()),
              );
            }
            return image;
          },
          loadingBuilder: (BuildContext context, Widget image,
              ImageChunkEvent? loadingProgress) {
            if (loadingProgress == null) return image;
            return SizedBox(
              child: Center(
                child: CircularProgressIndicator(
                  value: loadingProgress.expectedTotalBytes != null
                      ? loadingProgress.cumulativeBytesLoaded /
                      loadingProgress.expectedTotalBytes!
                      : null,
                ),
              ),
            );
          },
          errorBuilder: (_, __, ___) => Image.asset(
            Images.appLogo,
            fit: BoxFit.fitHeight,
          ),
        )
            : SvgPicture.network(
          imageUrl,
          color: widget.color,
          height: widget.height,
          width: widget.width,
          fit: BoxFit.fitHeight,
        );
      } else {
        return CachedNetworkImage(
            fit: widget.fittingP,
            imageUrl: imageUrl,
            height: widget.height,
            width: widget.width,
            color: widget.color,
            progressIndicatorBuilder: (context, url, downloadProgress) =>
                Center(
                    child: CircularProgressIndicator(
                      value: downloadProgress.progress,
                      color: Theme.of(context).primaryColor,
                    )),
            errorWidget: (context, url, error) => Padding(
              padding: EdgeInsets.all(5.sp),
              child: Image.asset(
                Images.appLogo,
                height: widget.height,
                width: widget.width,
              ),
            ));
      }
    } else {
      return Image.asset(
        Images.appLogo,
        height: widget.height,
        width: widget.width,
      );
    }
  }
}
