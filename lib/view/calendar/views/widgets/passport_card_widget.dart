import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

class PassportCardWidget extends StatelessWidget {
  PassportCardWidget({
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
              children: [
                Image.asset(
                  Images.legalDocExpiryPng,
                  height: 22.r,
                  width: 22.r,
                ),
                4.wb,
                Text(
                  "Passport",
                  style: TextStyle(
                    color: AppColors.textLightBlackColor1,
                    fontWeight: FontWeight.w400,
                    fontSize: 14.sp,
                  ),
                ),
                const Spacer(),
                4.wb,
                Text(
                  "Expired date: Sept, 10 2024",
                  style: TextStyle(
                    color: AppColors.red,
                    fontWeight: FontWeight.w400,
                    fontSize: 14.sp,
                  ),
                ),
              ],
            ),
            14.hb,
            Text(
              'Passport Reminder',
              style: TextStyle(
                color: AppColors.textLightBlackColor.withOpacity(0.6),
                fontWeight: FontWeight.w400,
                fontSize: 14.sp,
              ),
            ),
            16.hb,
            Text(
              '“Sara, please check the expiry passport because it’s very important',
              style: TextStyle(
                color: AppColors.textLightBlackColor1,
                fontWeight: FontWeight.w400,
                fontSize: 14.sp,
              ),
            ),
            24.hb,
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
                    color: status == 'Cancelled'
                        ? AppColors.red.withOpacity(0.1)
                        : status == 'Upcoming'
                            ? AppColors.navyBlue2.withOpacity(0.1)
                            : AppColors.onlineGreen.withOpacity(0.1),
                  ),
                  child: Text(
                    status == 'Cancelled'
                        ? 'Cancelled'
                        : status == 'Upcoming'
                            ? 'Upcoming'
                            : "Finished",
                    style: TextStyle(
                      color: status == 'Cancelled'
                          ? AppColors.red
                          : status == 'Upcoming'
                              ? AppColors.navyBlue2
                              : AppColors.onlineGreen,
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
                  fontWeight: FontWeight.w400,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
