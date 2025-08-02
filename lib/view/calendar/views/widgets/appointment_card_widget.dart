import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/calendar/views/widgets/appointment_detail_widget.dart';

import '../../../profile/widgets/resume_bottomsheet_widget.dart';

class AppointmentCardWidget extends StatelessWidget {
  const AppointmentCardWidget(this.status, {super.key});
  final String? status;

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
                  "ABC Event",
                  style: TextStyle(
                    color: AppColors.textLightBlackColor1,
                    fontWeight: FontWeight.w400,
                    fontSize: 14.sp,
                  ),
                ),
                const Spacer(),
                4.wb,
                Text(
                  "08:30 - 10:00 AM",
                  style: TextStyle(
                    color: AppColors.textLightBlackColor.withOpacity(0.4),
                    fontWeight: FontWeight.w400,
                    fontSize: 14.sp,
                  ),
                ),
              ],
            ),
            8.hb,
            Text(
              'Summer Events',
              style: TextStyle(
                color: AppColors.textLightBlackColor.withOpacity(0.6),
                fontWeight: FontWeight.w400,
                fontSize: 14.sp,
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
                    color: status == "Finished"
                        ? AppColors.onlineGreen.withOpacity(0.05)
                        : status == "Cancelled"
                            ? AppColors.red.withOpacity(0.05)
                            : AppColors.navyBlue2.withOpacity(0.05),
                  ),
                  child: Text(
                    status ?? "",
                    style: TextStyle(
                      color: status == "Finished"
                          ? AppColors.onlineGreen
                          : status == "Cancelled"
                              ? AppColors.red
                              : AppColors.navyBlue2,
                      fontWeight: FontWeight.w400,
                      fontSize: 14.sp,
                    ),
                  ),
                ),
                AppFilledButton(
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      shape: const RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.vertical(top: Radius.circular(16)),
                      ),
                      isScrollControlled: true,
                      builder: (context) {
                        return const AppointmentDetailWidget();
                      },
                    );
                  },
                  title: 'View Details',
                  width: 100.w,
                  textSize: 12.sp,
                  fontWeight: FontWeight.w400,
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
