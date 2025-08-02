import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/learning_french_language_%20test/learn_french_language/widgets/chapter_1_2_widget.dart';
import '../../../component_library/assets_names/images_names.dart';
import '../../../component_library/colors/app_colors.dart';
import '../../../component_library/custom_widgets/app_filled_button.dart';
import '../widget/new_back_button_widget.dart';

class Chapter12Screen extends ConsumerStatefulWidget {
  const Chapter12Screen({super.key});

  static String route = "Chapter12Screen";

  @override
  ConsumerState<Chapter12Screen> createState() => _Chapter12ScreenState();
}

class _Chapter12ScreenState extends ConsumerState<Chapter12Screen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.jobHoursText,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 16.0.w,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const NewBackButtonWidget(),
                  Text(
                    "Look, something new!",
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.white,
                    ),
                  ),
                  SizedBox(
                    height: 40.h,
                    width: 40.w,
                  ),
                ],
              ),
            ),
            Text("1/12",
                style: TextStyle(
                    color: AppColors.white,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500)),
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
                        height: 240.h,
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
                            8.wb,
                            Expanded(
                              child: SliderTheme(
                                data: SliderTheme.of(context).copyWith(
                                  thumbShape: const RoundSliderThumbShape(
                                      enabledThumbRadius: 0.0),
                                  overlayShape: const RoundSliderOverlayShape(
                                      overlayRadius:
                                          0.0),
                                ),
                                child: Slider(
                                  value: 0.3,
                                  onChanged: (value) {},
                                  activeColor: AppColors.white,
                                  inactiveColor: Colors.grey,
                                ),
                              ),
                            ),
                            8.wb,
                            Text(
                              "1x",
                              style: TextStyle(
                                  color: AppColors.white,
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
            Image.asset(
              Images.imageImg,
              height: 15.h,
              width: 90.w,
            ),
            32.hb,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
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
                            return const Chapter12Widget();
                          },
                        );
                      },
                      child: AppFilledButton(
                        onTap: () {},
                        title: 'Bonjour',
                        height: 48.h,
                        width: 160.w,
                        radius: 12.r,
                        textSize: 16.sp,
                        color: Colors.transparent,
                        textColor: AppColors.white,
                        border: Border.all(
                          color: AppColors.white,
                          width: 1.w,
                        ),
                      )),
                  12.wb,
                  AppFilledButton(
                    onTap: () {},
                    title: 'Bonjour',
                    height: 48.h,
                    width: 160.w,
                    radius: 12.r,
                    textSize: 16.sp,
                    color: Colors.transparent,
                    textColor: AppColors.white,
                    border: Border.all(
                      color: AppColors.white,
                      width: 1.w,
                    ),
                  )
                ],
              ),
            ),
            const Spacer(),
            16.hb,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.0.w),
              child: AppFilledButton(
                onTap: () {
                  CompleteLessonBottomScreenWidget(context);
                },
                boxShadow: [
                  BoxShadow(
                    color: Colors.white.withOpacity(0.5), // White shadow
                    blurRadius: 10,
                    offset: const Offset(-2, -2),
                  ),
                  BoxShadow(
                    color: const Color(0xFF001E75).withOpacity(0.5),
                    // Dark blue shadow
                    blurRadius: 10,
                    offset: const Offset(2, 5),
                  ),
                  BoxShadow(
                    color: Colors.white.withOpacity(0.5), // White shadow
                    blurRadius: 10,
                    offset: const Offset(2, 2),
                  ),
                ],
                color: AppColors.primaryColor,
                title: "Continue",
                height: 53.h,
                radius: 100.r,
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

  void CompleteLessonBottomScreenWidget(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      // Allow full height control
      backgroundColor: Colors.transparent,
      // Transparent background
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding:
              EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                /// **Close Button (Top Right)**
                Align(
                  alignment: Alignment.topRight,
                  child: InkWell(
                    onTap: () => Navigator.pop(context),
                    child: Image.asset(Images.jobCancel, height: 30.h, width: 30.w),
                  ),
                ),

                /// **Success Icon**
                SizedBox(height: 10.h),
               Image.asset(Images.goodJob, height: 80.h, width: 80.w),
                /// **Title**
                SizedBox(height: 10.h),
                Text(
                  "Good job",
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.introTextColor,
                  ),
                ),

                /// **Pronunciation Box**
                SizedBox(height: 16.h),
                Container(
                  padding: EdgeInsets.all(12.r),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.volume_up, size: 20.w),
                      SizedBox(width: 8.w),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Bonjour",
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primaryColorTemp,
                            ),
                          ),5.hb,
                          Text(
                            "Hello! / Good Day!",
                            style: TextStyle(
                                fontSize: 12.sp,
                                color: AppColors.primaryColorTemp,
                                fontWeight: FontWeight.w400),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                /// **Description Text**
                SizedBox(height: 16.h),
                Text.rich(
                  TextSpan(
                    style: TextStyle(fontSize: 12.sp, color: Colors.black),
                    children: const [
                      TextSpan(
                          text: 'We slightly pronounce the “r” at the end of '),
                      TextSpan(
                        text: '“bonjour”', // Bold text
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      TextSpan(text: ' (hello).'),
                    ],
                  ),
                  textAlign: TextAlign.start,
                ),

                /// **Continue Button**
                SizedBox(height: 20.h),

                SizedBox(height: 10.h),
                AppFilledButton(
                  onTap: () {},
                  title: 'Continue',
                  height: 48.h,
                  radius: 100.r,
                  textSize: 16.sp,
                  textColor: AppColors.white,
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
