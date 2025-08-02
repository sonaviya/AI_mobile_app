import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

class TodoCardWidget extends StatelessWidget {

  TodoCardWidget({
    required this.status,
  });

  String status;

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
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 4.h,
                        horizontal: 8.w,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100.r),
                        color: AppColors.textLightBlackColor1.withOpacity(0.1),
                        border: Border.all(
                          color: AppColors.black.withOpacity(0.1),
                        ),
                      ),
                      child: Text(
                        'Work',
                        style: TextStyle(
                          color: AppColors.textLightBlackColor.withOpacity(0.6),
                          fontWeight: FontWeight.w400,
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                    8.wb,
                    Image.asset(
                      Images.fag,
                      height: 25.h,
                      width: 25.h,
                    ),
                    8.wb,
                    Text(
                      "Priority 1",
                      style: TextStyle(
                        color: AppColors.red,
                        fontWeight: FontWeight.w400,
                        fontSize: 14.sp,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    CircleAvatar(
                      radius: 12.r,
                      backgroundColor: AppColors.primaryColor.withOpacity(0.1),
                      child: Image.asset(
                        Images.calendarPng,
                        width: 14.r,
                        height: 14.r,
                      ),
                    ),
                    4.wb,
                    Text(
                      "Sept, 10 2024",
                      style: TextStyle(
                        color: AppColors.textLightBlackColor1,
                        fontWeight: FontWeight.w400,
                        fontSize: 14.sp,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            12.hb,
            Text(
              "Finish weekly report",
              style: TextStyle(
                color: AppColors.textLightBlackColor1,
                fontWeight: FontWeight.w400,
                fontSize: 14.sp,
              ),
            ),
            12.hb,
            Text(
              "I have to finish finance weekly report, and will store it in my google account",
              style: TextStyle(
                color: AppColors.textLightBlackColor2.withOpacity(0.6),
                fontWeight: FontWeight.w400,
                fontSize: 14.sp,
              ),
            ),
            12.hb,
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: 12.w,
                vertical: 6.h,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100.r),
                color: AppColors.textLightBlackColor1,
              ),
              child: Text(
                '1/1',
                style: TextStyle(
                  color: AppColors.white,
                  fontWeight: FontWeight.w400,
                  fontSize: 14.sp,
                ),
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
                    color:status == "Finished" ?AppColors.onlineGreen.withOpacity(0.05) : status == "Cancelled" ?AppColors.red.withOpacity(0.05) : AppColors.navyBlue2.withOpacity(0.05),
                  ),
                  child: Text(
                    status == "Finished" ?"Finished" : status == "Cancelled" ?"Cancelled" : "Upcoming",
                    style: TextStyle(
                      color:status == "Finished" ?AppColors.onlineGreen : status == "Cancelled" ?AppColors.red : AppColors.navyBlue2,
                      fontWeight: FontWeight.w400,
                      fontSize: 14.sp,
                    ),
                  ),
                ),
                AppFilledButton(
                  onTap: () {},
                  title: 'View Details',
                  width: 100,
                  textSize: 12,
                  height: 25.h,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
