import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import '../../../../component_library/assets_names/images_names.dart';
import '../../../../component_library/colors/app_colors.dart';
import '../../../../component_library/custom_widgets/app_filled_button.dart';
import '../result_screen.dart';

class RecordingSubmitWidget extends ConsumerWidget {
  const RecordingSubmitWidget({super.key});

  static String route = "OralExpressionWidget";

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    backgroundColor: AppColors.white,
                    radius: 12.r,
                    child: Icon(
                      Icons.arrow_back_ios_new_rounded,
                      size: 12.w,
                      color: AppColors.primaryColorTemp.withOpacity(0.80),
                    ),
                  ),
                  Column(
                    children: [
                      Image.asset(
                        Images.goodJobImg,
                        height: 60.h,
                        width: 60.w,
                      ),
                      4.hb,
                      Text(
                        "Good job",
                        style: TextStyle(
                            color: AppColors.introTextColor.withOpacity(0.8),
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                  const SizedBox()
                ],
              ),
              12.hb,
              Text(
                "Your response:",
                style: TextStyle(
                    color: AppColors.introTextColor.withOpacity(0.8),
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400),
              ),
              12.hb,
              Container(
                height: 45.h,
                padding: EdgeInsets.all(12.w),
                width: double.infinity,
                decoration: BoxDecoration(
                    color: AppColors.introTextColor.withOpacity(0.03),
                    borderRadius: BorderRadius.circular(30.r)),
                child: Row(
                  children: [
                    Image.asset(Images.recoderImg, height: 18.h, width: 18.w),
                    8.wb,
                    Expanded(
                      child: Text(
                        "My city is very beautiful, with many parks.",
                        style: TextStyle(
                            color: AppColors.introTextColor.withOpacity(0.8),
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),
              12.hb,
              Text(
                "Suggested Correction:",
                style: TextStyle(
                    color: AppColors.introTextColor.withOpacity(0.8),
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400),
              ),
              12.hb,
              Container(
                height: 45.h,
                padding: EdgeInsets.all(12.w),
                width: double.infinity,
                decoration: BoxDecoration(
                    color: AppColors.introTextColor.withOpacity(0.03),
                    borderRadius: BorderRadius.circular(30.r)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset(Images.recoderImg, height: 18.h, width: 18.w),
                    8.wb,
                    Expanded(
                      child: Text(
                        "My hometown is very beautiful, it has many parks.",
                        style: TextStyle(
                            color: AppColors.introTextColor.withOpacity(0.8),
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        16.hb,
        const Divider(
          thickness: 1,
        ),
        16.hb,
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: AppFilledButton(
              height: 40.h,
              textSize: 12.sp,
              radius: 8.r,
              color: const Color(0xFF0D1F51),
              textColor: AppColors.white,
              onTap: () {
                Navigator.pushNamed(
                  context,
                  ResultScreen.route,
                  arguments: {
                    "correctAnswers": 1,
                    "totalQuestions": 3,
                  },
                );
              },
              title: "Continue"),
        ),
        20.hb
      ],
    );
  }
}
