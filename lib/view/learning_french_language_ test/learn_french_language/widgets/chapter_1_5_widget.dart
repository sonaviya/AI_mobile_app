import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/learning_french_language_%20test/learn_french_language/lesson_completed_screen.dart';
import '../../../../component_library/assets_names/images_names.dart';
import '../../../../component_library/colors/app_colors.dart';
import '../../../../component_library/custom_widgets/app_filled_button.dart';


class Chapter15Widget extends ConsumerWidget {
  const Chapter15Widget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return
      Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: AppColors.black,
                  size: 20.w,
                ),
                Center(
                  child: Image.asset(
                    Images.goodJobImg,
                    height: 32.h,
                    width: 32.w,
                  ),
                ),
                20.hb,
                Center(
                  child: Text(
                    "Good job",
                    style: TextStyle(
                        color: AppColors.introTextColor.withOpacity(0.8),
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600),
                  ),
                ),
                24.hb,
                Container(
                  padding: EdgeInsets.all(12.w),
                  decoration: BoxDecoration(
                    color: AppColors.introTextColor.withOpacity(0.03),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            Images.volumeImg,
                            height: 10.h,
                            width: 10.w,
                          ),
                          5.wb,
                          Text(
                            "Au revoir",
                            style: TextStyle(
                                color: AppColors.introTextColor.withOpacity(0.8),
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                      Padding(
                        padding: EdgeInsets.only(left: 15.w),
                        child: Text(
                          "Hello! / Good Day!",
                          style: TextStyle(
                              color: AppColors.introTextColor.withOpacity(0.8),
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w300),
                        ),
                      ),
                    ],
                  ),
                ),
                12.hb,
                Text(
                  "Seb says goodbye to you by saying “au revoir”.",
                  style: TextStyle(
                      color: const Color(0xFF0D1F51),
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600),
                )
              ],
            ),
          ),
          16.hb,
          const Divider(
            thickness: 1,
          ),
          16.hb,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.0.w),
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
          16.hb,
        ],
      )
    ;
  }
}
