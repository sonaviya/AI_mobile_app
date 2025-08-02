import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

class JobInterviewCard extends StatelessWidget {
  const JobInterviewCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Container(
        padding: EdgeInsets.all(14.r),
        decoration: BoxDecoration(
          border: Border.all(
            color: AppColors.black.withOpacity(0.1),
          ),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Image.asset(
                  Images.jobInterviewPng,
                  height: 22.r,
                  width: 22.r,
                ),
                4.wb,
                Text(
                  "Job Interview",
                  style: TextStyle(
                    color: AppColors.primaryColor,
                    fontWeight: FontWeight.w500,
                    fontSize: 12.sp,
                  ),
                ),
                const Spacer(),
                4.wb,
                Text(
                  "08:30 - 10:00 AM",
                  style: TextStyle(
                    color: AppColors.primaryColor.withOpacity(0.4),
                    fontWeight: FontWeight.w300,
                    fontSize: 12.sp,
                  ),
                ),
              ],
            ),
            8.hb,
            Text(
              'Summer Events',
              style: TextStyle(
                color: AppColors.primaryColor.withOpacity(0.6),
                fontWeight: FontWeight.w400,
                fontSize: 12.sp,
              ),
            ),
            16.hb,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    vertical: 4.h,
                    horizontal: 8.w,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100.r),
                    color: AppColors.navyBlue.withOpacity(0.1),
                  ),
                  child: Text(
                    'Upcoming',
                    style: TextStyle(
                      color: AppColors.navyBlue,
                      fontWeight: FontWeight.w400,
                      fontSize: 12.sp,
                    ),
                  ),
                ),
                AppFilledButton(
                  onTap: () {},
                  title: 'View Details',
                  width: 78,
                  textSize: 10,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
