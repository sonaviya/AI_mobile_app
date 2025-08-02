import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/learning_french_language_%20test/widget/new_back_button_widget.dart';


import '../../../component_library/colors/app_colors.dart';
import 'chapter_1_2_screen.dart';

class Chapter1Screen extends ConsumerStatefulWidget {
  const Chapter1Screen({super.key});

  static String route = "Chapter1Screen";

  @override
  ConsumerState<Chapter1Screen> createState() => _Chapter1ScreenState();
}

class _Chapter1ScreenState extends ConsumerState<Chapter1Screen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.jobHoursText,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding:
                  EdgeInsets.symmetric(horizontal: 16.0.w, ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  NewBackButtonWidget(
                  ),
                  Text(
                    "Look, something new!",
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.white,
                    ),
                  ),

 Container(
  height: 40.h,
  width: 40.w,
),
                ],
              ),
            ),
            Text("1/12",
                style:
                TextStyle(color: AppColors.white, fontSize: 16.sp,fontWeight: FontWeight.w500)),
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
                            8.wb,
                            Expanded(
                              child: SliderTheme(
                                data: SliderTheme.of(context).copyWith(
                                  thumbShape: RoundSliderThumbShape(enabledThumbRadius: 0.0), // Removes round thumb
                                  overlayShape: RoundSliderOverlayShape(overlayRadius: 0.0), // Removes overlay effect
                                ),
                                child: Slider(
                                  value: 0.3,
                                  onChanged: (value) {},
                                  activeColor: AppColors.white,
                                  inactiveColor: Colors.grey,
                                ),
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
              "Bonjour",
              style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.white),
            ),
            8.hb,
            Text(
              "hello",
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
                color: AppColors.white,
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
                      return const Chapter12Screen();
                    },
                  ));
                },
                boxShadow: [
                  BoxShadow(
                    color: Colors.white.withOpacity(0.5), // White shadow
                    blurRadius: 10,
                    offset: Offset(-2, -2), // Adjust for a subtle glow effect
                  ),
                  BoxShadow(
                    color: Color(0xFF001E75).withOpacity(0.5), // Dark blue shadow
                    blurRadius: 10,
                    offset: Offset(2, 5), // Adjust to create depth
                  ),
                  BoxShadow(
                    color: Colors.white.withOpacity(0.5), // White shadow
                    blurRadius: 10,
                    offset: Offset(2, 2), // Adjust for a subtle glow effect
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
}
