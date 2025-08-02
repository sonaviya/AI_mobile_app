import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

import '../../../component_library/assets_names/images_names.dart';
import '../../../component_library/colors/app_colors.dart';
import '../../../component_library/custom_widgets/app_filled_button.dart';
import 'chapter_1_4_screen.dart';

class Chapter13Screen extends ConsumerStatefulWidget {
  const Chapter13Screen({super.key});

  static String route = "Chapter13Screen";

  @override
  ConsumerState<Chapter13Screen> createState() => _Chapter13ScreenState();
}

class _Chapter13ScreenState extends ConsumerState<Chapter13Screen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding:
              EdgeInsets.symmetric(horizontal: 16.0.w, vertical: 8.0.h),
              child: Row(
                children: [
                  Image.asset(
                    Images.backArrowImg,
                    height: 24.h,
                    width: 24.w,
                  ),
                  8.wb,
                  Expanded(
                    flex: 9,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: 1 / 12,
                        backgroundColor: Colors.grey[300],
                        color: const Color(0xFF0D1F51),
                        minHeight: 12.h,
                      ),
                    ),
                  ),
                  8.wb,
                  Text("1/12",
                      style:
                      TextStyle(color: AppColors.black, fontSize: 12.sp)),
                ],
              ),
            ),
            16.hb,
            Text(
              "Look, something new!",
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryColorTemp.withOpacity(0.8),
              ),
            ),
            24.hb,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0.w),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16.r),
                      child: Image.asset(
                        Images.sample1Img, // Replace with your image path
                        fit: BoxFit.cover,
                        height: 250.h,
                        width: double.infinity,
                      ),
                    ),
                    Positioned(
                      bottom: 16.h,
                      left: 40.w,
                      right: 40.w,
                      child: Container(
                        height: 40.h,
                        decoration: BoxDecoration(
                          color: AppColors.primaryColorTemp.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(30.r),
                        ),
                        padding: EdgeInsets.symmetric(
                            horizontal: 8.w, vertical: 8.h),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Image.asset(
                              Images.playIconImg,
                              height: 26.h,
                              width: 26.w,
                            ),
                            Expanded(
                              child: Slider(
                                value: 0.3,
                                onChanged: null,
                                activeColor: AppColors.white,
                                inactiveColor: Colors.grey,
                              ),
                            ),
                            Text(
                              "1x",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            24.hb,
            // Translation Text
            Text(
              "Je m’appelle Seb.",
              style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.introTextColor),
            ),
            8.hb,
            Text(
              "My name is Seb",
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w400,
                color: AppColors.introTextColor.withOpacity(0.60),
              ),
            ),
            const Spacer(),
            16.hb,
            const Divider(
              thickness: 1,
            ),
            16.hb,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.0.w),
              child: AppFilledButton(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(
                    builder: (context) {
                      return const Chapter14Screen();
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
        ),
      ),
    );
  }
}
