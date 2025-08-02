import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/api_model_classes/quebec_information/culture/culture_quiz_detail_model.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

class QuizIntroPage extends StatelessWidget {

  static String route = "QuizIntroPage";

  const QuizIntroPage({
    required this.bgImage,
    required this.title,
    required this.description,
    required this.heading,
    required this.onTap,
    super.key,
  });

  final String heading;
  final String title;
  final String description;
  final String bgImage;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cultureQuizDetail = ModalRoute.of(context)?.settings.arguments as CultureQuizDetailModel?;
    return Scaffold(

      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Stack(
          children: [
            Container(
              height: 200.h,
              width: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(Images.homeHeaderBg),
                  fit: BoxFit.fill,
                ),
              ),
              child: Center(
                child: Text(
                  "Culture quiz",
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(top: 180.h),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(24.r),
                    topRight: Radius.circular(24.r),
                  ),
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          24.hb,
                          Text(
                            title,
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 16.sp,
                              color: AppColors.textLightBlackColor,
                            ),
                          ),
                          16.hb,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Column(
                                children: [
                                  Image.asset(
                                    Images.quizQuestionsPng,
                                    height: 56.r,
                                    width: 56.r,
                                  ),
                                  8.hb,
                                  Text(
                                    "${cultureQuizDetail?.data?.questions?.length ?? 0} Questions",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 12.sp,
                                      color: AppColors.textLightBlackColor
                                          .withOpacity(0.6),
                                    ),
                                  ),
                                ],
                              ),
                              Column(
                                children: [
                                  Image.asset(
                                    Images.quizBadgePng,
                                    height: 56.r,
                                    width: 56.r,
                                  ),
                                  8.hb,
                                  Text(
                                    "Badge",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 12.sp,
                                      color: AppColors.textLightBlackColor
                                          .withOpacity(0.6),
                                    ),
                                  ),
                                ],
                              ),
                              Column(
                                children: [
                                  Image.asset(
                                    Images.quizTimePng,
                                    height: 56.r,
                                    width: 56.r,
                                  ),
                                  8.hb,
                                  Text(
                                    "Completed in\n ${cultureQuizDetail?.data?.questions?.length ?? 0} minutes",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 12.sp,
                                      color: AppColors.textLightBlackColor
                                          .withOpacity(0.6),
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                          16.hb,
                          Text(
                            description,
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: AppColors.textLightBlackColor
                                  .withOpacity(0.8),
                              fontWeight: FontWeight.w400,
                              letterSpacing: 0.2.w,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    Divider(
                      color: Colors.black.withOpacity(0.1),
                    ),
                    8.hb,
                    Padding(
                      padding:  EdgeInsets.symmetric(horizontal: 16.0.w),
                      child: AppFilledButton(
                        height: 40.sp,
                        radius: 8,
                        textSize: 12,
                        onTap: onTap,
                        title: 'Start Play Now',
                      ),
                    ),
                    24.hb,
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}class LegalQuizIntroPage extends StatelessWidget {

  static String route = "LegalQuizIntroPage";

  const LegalQuizIntroPage({
    required this.bgImage,
    required this.title,
    required this.description,
    required this.heading,
    required this.onTap,
    super.key,
  });

  final String heading;
  final String title;
  final String description;
  final String bgImage;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cultureQuizDetail = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;;
    return Scaffold(

      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Stack(
          children: [
            Container(
              height: 200.h,
              width: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(Images.homeHeaderBg),
                  fit: BoxFit.fill,
                ),
              ),
              child: Center(
                child: Text(
                  "Culture quiz",
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(top: 180.h),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(24.r),
                    topRight: Radius.circular(24.r),
                  ),
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          24.hb,
                          Text(
                            title,
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 16.sp,
                              color: AppColors.textLightBlackColor,
                            ),
                          ),
                          16.hb,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Column(
                                children: [
                                  Image.asset(
                                    Images.quizQuestionsPng,
                                    height: 56.r,
                                    width: 56.r,
                                  ),
                                  8.hb,
                                  // Text(
                                  //   "${cultureQuizDetail?.data?.questions?.length ?? 0} Questions",
                                  //   style: TextStyle(
                                  //     fontWeight: FontWeight.w400,
                                  //     fontSize: 12.sp,
                                  //     color: AppColors.textLightBlackColor
                                  //         .withOpacity(0.6),
                                  //   ),
                                  // ),
                                ],
                              ),
                              Column(
                                children: [
                                  Image.asset(
                                    Images.quizBadgePng,
                                    height: 56.r,
                                    width: 56.r,
                                  ),
                                  8.hb,
                                  Text(
                                    "Badge",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 12.sp,
                                      color: AppColors.textLightBlackColor
                                          .withOpacity(0.6),
                                    ),
                                  ),
                                ],
                              ),
                              Column(
                                children: [
                                  Image.asset(
                                    Images.quizTimePng,
                                    height: 56.r,
                                    width: 56.r,
                                  ),
                                  8.hb,
                                  // Text(
                                  //   "Completed in\n ${cultureQuizDetail?.data?.questions?.length ?? 0} minutes",
                                  //   textAlign: TextAlign.center,
                                  //   style: TextStyle(
                                  //     fontWeight: FontWeight.w400,
                                  //     fontSize: 12.sp,
                                  //     color: AppColors.textLightBlackColor
                                  //         .withOpacity(0.6),
                                  //   ),
                                  // ),
                                ],
                              )
                            ],
                          ),
                          16.hb,
                          Text(
                            description,
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: AppColors.textLightBlackColor
                                  .withOpacity(0.8),
                              fontWeight: FontWeight.w400,
                              letterSpacing: 0.2.w,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    Divider(
                      color: Colors.black.withOpacity(0.1),
                    ),
                    8.hb,
                    Padding(
                      padding:  EdgeInsets.symmetric(horizontal: 16.0.w),
                      child: AppFilledButton(
                        height: 40.sp,
                        radius: 8,
                        textSize: 12,
                        onTap: onTap,
                        title: 'Start Play Now',
                      ),
                    ),
                    24.hb,
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
