import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/calendar/views/widgets/add_new_job_widget.dart';
import 'package:ir_mobile_app/view/calendar/views/widgets/job_detail_widget.dart';

class JobInterviewCard extends StatelessWidget {
  const JobInterviewCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          4.wb,
          Text(
            "08:30 AM",
            style: TextStyle(
              color: AppColors.textLightBlackColor.withOpacity(0.4),
              fontWeight: FontWeight.w400,
              fontSize: 12.sp,
            ),
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: Container(
              padding: EdgeInsets.all(14.r),
              decoration: BoxDecoration(
                color: AppColors.white,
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
                          color: AppColors.textLightBlackColor1,
                          fontWeight: FontWeight.w500,
                          fontSize: 12.sp,
                        ),
                      ),
                      const Spacer(),
                      4.wb,
                      Text(
                        "08:30 - 10:00 AM",
                        style: TextStyle(
                          color: AppColors.textLightBlackColor.withOpacity(0.4),
                          fontWeight: FontWeight.w300,
                          fontSize: 12.sp,
                        ),
                      ),
                    ],
                  ),
                  8.hb,
                  Text(
                    'Interview with IR Company',
                    style: TextStyle(
                      color: AppColors.textLightBlackColor.withOpacity(0.6),
                      fontWeight: FontWeight.w400,
                      fontSize: 12.sp,
                    ),
                  ),
                  12.hb,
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
                          return const JobDetailWidget();
                        },
                      );
                    },
                    title: 'View Details',
                    width: 120,
                    height: 36,
                    textColor: AppColors.white,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
