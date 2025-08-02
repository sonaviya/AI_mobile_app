import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/models/content/content.dart';

class FestivalCard extends StatelessWidget {
  const FestivalCard({required this.content, super.key});

  final Content content;

  @override
  Widget build(BuildContext context) {
    return Container(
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(50.r),
            child: CachedNetworkImage(
              imageUrl: content.imagePath,
              height: 90.r,
              width: 90.r,
              fit: BoxFit.cover,
            ),
          ),
          16.wb,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 180.w,
                  child: Text(
                    content.title,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 14.sp,
                      color: AppColors.textLightBlackColor ,
                    ),
                  ),
                ),
                8.hb,
                Row(
                  children: [
                    SvgPicture.asset(Images.calendarSvg),
                    2.wb,
                    Expanded(
                      child: Text(
                        content.date ?? '',
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 12.sp,
                          color: AppColors.textLightBlackColor.withOpacity(0.6),
                        ),
                      ),
                    ),
                  ],
                ),
                8.hb,
                SizedBox(
                  width: 200.w,
                  child: Text(
                    content.description,
                    style: TextStyle(
                      fontWeight: FontWeight.w300,
                      fontSize: 12.sp,
                      color: AppColors.textLightBlackColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
