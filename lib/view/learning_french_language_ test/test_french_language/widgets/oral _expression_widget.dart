import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/learning_french_language_%20test/test_french_language/result_screen.dart';
import 'package:ir_mobile_app/view/learning_french_language_%20test/test_french_language/widgets/recording_submit_widget.dart';
import '../../../../component_library/assets_names/images_names.dart';
import '../../../../component_library/colors/app_colors.dart';
import '../../../../models/quiz/quiz_model.dart';
import '../../../../providers/quiz_provider/quiz_provider.dart';

class OralExpressionWidget extends ConsumerWidget {
  const OralExpressionWidget({super.key});

  static String route = "OralExpressionWidget";

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final quizState1 = ref.watch(quizProvider1);
    final quizNotifier1 = ref.read(quizProvider1.notifier);
    final questions1 = quizNotifier1.questions1;

    return Scaffold(
        backgroundColor: AppColors.white,
        body: SafeArea(
      child: Padding(
        padding: EdgeInsets.all(16.0.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              color: AppColors.white,
              alignment: Alignment.center,
              height: 60.h,
              child: Center(
                child: Text(
                  "Questions ${quizState1.currentQuestionIndex + 1}/${questions1.length}",
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            SizedBox(height: 16.h),

            20.hb,
            // Question
            Text(
              questions1[quizState1.currentQuestionIndex]["question"],
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 16.h),

            InkWell(
              onTap: () {},
              child: Container(
                height: 50.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: Colors.black),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      Images.recoderImg,
                      height: 32.h,
                      width: 32.w,
                    ),
                    Text(
                      "Tap to talk",
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF0D1F51),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Time", // Current time
                    style: TextStyle(
                      color: Color(0xFF0D1F51),
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  Expanded(
                    child: SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                          trackHeight: 8.h,
                          thumbColor: Colors.transparent,
                          thumbShape:
                              RoundSliderThumbShape(enabledThumbRadius: 5.r)),
                      child: Slider(
                          value: 0.3,
                          // Set the current playback position (0.0 - 1.0)
                          onChanged: (value) {
                            // Add logic to update time or seek
                          },
                          activeColor: const Color(0xFF0D1F51),
                          inactiveColor: const Color(0xFFE5E8F1)),
                    ),
                  ),
                  Text(
                    "03:00", // Total duration
                    style: TextStyle(
                      color: const Color(0xFF0D1F51),
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
            // Expanded(
            //   child: ListView.builder(
            //     itemCount:
            //     questions1[quizState1.currentQuestionIndex]["options"].length,
            //     itemBuilder: (context, index) {
            //       return _buildOption(
            //         context,
            //         ref,
            //         index,
            //         quizState1,
            //         questions1[quizState1.currentQuestionIndex]["options"][index],
            //       );
            //     },
            //   ),
            // ),
            const Spacer(),
            AppFilledButton(
                height: 40.h,
                textSize: 12.sp,
                radius: 8.r,
                color: const Color(0xFF0D1F51),
                textColor: AppColors.white,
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
                      return const RecordingSubmitWidget();
                    },
                  );
                },
                title: "Next")
          ],
        ),
      ),
    ));
  }

// Widget _buildOption(BuildContext context, WidgetRef ref, int index,
//     QuizModel1 quizModel1, String text) {
//   final quizNotifier1 = ref.read(quizProvider1.notifier);
//   final isCorrect = index ==
//       quizNotifier1.questions1[quizModel1.currentQuestionIndex]["correctAnswer"];
//   final isWrong = quizModel1.selectedOption == index && !isCorrect;
//
//   return GestureDetector(
//     onTap: () {
//       ref.read(quizProvider1.notifier).selectOption(index);
//     },
//     child: Container(
//       margin: EdgeInsets.symmetric(vertical: 8.0.h),
//       padding: EdgeInsets.all(16.w),
//       decoration: BoxDecoration(
//         color: quizModel1.showCorrectAnswer
//             ? (isCorrect
//             ? const Color(0xFF4BB39B).withOpacity(0.15)
//             : (isWrong
//             ? const Color(0xFFFFCDCD)
//             : AppColors.white.withOpacity(0.15)))
//             : (quizModel1.selectedOption == index
//             ? AppColors.white.withOpacity(0.15)
//             : AppColors.white.withOpacity(0.15)),
//         border: Border.all(
//           color: quizModel1.showCorrectAnswer
//               ? (isCorrect
//               ? Colors.green
//               : (isWrong
//               ? const Color(0xFFE60105).withOpacity(0.15)
//               : AppColors.black.withOpacity(0.15)))
//               : (quizModel1.selectedOption == index
//               ? AppColors.black
//               : AppColors.black.withOpacity(0.15)),
//           width: 2.0,
//         ),
//         borderRadius: BorderRadius.circular(8.0.r),
//       ),
//       child: Row(
//         children: [
//           Expanded(
//               child: Row(
//                 children: [
//                   Text(
//                     String.fromCharCode(65 + index),
//                     style: TextStyle(
//                         color: const Color(0xFF0D1F51),
//                         fontSize: 14.sp,
//                         fontWeight: FontWeight.w600),
//                   ),
//                   8.wb,
//                   Text(
//                     text,
//                     style: TextStyle(
//                         color: const Color(0xFF0D1F51),
//                         fontSize: 14.sp,
//                         fontWeight: FontWeight.w600),
//                   ),
//                 ],
//               )),
//           if (quizModel1.showCorrectAnswer && isCorrect)
//             CircleAvatar(
//               radius: 9.r,
//               backgroundColor: const Color(0xFF4BB39B),
//               child: Icon(Icons.check, color: Colors.white, size: 12.w),
//             )
//           else if (quizModel1.selectedOption == index &&
//               quizModel1.showCorrectAnswer)
//             CircleAvatar(
//               radius: 9.r,
//               backgroundColor: isWrong ? Colors.red : Colors.blue,
//               child: Icon(
//                 isWrong ? Icons.close : Icons.check,
//                 color: Colors.white,
//                 size: 12.w,
//               ),
//             )
//           else if (quizModel1.selectedOption == index &&
//                 !quizModel1.showCorrectAnswer)
//               CircleAvatar(
//                 radius: 9.r,
//                 backgroundColor: Colors.black,
//                 child: Icon(Icons.check, color: Colors.white, size: 12.w),
//               ),
//         ],
//       ),
//     ),
//   );
// }
}
