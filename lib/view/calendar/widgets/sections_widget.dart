import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/back_button_widget.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/close_button.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/calendar/views/appointments_and_events.dart';
import 'package:ir_mobile_app/view/calendar/views/job_interviews_screen.dart';
import 'package:ir_mobile_app/view/calendar/views/legal_doc_list.dart';
import 'package:ir_mobile_app/view/calendar/views/todos_screen.dart';
import 'package:ir_mobile_app/view/calendar/widgets/job_interview_card.dart';

class SectionsWidget extends StatelessWidget {
  const SectionsWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Stack(
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: PopupMenuButton<String>(
                  constraints: BoxConstraints(minWidth: 300.w, maxWidth: 320.w),
                  onSelected: (String value) {
                    // Handle the selection
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Selected: $value')),
                    );
                  },
                  itemBuilder: (BuildContext context) {
                    return [
                      PopupMenuItem<String>(
                        enabled: false,
                        child: Container(
                          width: 340.w,
                          padding: const EdgeInsets.all(10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Go To Specific Section',
                                style: TextStyle(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14.sp,
                                  color: AppColors.textLightBlackColor1,
                                ),
                              ),
                              const CloseButtonWidget()
                            ],
                          ),
                        ),
                      ),
                      PopupMenuItem<String>(
                        value: 'Appointment and Events',
                        child: Padding(
                          padding: EdgeInsets.only(bottom: 12.h),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(100.r),
                            onTap: () {
                              Navigator.pop(context);
                              Navigator.pushNamed(
                                  context, AppointmentsAndEvents.route);
                            },
                            child: Container(
                              height: 45.h,
                              width: 311.w,
                              padding: EdgeInsets.all(8.w),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: AppColors.black.withOpacity(0.1),
                                ),
                                borderRadius: BorderRadius.circular(100.r),
                              ),
                              child: Row(
                                children: [
                                  Image.asset(
                                    Images.appointmentsPng,
                                    height: 30.r,
                                    width: 30.r,
                                  ),
                                  6.wb,
                                  Text(
                                    "Appointment and Events",
                                    style: TextStyle(
                                      color: AppColors.textLightBlackColor
                                          .withOpacity(0.6),
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14.sp,
                                    ),
                                  ),
                                  const Spacer(),
                                  Icon(
                                    Icons.chevron_right,
                                    size: 20.r,
                                    color: AppColors.textLightBlackColor
                                        .withOpacity(0.6),
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      PopupMenuItem<String>(
                        value: 'Job Interviews',
                        child: Padding(
                          padding: EdgeInsets.only(bottom: 12.h),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(100.r),
                            onTap: () {
                              Navigator.pop(context);
                              Navigator.pushNamed(
                                  context, JobInterviewsView.route);
                            },
                            child: Container(
                              height: 45.h,
                              width: 311.w,
                              padding: EdgeInsets.all(8.r),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: AppColors.black.withOpacity(0.1),
                                ),
                                borderRadius: BorderRadius.circular(100.r),
                              ),
                              child: Row(
                                children: [
                                  Image.asset(
                                    Images.jobInterviewPng,
                                    height: 30.r,
                                    width: 30.r,
                                  ),
                                  6.wb,
                                  Text(
                                    "Job Interviews",
                                    style: TextStyle(
                                      color: AppColors.textLightBlackColor
                                          .withOpacity(0.6),
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14.sp,
                                    ),
                                  ),
                                  const Spacer(),
                                  Icon(
                                    Icons.chevron_right,
                                    size: 20.r,
                                    color: AppColors.textLightBlackColor
                                        .withOpacity(0.6),
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      PopupMenuItem<String>(
                        value: 'Legal Document Expiry',
                        child: Padding(
                          padding: EdgeInsets.only(bottom: 12.h),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(100.r),
                            onTap: () {
                              Navigator.pop(context);
                              Navigator.pushNamed(
                                  context, LegalDocExpiryList.route);
                            },
                            child: Container(
                              height: 45.h,
                              width: 311.w,
                              padding: EdgeInsets.all(8.r),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: AppColors.black.withOpacity(0.1),
                                ),
                                borderRadius: BorderRadius.circular(100.r),
                              ),
                              child: Row(
                                children: [
                                  Image.asset(
                                    Images.legalDocExpiryPng,
                                    height: 30.r,
                                    width: 30.r,
                                  ),
                                  6.wb,
                                  Text(
                                    "Legal Document Expiry",
                                    style: TextStyle(
                                      color: AppColors.textLightBlackColor
                                          .withOpacity(0.6),
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14.sp,
                                    ),
                                  ),
                                  const Spacer(),
                                  Icon(
                                    Icons.chevron_right,
                                    size: 20.r,
                                    color: AppColors.textLightBlackColor
                                        .withOpacity(0.6),
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      PopupMenuItem<String>(
                        value: 'To Do List',
                        child: Padding(
                          padding: EdgeInsets.only(bottom: 12.h),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(100.r),
                            onTap: () {
                              Navigator.pop(context);
                              Navigator.pushNamed(context, TodosListView.route);
                            },
                            child: Container(
                              height: 45.h,
                              width: 311.w,
                              padding: EdgeInsets.all(8.r),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: AppColors.black.withOpacity(0.1),
                                ),
                                borderRadius: BorderRadius.circular(100.r),
                              ),
                              child: Row(
                                children: [
                                  Image.asset(
                                    Images.todoListPng,
                                    height: 30.r,
                                    width: 30.r,
                                  ),
                                  6.wb,
                                  Text(
                                    "To Do List",
                                    style: TextStyle(
                                      color: AppColors.textLightBlackColor
                                          .withOpacity(0.6),
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14.sp,
                                    ),
                                  ),
                                  const Spacer(),
                                  Icon(
                                    Icons.chevron_right,
                                    size: 20.r,
                                    color: AppColors.textLightBlackColor
                                        .withOpacity(0.6),
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ];
                  },
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Image.asset(
                    Images.sectionsPng,
                    height: 30.r,
                    width: 30.r,
                  ),
                ),
              ),
            ],
          ),
          Row(
            children: [
              BackButtonWidget(
                onTap: () {},
              ),
              7.wb,
              Container(
                padding: EdgeInsets.all(8.r),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color: AppColors.black.withOpacity(0.1),
                  ),
                  borderRadius: BorderRadius.circular(100.r),
                ),
                child: Row(
                  children: [
                    SvgPicture.asset(
                      Images.calendarSvg,
                      height: 18.r,
                      width: 18.r,
                      color: AppColors.textLightBlackColor.withOpacity(0.6),
                    ),
                    6.wb,
                    Text(
                      "September 5, 2022",
                      style: TextStyle(
                        color: AppColors.textLightBlackColor.withOpacity(0.6),
                        fontWeight: FontWeight.w500,
                        fontSize: 12.sp,
                      ),
                    ),
                  ],
                ),
              ),
              7.wb,
              ForwardButtonWidget(
                onTap: () {},
              )
            ],
          ),
        ],
      ),
    );
  }
}
