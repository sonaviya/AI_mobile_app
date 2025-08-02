import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../../../component_library/colors/app_colors.dart';
import '../../../../../../component_library/custom_widgets/custom_text_field/custom_text.dart';

class BuildGrowingItem extends StatelessWidget {
  final String? title;
  final String? imagePath;
  final int? index;

  const BuildGrowingItem({super.key, this.title, this.imagePath, this.index});

  @override
  Widget build(BuildContext context) {
    int selectIndex = 0;
    Color backgroundColor = (selectIndex == index)
        ? AppColors.yellow
        : AppColors.white; // Change color when selected

    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        boxShadow: const [
          BoxShadow(
            blurRadius: 6,
            color: Color(0xFFecebeb),
          ),
        ],
        border: Border.all(
          color: AppColors.primaryColorTemp.withOpacity(0.1),
        ),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Container(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(4.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(
                  10.r,
                ),
                child: CachedNetworkImage(
                  imageUrl: Uri.encodeFull(imagePath ?? ''),
                  fit: BoxFit.fill,
                  height: 56.h,
                  width: 56.w,
                  progressIndicatorBuilder: (context, url, progress) {
                    return Shimmer.fromColors(
                      baseColor: Colors.grey.shade100,
                      highlightColor: Colors.grey.shade300,
                      child: Container(
                        height: 56.h,
                        width: 56.w,
                        color: AppColors.darkGrey,
                      ),
                    );
                  },
                ),
              ),
            ),
            8.hb,
            CustomText(
              title: title,
              fontSize: 14.sp,
              maxLines: 2,
              fontWeight: FontWeight.w500,
              textColor: AppColors.textLightBlackColor.withOpacity(0.8),
              textAlign: TextAlign.center, // Center the text
            ),
          ],
        ),
      ),
    );
  }
}
