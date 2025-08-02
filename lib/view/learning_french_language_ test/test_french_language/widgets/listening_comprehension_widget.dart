import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/learning_french_language_%20test/test_french_language/result_screen.dart';
import 'package:ir_mobile_app/view/learning_french_language_%20test/widget/new_back_button_widget.dart';
import '../../../../component_library/assets_names/images_names.dart';
import '../../../../component_library/colors/app_colors.dart';
import '../../../../models/quiz/quiz_model.dart';
import '../../../../providers/quiz_provider/quiz_provider.dart';

class ListeningComprehensionWidget extends ConsumerWidget {
  const ListeningComprehensionWidget({super.key});

  static String route = "ListeningComprehensionScreen";

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final quizState = ref.watch(quizProvider);
    final quizNotifier = ref.read(quizProvider.notifier);
    final questions = quizNotifier.questions;

    return Scaffold(
      backgroundColor: AppColors.jobHoursText,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16.0.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const NewBackButtonWidget(),
                  Text(
                    "${quizState.currentQuestionIndex + 1}/${questions.length}",
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.white,
                    ),
                  ),
                  SizedBox(
                    height: 10.h,
                    width: 10.w,
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              ClipRRect(
                borderRadius: BorderRadius.circular(16.0.r),
                child: Container(
                  height: 160.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    image: DecorationImage(
                      image: AssetImage(Images.sample2Img),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 40.w),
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
                                      overlayRadius: 0.0),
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
                                  color: Colors.white,
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      ),
                      10.hb,
                    ],
                  ),
                ),
              ),
              20.hb,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Time", // Current time
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  12.wb,
                  Expanded(
                    child: SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        trackHeight: 14.h,
                        thumbShape: const RoundSliderThumbShape(
                            enabledThumbRadius: 0.0),
                        overlayShape:
                            const RoundSliderOverlayShape(overlayRadius: 0.0),
                      ),
                      child: Slider(
                        value: 0.2,
                        onChanged: (value) {},
                        activeColor: const Color(0xFFEAA400),
                        inactiveColor: AppColors.white,
                      ),
                    ),
                  ),
                  12.wb,
                  Text(
                    "03:00", // Total duration
                    style: TextStyle(
                      color: const Color(0xFFE86306),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              25.hb,
              // Question
              Text(
                questions[quizState.currentQuestionIndex]["question"],
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 35.h),
              Expanded(
                child: ListView.builder(
                  itemCount: questions[quizState.currentQuestionIndex]
                          ["options"]
                      .length,
                  itemBuilder: (context, index) {
                    return _buildOption(
                      context,
                      ref,
                      index,
                      quizState,
                      questions[quizState.currentQuestionIndex]["options"]
                          [index],
                    );
                  },
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.0.w),
                child: AppFilledButton(
                  onTap: () {
                    if (quizState.selectedOption == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text("Please select an option!")),
                      );
                      return;
                    }

                    if (!quizState.showCorrectAnswer) {
                      quizNotifier.revealAnswer();
                    } else {
                      if (quizState.currentQuestionIndex <
                          questions.length - 1) {
                        quizNotifier.nextQuestion();
                      } else {
                        Navigator.pushNamed(
                          context,
                          ResultScreen.route,
                          arguments: {
                            "correctAnswers": quizState.correctAnswersCount,
                            "totalQuestions": questions.length,
                          },
                        );
                      }
                    }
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
                  title: quizState.currentQuestionIndex < questions.length - 1
                      ? (quizState.showCorrectAnswer ? "Next" : "Check Answer")
                      : (quizState.showCorrectAnswer
                          ? "Finish"
                          : "Check Answer"),
                  height: 53.h,
                  radius: 100.r,
                  textSize: 14.sp,
                  textColor: AppColors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
Widget _buildOption(BuildContext context, WidgetRef ref, int index,
    QuizModel quizModel, String text) {
  final quizNotifier = ref.read(quizProvider.notifier);
  final isCorrect = index == quizNotifier.questions[quizModel.currentQuestionIndex]["correctAnswer"];
  final isWrong = quizModel.selectedOption == index && !isCorrect;
  final isSelected = quizModel.selectedOption == index;

  return GestureDetector(
    onTap: () {
      quizNotifier.selectOption(index);
    },
    child: Container(
      height: 60.h,
      margin: EdgeInsets.symmetric(vertical: 8.0.h),
      padding: EdgeInsets.only(left: 16.w, right: 16.w),
      decoration: BoxDecoration(
        color: quizModel.showCorrectAnswer
            ? (isCorrect ? AppColors.white : AppColors.white)
            : (isSelected ? AppColors.primaryColor : AppColors.white),
        border: Border.all(
          color: AppColors.white,
          width: 1.w,
        ),
        gradient: quizModel.showCorrectAnswer
            ? (isCorrect
            ? const LinearGradient(
          colors: [Color(0xFF407BFF), Color(0xFF001E75)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        )
            : (isWrong
            ? const LinearGradient(
          colors: [Color(0xFFFFCCCC), Color(0xFFFF0000)],
          // Gradient from left to right
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        )
            : null))
            : null,
        borderRadius: BorderRadius.circular(8.0.r),
      ),
      child: Row(
        children: [
          Expanded(
            child: Row(
              children: [
                Container(
                  height: 32.h,
                  width: 32.h,
                  decoration: BoxDecoration(
                    color: quizModel.showCorrectAnswer
                        ? (isCorrect ? AppColors.white : AppColors.primaryColor) // Correct -> white, others -> blue
                        : (isSelected ? AppColors.white : AppColors.primaryColor),
                    borderRadius: BorderRadius.circular(100.r),
                  ),
                  child: Center(
                    child: Text(
                      String.fromCharCode(65 + index),
                      style: TextStyle(
                        color: quizModel.showCorrectAnswer
                            ? (isCorrect ? AppColors.primaryColor : AppColors.white) // Correct -> blue text, others -> white text
                            : (isSelected ? AppColors.primaryColor : AppColors.white),
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                8.wb,
                // Option Text
                Text(
                  text,
                  style: TextStyle(
                    color: quizModel.showCorrectAnswer
                        ? (isCorrect ? AppColors.white : AppColors.primaryColorTemp)
                        : (isSelected ? AppColors.white : AppColors.primaryColorTemp),
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          //
          if (quizModel.showCorrectAnswer && isCorrect)
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.white,
              ),
              child: CircleAvatar(
                radius: 11.r,
                backgroundColor: AppColors.primaryColor,
                child: Icon(Icons.check, color: Colors.white, size: 12.w),
              ),
            )
          else if (quizModel.selectedOption == index && quizModel.showCorrectAnswer)
            CircleAvatar(
              radius: 9.r,
              backgroundColor: isWrong ? Colors.red : Colors.blue,
              child: Icon(
                isWrong ? Icons.close : Icons.check,
                color: Colors.white,
                size: 12.w,
              ),
            )
          else if (quizModel.selectedOption == index && !quizModel.showCorrectAnswer)
              CircleAvatar(
                radius: 9.r,
                backgroundColor: Colors.black,
                child: Icon(Icons.check, color: Colors.white, size: 12.w),
              ),
        ],
      ),
    ),
  );
}
