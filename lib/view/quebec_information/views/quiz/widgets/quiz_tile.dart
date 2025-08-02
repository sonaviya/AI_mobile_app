import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/api/api_url.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:shimmer/shimmer.dart';

class QuizTile extends StatelessWidget {
  QuizTile({
    required this.title,
    required this.description,
    required this.onTap,
    required this.imagePath,
    this.isNetworkImage,
    super.key,
  });

  final String title;
  final String description;
  final String imagePath;
  bool? isNetworkImage;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          border: Border.all(
            color: AppColors.black.withOpacity(0.1),
          ),
          borderRadius: BorderRadius.circular(16.r),
          color: AppColors.white,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isNetworkImage!)
              ClipRRect(
                borderRadius: BorderRadius.circular(50.r),
                child: CachedNetworkImage(
                  imageUrl: "${ApiUrl.baseUrl}/$imagePath",
                  height: 56.r,
                  width: 56.r,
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
                  imagePath,
                  height: 56.r,
                  width: 56.r,
                  fit: BoxFit.fill,
                ),
              ),
            12.wb,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14.sp,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  8.hb,
                  SizedBox(
                    width: 250.w,
                    child: Text(
                      description,
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 12.sp,
                        color: AppColors.primaryColor.withOpacity(0.6),
                      ),
                    ),
                  ),
                  // 28.hb,
                  // AppFilledButton(
                  //   onTap: onTap,
                  //   title: 'Start Now!',
                  // )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
