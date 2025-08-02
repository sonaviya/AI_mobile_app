import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/calendar/views/widgets/edit_appointment_widget.dart';
import 'package:ir_mobile_app/view/calendar/views/widgets/edit_job_widget.dart';
import '../../../../component_library/colors/app_colors.dart';

class JobDetailWidget extends StatelessWidget {
  const JobDetailWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              color: AppColors.lightWhite,
              alignment: Alignment.center,
              height: 60.h,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(
                    Images.backArrowImg,
                    height: 24.h,
                    width: 24.w,
                  ),
                  Text(
                    "Job Interview",
                    style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryColorTemp.withOpacity(0.8)),
                  ),
                  InkWell(
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          shape: const RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.vertical(top: Radius.circular(16)),
                          ),
                          isScrollControlled: true,
                          builder: (context) {
                            return const EditJobWidget();
                          },
                        );
                      },
                      child: Image.asset(Images.editIconImg, height: 24.h, width: 24.w)),
                ],
              ),
            ),
            Row(
              children: [
                Image.asset(Images.calenderImg, height: 60.h, width: 60.w),
                10.wb,
                Text("ABCD Event",
                    style: TextStyle(
                        color: Color(0xFF2B2B2C),
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500)),
              ],
            ),
            16.hb,

            // Appointment description
            _detailTile(
              title: "Job Intervew descriptionss",
              content: "Summer events",
            ),
            16.hb,

            // Event location
            _detailTile(
              title: "Job Interview Locations",
              content: "Google Meets: https://xyzgooglemeeting.jobinterview...",
            ),
            16.hb,

            // Event Date
            _detailTile(
              title: "Date",
              content: "Monday, 09 September 2024",
              icon: Images.navCalendar,
            ),
            16.hb,

            // Start and End time
            Row(
              children: [
                Expanded(
                  child: _detailTile(
                    title: "Start",
                    content: "10:30 AM",
                    icon: Images.clockIconImg,
                  ),
                ),
                16.wb,
                Expanded(
                  child: _detailTile(
                    title: "End",
                    content: "11:30 AM",
                    icon: Images.clockIconImg,
                  ),
                ),
              ],
            ),
            16.hb,

            // Repeat section
            _detailTile(
              title: "Repeat",
              content: "MON",
              color: const Color(0xFF0D1F51),
              isButton: true,
              textColor: AppColors.white,
            ),
            16.hb,

            // Repeat every
            _detailTile(
              title: "Repeat every?",
              content: "Weekly",
            ),
            16.hb,
          ],
        ),
      ),
    );
  }

  Widget _detailTile({
    required String title,
    required String content,
    String? icon,
    bool isButton = false,
    Color? color,
    Color? textColor,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: TextStyle(
                color: Color(0xFF2B2B2C),
                fontSize: 12.sp,
                fontWeight: FontWeight.w500)),
        6.hb,
        if (isButton)
          Container(
            height: 36.h,
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              color: color ?? AppColors.lightWhite,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(content,
                style: TextStyle(
                    color: textColor ?? Color(0xFF0D1F51),
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400)),
          )
        else
          Container(
            height: 36.h,
            padding: EdgeInsets.all(10.w),
            child: Row(
              children: [
                if (icon != null) Image.asset(icon, height: 16.h, width: 16.w),
                if (icon != null) SizedBox(width: 8.h),
                Expanded(
                  child: Text(content,
                      style: TextStyle(
                          color: Color(0xFF0D1F51),
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400)),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
