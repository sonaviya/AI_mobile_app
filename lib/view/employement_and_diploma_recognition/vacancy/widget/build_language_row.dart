import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

import '../../../../component_library/assets_names/images_names.dart';
import '../../../../component_library/colors/app_colors.dart';

class BuildLanguageRow extends StatelessWidget {
  const BuildLanguageRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 1.5.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(Images.jobDetailLanguage, width: 40.w, height: 40.w),
          // Image instead of icon
          5.wb,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Language",
                  style: TextStyle(
                      fontSize: 14.sp, color: AppColors.jobDetailsTextColor)),
              SizedBox(height: 0.5.h),
              Row(
                children: [
                  Row(
                    children: [
                      Image.asset(Images.jobDetailFrance,
                          width: 20.w, height: 20.w),
                      5.wb,
                      Text(
                        "French",
                        style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.introTextColor),
                      ),
                    ],
                  ),
                  7.wb,
                  Container(
                      height: 8,
                      width: 8,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.lightGrey,
                      )),
                  7.wb,
                  Row(
                    children: [
                      Image.asset(Images.jobDetailEngland,
                          width: 20.w, height: 20.w),
                      5.wb,
                      Text(
                        "English",
                        style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.introTextColor),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
