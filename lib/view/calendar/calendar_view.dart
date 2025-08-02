import 'package:easy_date_timeline/easy_date_timeline.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/calendar/widgets/job_interview_card.dart';
import 'package:ir_mobile_app/view/calendar/widgets/sections_widget.dart';

class CalendarView extends StatefulWidget {
  const CalendarView({super.key});

  @override
  State<CalendarView> createState() => _CalendarViewState();
}

class _CalendarViewState extends State<CalendarView> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF9F9F9),
      child: Column(
        children: [
          25.hb,
          MediaQuery.of(context).padding.top.hb,
          const SectionsWidget(),
          16.hb,
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    EasyDateTimeLine(
                      initialDate: DateTime.now(),
                      headerProps: const EasyHeaderProps(
                        showHeader: false,
                      ),
                      dayProps: EasyDayProps(
                        inactiveDayStyle: DayStyle(
                          dayNumStyle: TextStyle(
                            color: AppColors.textLightBlackColor1,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                          ),
                          dayStrStyle: TextStyle(
                            color: AppColors.textLightBlackColor1,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                          ),
                          borderRadius: 12.r,
                        ),
                        disabledDayStyle:  DayStyle(
                          dayNumStyle: TextStyle(
                            color: AppColors.textLightBlackColor1,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                          ),
                          dayStrStyle: TextStyle(
                            color: AppColors.textLightBlackColor1,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                          ),
                          borderRadius: 12.r,
                        ),
                        todayHighlightColor: AppColors.textLightBlackColor1.withOpacity(0.4),
                        dayStructure: DayStructure.dayStrDayNum,
                        height: 68.h,
                        width: 55.w,
                        todayStyle: DayStyle(
                          dayNumStyle: TextStyle(
                            color: AppColors.textLightBlackColor,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                          ),
                          dayStrStyle: TextStyle(
                            color: AppColors.textLightBlackColor,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                          ),
                          borderRadius: 12.r,
                        ),
                        activeDayStyle:  DayStyle(
                          dayNumStyle: TextStyle(
                            color: AppColors.white.withOpacity(0.6),
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                          ),
                          dayStrStyle: TextStyle(
                            color: AppColors.white.withOpacity(0.6),
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                          ),
                          borderRadius: 12.r,
                        ),
                      ),
                      activeColor: AppColors.textLightBlackColor1,
                      onDateChange: (selectedDate) {
                        //`selectedDate` the new date selected.
                      },
                    ),
                    20.hb,
                    Row(
                      children: [
                        Text(
                          "Today Tasks",
                          style: TextStyle(
                            color: AppColors.textLightBlackColor,
                            fontWeight: FontWeight.w500,
                            fontSize: 12.sp,
                          ),
                        ),
                        4.wb,
                        CircleAvatar(
                          radius: 12.r,
                          backgroundColor: AppColors.red,
                          child: Text(
                            "2",
                            style: TextStyle(
                              color: AppColors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 12.sp,
                            ),
                          ),
                        ),
                      ],
                    ),
                    28.hb,
                    Column(
                      children: List.generate(
                        10,
                        (index) {
                          return  const JobInterviewCard();
                        },
                      ),
                    )
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
