import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_outlined_button.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/learning_french_language_%20test/learn_french_language/widgets/lesson_completed_widget.dart';

import '../../../component_library/custom_widgets/app_filled_button.dart';


class LessonCompletedScreen extends ConsumerStatefulWidget {
  const LessonCompletedScreen({super.key});

  static String route = "LessonCompletedScreen";

  @override
  ConsumerState<LessonCompletedScreen> createState() =>
      _LessonCompletedScreenState();
}

class _LessonCompletedScreenState
    extends ConsumerState<LessonCompletedScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.white,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              150.hb,
              Center(
                child: Image.asset(
                  Images.cupImg,
                  height: 120.h,
                  width: 120.w,
                ),
              ),
              16.hb,
              Text(
                "Perfect Score!",
                style: TextStyle(
                    color: AppColors.primaryColorTemp,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w600),
              ),
              Text(
                "Your scored is 100%. Great work! you will get 10 bonus and start for being brilliant",
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: AppColors.primaryColorTemp.withOpacity(0.6),
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400),
              ),
              90.hb,
              Container(
                height: 50.h,
                margin: EdgeInsets.symmetric(horizontal: 15.w),
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                decoration: BoxDecoration(
                    color: AppColors.white,
                    border: Border.all(color: AppColors.black.withOpacity(0.1)),
                    borderRadius: BorderRadius.circular(10.r)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          "Stars",
                          style: TextStyle(
                              color: AppColors.primaryColorTemp,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600),
                        ),
                        3.wb,
                        Image.asset(
                          Images.errorImg,
                          height: 12.h,
                          width: 12.w,
                        )
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          "+20",
                          style: TextStyle(
                              color: AppColors.primaryColorTemp,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600),
                        ),
                        3.wb,
                        Icon(
                          Icons.star_rounded,
                          size: 16.w,
                          color: const Color(0xFFFFC107),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Spacer(),
              16.hb,
              const Divider(
                thickness: 1,
              ),
              16.hb,
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 30.0.w),
                child: AppFilledButton(
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(context, MaterialPageRoute(
                      builder: (context) {
                        return const LessonCompletedScreen();
                      },
                    ));
                  },
                  title: "Continue",
                  height: 40.h,
                  radius: 8,
                  textSize: 14.sp,
                  textColor: AppColors.white,
                ),
              ),
             10.hb,
             AppOutlinedButton(
                    height: 33.h,
                    radius: 8,
                    textSize: 14.sp,
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        scrollControlDisabledMaxHeightRatio: 0.9,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(16.r),
                            topRight: Radius.circular(16.r),
                          ),
                        ),
                        builder: (context) {
                          return const LessonCompletedWidget();
                        },
                      );
                    }, title: "Recap Lesson"),


              16.hb,
            ],
          ),
        ));
  }
}
