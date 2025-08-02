import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/learning_french_language_%20test/learn_french_language/learn_french_language_screen.dart';
import 'package:ir_mobile_app/view/learning_french_language_%20test/test_french_language/test_french_language_screen.dart';
import 'package:ir_mobile_app/view/learning_french_language_%20test/widget/new_back_button_widget.dart';
import 'directory_translator/dictionary_translator_screen.dart';

class LearningFrenchLanguageTestScreen extends ConsumerStatefulWidget {
  const LearningFrenchLanguageTestScreen({super.key});

  static String route = "LearningFrenchLanguageTestScreen";

  @override
  ConsumerState<LearningFrenchLanguageTestScreen> createState() =>
      _LearningFrenchLanguageTestScreenState();
}

class _LearningFrenchLanguageTestScreenState
    extends ConsumerState<LearningFrenchLanguageTestScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              40.hb,
              NewBackButtonWidget(
                iconColor: AppColors.black,
              ),
              Center(
                  child: Image.asset(
                Images.handLogoImg,
                height: 32.h,
                width: 32.w,
              )),
              20.hb,
              Center(
                child: Text(
                  "Welcome to,Stride french \n learning and language",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.primaryColor,
                  ),
                ),
              ),
              40.hb,
              Expanded(
                child: ListView(
                  children: [
                    _buildMenuItem(
                      context,
                      "Learning french language",
                      Images.frenchCountryImage,
                      () {
                        Navigator.pushNamed(
                            context, LearnFrenchLanguageScreen.route);
                      }, // Replace with your asset
                    ),
                    _buildMenuItem(

                      context,
                      "Test French Language",
                      Images.testFrenchLanguageImage,
                      () {
                        Navigator.pushNamed(
                            context, TestFrenchLanguageScreen.route);
                      }, // Replace with your asset
                    ),
                    _buildMenuItem(
                      betaText: "Soon",
                      betaBgColor: AppColors.yellow,
                      context,
                      "My progress",
                      Images.myProgressImage,
                      () {}, // Replace with your asset
                    ),
                    _buildMenuItem(
                      betaText: "Soon",
                      betaBgColor: AppColors.yellow,
                      context,
                      "Pronunciation",
                      Images.pronunciationImage,
                      () {}, // Replace with your asset
                    ),
                    _buildMenuItem(
                      betaText: "Soon",
                      betaBgColor: AppColors.yellow,
                      context,
                      "Dictionary/Translator",
                      Images.testFrenchLogoImg,
                      () {
                        Navigator.pushNamed(
                            context, DictionaryTranslatorScreen.route);
                      }, // Replace with your asset
                    ),
                    20.hb,
                    Text(
                      "Explore Culture",
                      style: TextStyle(
                        fontSize: 18.sp,
                        color: AppColors.primaryColorTemp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),14.hb,
                    SizedBox(
                      height: 125.h, // Set a height to prevent overflow
                      child: PageView.builder(

                        itemCount: 5,
                        scrollDirection: Axis.horizontal, // Horizontal scroll
                        itemBuilder: (context, index) {
                          return Container(
                            width: 320.w,
                            padding: EdgeInsets.only(left: 14.sp),
                            decoration: BoxDecoration(
                              border: Border.all(color: const Color(0xFFACB5BB)),
                              borderRadius: BorderRadius.circular(16.0),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    39.hb,
                                    Text(
                                      "Let’s Practice French",
                                      style: TextStyle(
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.primaryColorTemp,
                                      ),
                                    ),
                                    14.hb,
                                    Row(
                                      children: [
                                        _buildAvatar(Images.fourLadiesImage),
                                      ],
                                    ),
                                  ],
                                ),

                                Image.asset(
                                  Images.learnFranchBgImage, // Replace with actual image
                                  width: 130.w,
                                  height: 100.h,
                                  fit: BoxFit.cover,
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),


                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  Widget _buildAvatar(String imagePath) {
    return Container(
      width: 125.w,
      height: 32.h,
      child: Image.asset(

        imagePath,
        fit: BoxFit.cover, // Ensures the image fills the space
      ),
    );
  }





  Widget _buildMenuItem(
    BuildContext context,
    String title,
    String iconPath,
    GestureTapCallback onTap, {
    String? betaText,
    Color? betaBgColor,
  }) {
    String displayText = betaText ?? "Beta";

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.0.h),
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            border:
                Border.all(color: const Color(0xFF0D1F51).withOpacity(0.15)),
            borderRadius: BorderRadius.circular(12.0.r),
            color: Colors.white,
          ),
          padding: EdgeInsets.symmetric(horizontal: 20.0.w, vertical: 15.0.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    iconPath,
                    width: 40.w,
                    height: 40.h,
                  ),
                  Container(
                    height: 27.h,
                    width: 48.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8.r),
                      color: betaBgColor ??
                          AppColors
                              .learningFrenchBg, // Default background color
                    ),
                    child: Center(
                      child: Text(
                        displayText,
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: displayText == "Beta"
                              ? AppColors.primaryColorTemp
                              : AppColors.white,
                          // Change text color based on content
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              5.hb,
              5.hb,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.introTextColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

}