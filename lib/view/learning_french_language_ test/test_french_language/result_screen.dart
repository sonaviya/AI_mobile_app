import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import '../../../component_library/assets_names/images_names.dart';
import '../../quebec_information/views/culture/quiz/quebec_culture_quiz.dart';
import '../../quebec_information/views/legal_aspect/quiz/legal_aspect_quiz.dart';

class ResultScreen extends ConsumerStatefulWidget {
  const ResultScreen({
    super.key,
  });

  static String route = "ResultScreen";

  @override
  ConsumerState<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends ConsumerState<ResultScreen> {
  @override
  Widget build(BuildContext context) {
    final arguments =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    final int correctAnswers = arguments["correctAnswers"];
    final int totalQuestions = arguments["totalQuestions"];
    final bool isLegal = arguments["isLegal"];
    final double percentage = arguments["percentage"];
    return WillPopScope(
      onWillPop: () async {
        isLegal == true
            ? Navigator.pushNamedAndRemoveUntil(
                context,
                LegalAspectQuiz.route,
                (route) => false,
              )
            : Navigator.pushNamedAndRemoveUntil(
                context,
                QuebecCultureQuiz.route,
                (route) => false,
              );

        return false;
      },
      child: Scaffold(
        backgroundColor: const Color(0xFF0D1F51),
        body: SafeArea(
            child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              margin: EdgeInsets.symmetric(horizontal: 24.w),
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFFFFFFF).withOpacity(0.1),
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Column(
                children: [
                  SizedBox(
                    height: 20.h,
                  ),
                  CircularPercentIndicator(
                    radius: 60.0,
                    lineWidth: 12.0,
                    percent: correctAnswers / totalQuestions,
                    progressColor: const Color(0xFF5E60CE),
                    // Purple color
                    backgroundColor: const Color(0xFFDEE2E6),
                    // Light gray
                    center: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "$correctAnswers/$totalQuestions",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Text(
                          "You score!",
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  Container(
                      height: 250.h,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(24.w),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              children: [
                                if (percentage >= 70)
                                  Column(
                                    children: [
                                      InkWell(
                                        onTap: () {},
                                        child: Image.asset(
                                          Images.trophy1Img,
                                          height: 56.h,
                                          width: 56.w,
                                        ),
                                      ),
                                      16.hb,
                                      RichText(
                                          text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: "You Get",
                                            style: TextStyle(
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w600,
                                              color: const Color(0xFF0D1F51),
                                            ),
                                          ),
                                          TextSpan(
                                            text: '"Initiated To Brown Sauce"',
                                            style: TextStyle(
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w600,
                                              color: const Color(0xFFFFBD59),
                                            ),
                                          ),
                                        ],
                                      )),
                                    ],
                                  ),
                                24.hb,
                                Text(
                                  "Congratulations, you’ve completed\n this Quiz",
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                    color: const Color(0xFF0D1F51),
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                            AppFilledButton(
                                height: 40.h,
                                textColor: AppColors.white,
                                radius: 8.r,
                                color: const Color(0xFF0D1F51),
                                // Dark blue
                                textSize: 12.sp,
                                onTap: () {
                                  isLegal == true
                                      ? Navigator.pushNamedAndRemoveUntil(
                                          context,
                                          LegalAspectQuiz.route,
                                          (route) => false,
                                        )
                                      : Navigator.pushNamedAndRemoveUntil(
                                          context,
                                          QuebecCultureQuiz.route,
                                          (route) => false,
                                        );
                                },
                                title: "Back")
                          ],
                        ),
                      )),
                ],
              ),
            ),
          ],
        )),
      ),
    );
  }
}
