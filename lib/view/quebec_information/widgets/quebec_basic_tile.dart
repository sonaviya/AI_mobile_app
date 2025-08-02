import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:shimmer/shimmer.dart';

class QuebecBasicTile extends StatelessWidget {
  const QuebecBasicTile({
    required this.description,
    required this.image,
    required this.onTap,
    required this.title,
    this.hasDetailButton = true,
    this.imageSize,
    this.imageWidth,
    this.descriptionFontSize,
    this.isNetworkImage = false,
    super.key,
  });

  final String title;
  final String description;
  final String image;
  final VoidCallback onTap;
  final bool hasDetailButton;
  final double? imageSize;
  final double? imageWidth;
  final double? descriptionFontSize;
  final bool isNetworkImage;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: hasDetailButton ? onTap : null,
      child: Container(
        height: 110.h,
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          color: AppColors.white,
          boxShadow: const [
            BoxShadow(
              blurRadius: 6,
              color: Color(0xFFecebeb),
            ),
          ],
          border: Border.all(
            color: AppColors.black.withOpacity(0.1),
          ),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Row(
          crossAxisAlignment: description.isNotEmpty
              ? CrossAxisAlignment.start
              : CrossAxisAlignment.center,
          children: [
            if (isNetworkImage)
              ClipRRect(
                borderRadius: BorderRadius.circular(50.r),
                child: CachedNetworkImage(
                  imageUrl: image,
                  height: imageSize ?? 50.r,
                  width: imageWidth ?? imageSize ?? 50.r,
                  fit: BoxFit.cover,
                  progressIndicatorBuilder: (context, url, progress) {
                    return Shimmer.fromColors(
                      baseColor: Colors.grey.shade100,
                      highlightColor: Colors.grey.shade300,
                      child: Container(
                        height: 50.r,
                        width: 50.r,
                        color: AppColors.darkGrey,
                      ),
                    );
                  },
                ),
              )
            else
              ClipRRect(
                borderRadius: BorderRadius.circular(50.r),
                child: Image.asset(
                  image,
                  height: imageSize ?? 80.r,
                  width: imageWidth ?? imageSize ?? 80.r,
                  fit: BoxFit.fill,
                ),
              ),
            16.wb,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: AppColors.primaryColorTemp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (description.isNotEmpty) 8.hb,
                  if (description.isNotEmpty)
                    Expanded(
                      child: Text(
                        description,
                        // maxLines: 3,
                        // overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontWeight: FontWeight.w300,
                          fontSize: descriptionFontSize ?? 12.sp,
                          color: AppColors.jobNavTextColor,
                        ),
                      ),
                    ),
                  // if (hasDetailButton) 16.hb,
                  // if (hasDetailButton)
                  //   AppFilledButton(
                  //     onTap: onTap,
                  //     title: 'View details',
                  //   ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class QuebecBasicTile1 extends StatelessWidget {
  const QuebecBasicTile1({
    required this.description,
    required this.image,
    required this.onTap,
    required this.title,
    this.hasDetailButton = true,
    this.imageSize,
    this.imageWidth,
    this.descriptionFontSize,
    this.isNetworkImage = false,
    super.key,
  });

  final String title;
  final String description;
  final String image;
  final VoidCallback onTap;
  final bool hasDetailButton;
  final double? imageSize;
  final double? imageWidth;
  final double? descriptionFontSize;
  final bool isNetworkImage;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: hasDetailButton ? onTap : null,
      child: Container(
        height: 125.h,
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
         color: AppColors.white,
          boxShadow:  [
            BoxShadow(
              blurRadius: 6.r,
              color: const Color(0xFFecebeb),
            ),
          ],
          border: Border.all(
            color: AppColors.black.withOpacity(0.1),
          ),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Row(
          crossAxisAlignment: description.isNotEmpty
              ? CrossAxisAlignment.start
              : CrossAxisAlignment.center,
          children: [
            if (isNetworkImage)
              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: CachedNetworkImage(
                  imageUrl: image,
                  height: imageSize ?? 120.r,
                  width: imageWidth ?? imageSize ?? 120.r,
                  fit: BoxFit.cover,
                  progressIndicatorBuilder: (context, url, progress) {
                    return Shimmer.fromColors(
                      baseColor: Colors.grey.shade100,
                      highlightColor: Colors.grey.shade300,
                      child: Container(
                        height: 120.r,
                        width: 120.r,
                        color: AppColors.darkGrey,
                      ),
                    );
                  },
                ),
              )
            else
              Image.asset(
                image,
                height: imageSize ?? 80.h,
                width: imageWidth ?? imageSize ?? 80.r,
                fit: BoxFit.fill,
              ),
            16.wb,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(

                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 16.sp,
                      color: AppColors.primaryColorTemp,
                    ),
                  ),
                  if (description.isNotEmpty) 8.hb,
                  if (description.isNotEmpty)
                    Text(maxLines: 3,
                      description,
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: descriptionFontSize ?? 14.sp,
                        color: AppColors.primaryColorTemp.withOpacity(0.6),
                      ),
                    ),
                  // if (hasDetailButton) 16.hb,
                  // if (hasDetailButton)
                  //   AppFilledButton(
                  //     onTap: onTap,
                  //     title: 'View details',
                  //   ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class QuebecBasicTile2 extends StatelessWidget {
  const QuebecBasicTile2({
    required this.description,
    required this.image,
    required this.onTap,
    required this.title,
    this.hasDetailButton = true,
    this.imageSize,
    this.imageWidth,
    this.descriptionFontSize,
    this.isNetworkImage = false,
    super.key,
  });

  final String title;
  final String description;
  final String image;
  final VoidCallback onTap;
  final bool hasDetailButton;
  final double? imageSize;
  final double? imageWidth;
  final double? descriptionFontSize;
  final bool isNetworkImage;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: hasDetailButton ? onTap : null,
      child: Container(
        height: 100.h,
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          color: AppColors.white,
          boxShadow: const [
            BoxShadow(
              blurRadius: 6,
              color: Color(0xFFecebeb),
            ),
          ],
          border: Border.all(
            color: AppColors.black.withOpacity(0.1),
          ),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Row(
          crossAxisAlignment: description.isNotEmpty
              ? CrossAxisAlignment.start
              : CrossAxisAlignment.center,
          children: [
            if (isNetworkImage)
              ClipRRect(
                borderRadius: BorderRadius.circular(100.r),
                child: CachedNetworkImage(
                  imageUrl: image,
                  // height: imageSize ?? 50.r,
                  // width: imageWidth ?? imageSize ?? 50.r,
                  fit: BoxFit.cover,
                  progressIndicatorBuilder: (context, url, progress) {
                    return Shimmer.fromColors(
                      baseColor: Colors.grey.shade100,
                      highlightColor: Colors.grey.shade300,
                      child: Container(
                        height: 50.r,
                        width: 50.r,
                        color: AppColors.darkGrey,
                      ),
                    );
                  },
                ),
              )
            else
              ClipRRect(
                borderRadius: BorderRadius.circular(100.r),
                child: Image.asset(
                  image,
                  // height: imageSize ?? 80.r,
                  // width: imageWidth ?? imageSize ?? 80.r,
                  fit: BoxFit.fill,
                ),
              ),
            16.wb,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14.sp,
                      color: AppColors.primaryColorTemp,
                    ),
                  ),
                  // if (description.isNotEmpty) 8.hb,
                  // if (description.isNotEmpty)
                  //   Expanded(
                  //     child: Text(
                  //       description,
                  //       maxLines: 3,
                  //       overflow: TextOverflow.ellipsis,
                  //       style: TextStyle(
                  //         fontWeight: FontWeight.w300,
                  //         fontSize: descriptionFontSize ?? 12.sp,
                  //         color: AppColors.textLightBlackColor.withOpacity(0.6),
                  //       ),
                  //     ),
                  //   ),
                  // if (hasDetailButton) 16.hb,
                  // if (hasDetailButton)
                  //   AppFilledButton(
                  //     onTap: onTap,
                  //     title: 'View details',
                  //   ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
