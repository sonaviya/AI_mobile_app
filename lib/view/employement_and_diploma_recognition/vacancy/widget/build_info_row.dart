import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

import '../../../../component_library/colors/app_colors.dart';

class BuildInfoRow extends StatelessWidget {
  final String? imagePath,  title,  value;
  const BuildInfoRow({super.key,this.title,this.value,this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.asset(imagePath!, width: 40.w, height: 40.w),
        // Image instead of icon
        5.wb,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              7.hb,
              Text(
                title!,
                style: TextStyle(
                    fontSize: 14.sp, color: AppColors.jobDetailsTextColor),
              ),
              SizedBox(height: 1.h),
              Text(
                value!,
                style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.introTextColor),
              ),
              Divider(
                color: AppColors.lightBlackColor1,
                thickness: 1, // Adjust thickness as needed
              ),
              5.hb,
            ],
          ),
        ),
      ],
    );
  }
}
