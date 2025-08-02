import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/calendar/views/widgets/appointment_card_widget.dart';
import 'package:ir_mobile_app/view/calendar/widgets/job_interview_card.dart';

class MyJobInterviews extends StatefulWidget {
  const MyJobInterviews({super.key});

  @override
  State<MyJobInterviews> createState() => _MyJobInterviewsState();
}

class _MyJobInterviewsState extends State<MyJobInterviews> {
  final _options = [
    'Upcoming',
    'Finished',
    'Cancelled',
  ];

  String _selectedOption = 'Upcoming';
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(
                _options.length,
                    (index) {
                  return Padding(
                    padding: EdgeInsets.only(
                        right: 10.w, left: index == 0 ? 10.w : 0),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(100.r),
                      onTap: () {
                        setState(() {
                          _selectedOption = _options[index];
                        });
                      },
                      child: Container(
                        height: 35.h,
                        alignment: Alignment.center,
                        padding: EdgeInsets.symmetric(
                          horizontal: 22.w,
                          vertical: 8.h,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100.r),
                          color: _selectedOption == _options[index]
                              ? AppColors.textLightBlackColor1
                              : AppColors.textLightBlackColor.withOpacity(0.1),
                        ),
                        child: Text(
                          _options[index],
                          style: TextStyle(
                            color: _selectedOption == _options[index]
                                ? AppColors.white
                                : AppColors.textLightBlackColor.withOpacity(0.3),
                            fontWeight: FontWeight.w500,
                            fontSize: 12.sp,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            24.hb,
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: List.generate(
                    10,
                    (index) {
                      return  JobInterviewCard();
                    },
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
