import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/api_model_classes/quebec_information/legal/legal_quiz_detail_model.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_outlined_button.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/back_button_widget.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/custome_progressbar.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/learning_french_language_%20test/test_french_language/result_screen.dart';
import '../../../../../api_model_classes/quebec_information/culture/culture_quiz_detail_model.dart';
import '../../../../../providers/quiz_provider/quiz_provider.dart';

class QuizQuestionsPage extends ConsumerStatefulWidget {
  const QuizQuestionsPage({required this.questions, this.quizId, super.key});

  static String route = "QuizQuestionsPage";

  final List<Questions> questions;
  final String? quizId;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _QuizQuestionsPageState();
}

class _QuizQuestionsPageState extends ConsumerState<QuizQuestionsPage>
    with SingleTickerProviderStateMixin {
  late PageController _pageController;
  int _currentQuestionIndex = 0;
  int totalQuestions = 5;
  final int _totalTime = 60; // 1 minute
  int _remainingTime = 60;
  Timer? _timer;
  int _correctAnswersCount = 0; // Track the number of correct answers
  int? _selectedOptionIndex; // Track the selected option index

  bool _isLast = false;

  @override
  void initState() {
    super.initState();
    totalQuestions = widget.questions.length;
    _pageController = PageController();
    _startTimer();
  }

  void _startTimer() {
    _remainingTime = _totalTime;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_remainingTime > 0) {
          _remainingTime--;
        } else {
          _nextQuestion();
        }
      });
    });
  }

  Future<void> _nextQuestion() async {
    if (_timer != null) {
      _timer!.cancel();
    }

    if (_currentQuestionIndex == totalQuestions - 1) {
      setState(() {
        _isLast = true;
      });
    }

    // Move to the next question or show the quiz results
    if (_currentQuestionIndex < totalQuestions - 1) {
      setState(() {
        _currentQuestionIndex++;
        _selectedOptionIndex = null; // Reset selected option for next question
      });

      _startTimer(); // Start the timer for the next question
    } else {
      // Quiz is finished, show results
      double percentage =
          (_correctAnswersCount / totalQuestions) * 100;
// Show a loading indicator while submitting
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(
            child: CircularProgressIndicator()),
      );

      try {
        final args = CultureQuizSubmitArgs(
            widget.quizId!,
            totalQuestions.toString(),
            _correctAnswersCount.toString(),
            false);

        final result = await ref.watch(
            cultureResultSubmitProvider(args).future);

        // if (context.mounted) {
          Navigator.pop(context);
          Navigator.pushNamed(
            context,
            ResultScreen.route,
            arguments: {
              'percentage':percentage,
              'isLegal': false,
              'correctAnswers': int.parse(result!.data!.correctAnswers
                  .toString()),
              'totalQuestions': int.parse(
                  result.data!.totalQuestions.toString()),
              'result': result,
              // Pass the API result if needed
            },
          );
        // }
      } catch (error) {
        // if (context.mounted) {
          Navigator.pop(context);
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text("Error"),
              content:
              Text("Failed to submit quiz: $error"),
              actions: [
                TextButton(
                  onPressed: () =>
                      Navigator.of(context).pop(),
                  child: const Text("OK"),
                ),
              ],
            ),
          );
        // }
      }// Close the bottom sheet
    }
  }
  List<Map<String, dynamic>> selectedAnswers = [];
  // Check if the selected option is correct
  void _checkAnswer(int selectedIndex) {
    if (_selectedOptionIndex != null) return; // Prevent re-selection

    final currentQuestion = widget.questions[_currentQuestionIndex];
    final correctIndex = currentQuestion.options!.indexOf(
      currentQuestion.options!.firstWhere((element) => element.isCorrect == 1),
    ); // Get the correct answer index

    // Get IDs of selected option and question
    final selectedOptionId = currentQuestion.options![selectedIndex].id;
    final questionId = currentQuestion.id;

    setState(() {
      _selectedOptionIndex = selectedIndex;
      if (selectedIndex == correctIndex) {
        _correctAnswersCount++;
      }

      // Add the selected option and question ID to the list
      selectedAnswers.add({
        "questionId": questionId,
        "selectedOptionId": selectedOptionId,
      });

      print('selectedAnswers: $selectedAnswers');
    });
  }
  bool isSelectedOptionCorrect() {
    if (_selectedOptionIndex == null) return false;

    // Get the correct option
    final correctOptionIndex = widget.questions[_currentQuestionIndex]
        .options!
        .indexWhere((option) => option.isCorrect == 1);

    // Check if the selected option matches the correct option
    return _selectedOptionIndex == correctOptionIndex;
  }
  // Show the quiz results using a dialog
  void _showQuizResults() {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      isScrollControlled: true, // To support content exceeding the height
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min, // Adjust height based on content
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                        height: 24.h,
                        width: 24.w,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.grey)),
                        child: const Icon(Icons.close,
                            size: 16, color: Colors.grey)),
                  ),
                ],
              ),
              Image.asset(
                Images.questionMarkImg,
                height: 56.h,
                width: 56.w,
              ),
              16.hb,
              Text(
                'Are you sure with your answer ?',
                style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF2B2B2C)),
                textAlign: TextAlign.center,
              ),
              24.hb,
              Row(
                children: [
                  Expanded(
                      child: AppOutlinedButton(
                          height: 35.sp,
                          radius: 10.r,
                          onTap: () {
                            Navigator.of(context)
                                .pop(); // Close the bottom sheet
                          },
                          title: 'Not Yet')),
                  10.wb,
                  Expanded(
                      child: AppFilledButton(
                          height: 40.sp,
                          onTap: () async {

                          },
                          radius: 10.r,
                          title: 'Yes,Submit')),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  final List<String> optionLabels = ['A', 'B', 'C', 'D'];

  String _formatTime(int timeInSeconds) {
    final int minutes = timeInSeconds ~/ 60;
    final int seconds = timeInSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    _pageController.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: widget.questions.isEmpty
          ? Column(
              children: [
                MediaQuery.of(context).padding.top.hb,
                16.hb,
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const BackButtonWidget(),
                      Text(
                        "",
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.white,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      28.wb,
                    ],
                  ),
                ),
                28.hb,
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Container(
                    padding: EdgeInsets.all(16.0.w),
                    height: 152.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(24.r),
                    ),
                    child: Center(
                      child: Text(
                        "No Questions Available",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ),
                ),
                16.hb,
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: 245.w,
                      ),
                    ],
                  ),
                ),
                25.hb,
                24.hb,
              ],
            )
          : Column(
              children: [
                _selectedOptionIndex == null
                    ? Column(
                        children: [
                          MediaQuery.of(context).padding.top.hb,
                          16.hb,
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // const BackButtonWidget(),
                                Text(
                                  ' ${_currentQuestionIndex + 1}/$totalQuestions',
                                  style: TextStyle(
                                    fontSize: 24.sp,
                                    color: const Color(0xFF212121),
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  'Quiz',
                                  style: TextStyle(
                                    fontSize: 24.sp,
                                    color: const Color(0xFF212121),
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                28.wb,
                              ],
                            ),
                          ),
                          28.hb,
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 24.w),
                            child: SizedBox(
                              height: 10,
                              child: CustomProgressBar(
                                remainingTime: _remainingTime,
                                totalTime: _totalTime,
                              ),
                              // LinearProgressIndicator(
                              //   value: _remainingTime / _totalTime,
                              //   borderRadius: BorderRadius.circular(66.r),
                              //   minHeight: 8.h,
                              //   backgroundColor: const Color(0xFFEEEEEE),
                              //   valueColor:
                              //       AlwaysStoppedAnimation<Color>(Color(0xFF6949FF)),
                              // ),
                            ),
                          ),
                          28.hb,
                        ],
                      )
                    : isSelectedOptionCorrect()
                        ? Container(
                            height: 180.h,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                  image: AssetImage(Images.correctAnsBgImg),
                                  fit: BoxFit.cover),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Correct!',
                                  style: TextStyle(
                                    fontSize: 24.sp,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.white,
                                  ),
                                ),
                                8.hb,
                                Container(
                                  height: 54.h,
                                  width: 250.w,
                                  decoration: BoxDecoration(
                                    color: AppColors.white,
                                    borderRadius: BorderRadius.circular(30.r),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "+1 pt",
                                      style: TextStyle(
                                        fontSize: 18.sp,
                                        fontWeight: FontWeight.w700,
                                        color: const Color(0xFF12D18E),
                                      ),
                                    ),
                                  ),
                                )
                              ],
                            ),
                          )
                        : Container(
                            height: 180.h,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                  image: AssetImage(Images.incorrectAnsBgImg),
                                  fit: BoxFit.cover),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Incorrect!',
                                  style: TextStyle(
                                    fontSize: 24.sp,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.white,
                                  ),
                                ),
                                8.hb,
                                Container(
                                  height: 54.h,
                                  width: 250.w,
                                  decoration: BoxDecoration(
                                    color: AppColors.white,
                                    borderRadius: BorderRadius.circular(30.r),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "That was close",
                                      style: TextStyle(
                                        fontSize: 18.sp,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.red,
                                      ),
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 24.w),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12.r),
                    child: Image.asset(
                      Images.questionSampleImg,
                      height: 180.h,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                  child: Container(
                    padding: EdgeInsets.all(16.0.w),
                    // height: 152.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(24.r),
                    ),
                    child: Center(
                      child: Text(
                        widget.questions[_currentQuestionIndex].questionText!,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF212121),
                        ),
                      ),
                    ),
                  ),
                ),
                // 16.hb,
                // Padding(
                //   padding: EdgeInsets.symmetric(horizontal: 24.w),
                //   child: Row(
                //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //     children: [
                //       Text(
                //         'Time',
                //         style: TextStyle(
                //           fontSize: 12.sp,
                //           color: AppColors.white,
                //         ),
                //       ),
                //       SizedBox(
                //         width: 245.w,
                //         child: LinearProgressIndicator(
                //           value: _remainingTime / _totalTime,
                //           borderRadius: BorderRadius.circular(66.r),
                //           minHeight: 8.h,
                //           backgroundColor: Colors.grey[300],
                //           valueColor:
                //               AlwaysStoppedAnimation<Color>(Color(0xFF87CEEB)),
                //         ),
                //       ),
                //       Text(
                //         _formatTime(_remainingTime),
                //         style: TextStyle(
                //           fontSize: 12.sp,
                //           color: AppColors.white,
                //         ),
                //       ),
                //     ],
                //   ),
                // ),
                25.hb,
                // Expanded(
                //   child: ListView.builder(
                //     shrinkWrap: true,
                //     padding: EdgeInsets.symmetric(horizontal: 16.w),
                //     itemCount:
                //         widget.questions[_currentQuestionIndex].options!.length,
                //     itemBuilder: (context, index) {
                //       final correctIndex = widget
                //           .questions[_currentQuestionIndex].options!
                //           .indexOf(widget
                //               .questions[_currentQuestionIndex].options!
                //               .firstWhere((element) => element.isCorrect == 1));
                //       final isCorrect = index == correctIndex;
                //       final isSelected = index == _selectedOptionIndex;
                //
                //       Color containerColor;
                //       Color borderColor;
                //       if (isSelected) {
                //         containerColor = isCorrect
                //             ? const Color(0xFFBFFFF0)
                //             : const Color(0xFFFFCDCD);
                //         borderColor = isCorrect
                //             ? const Color(0xFF4BB39B)
                //             : const Color(0xFFE60105);
                //       } else if (isCorrect && _selectedOptionIndex != null) {
                //         containerColor = const Color(0xFFBFFFF0);
                //         borderColor = const Color(0xFF4BB39B);
                //       } else {
                //         containerColor = AppColors.white;
                //         borderColor = AppColors.white;
                //       }
                //       return Padding(
                //         padding: EdgeInsets.only(bottom: 14.h),
                //         child: Container(
                //           decoration: BoxDecoration(
                //             borderRadius: BorderRadius.circular(12.r),
                //             border: Border.all(color: borderColor),
                //             color: containerColor,
                //           ),
                //           child: ListTile(
                //             leading: Text(
                //               optionLabels[index],
                //               style: TextStyle(
                //                 fontSize: 14.sp,
                //                 fontWeight: FontWeight.w600,
                //                 color: AppColors.primaryColor,
                //               ),
                //             ),
                //             title: Text(
                //               widget.questions[_currentQuestionIndex]
                //                   .options![index].answerText!,
                //               style: TextStyle(
                //                 fontSize: 14.sp,
                //                 fontWeight: FontWeight.w600,
                //                 color: AppColors.primaryColor,
                //               ),
                //             ),
                //             onTap: () => _checkAnswer(index),
                //             trailing: Container(
                //               height: 22.r,
                //               width: 22.r,
                //               decoration: BoxDecoration(
                //                 borderRadius: BorderRadius.circular(100.r),
                //                 border: Border.all(
                //                   color: isSelected
                //                       ? borderColor
                //                       : AppColors.black,
                //                 ),
                //                 color:
                //                     isSelected ? borderColor : AppColors.white,
                //               ),
                //               child: Icon(
                //                 isSelected
                //                     ? isCorrect
                //                         ? Icons.check
                //                         : Icons.close
                //                     : Icons.circle_outlined,
                //                 size: 16.r,
                //                 color: AppColors.white,
                //               ),
                //             ),
                //           ),
                //         ),
                //       );
                //     },
                //   ),
                // ),
                Expanded(
                  child: GridView.builder(
                    shrinkWrap: true,
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2, // Set the number of columns
                      crossAxisSpacing: 10.w,
                      mainAxisSpacing: 10.h,
                      childAspectRatio: 1.2, // Adjust aspect ratio as needed
                    ),
                    itemCount:
                        widget.questions[_currentQuestionIndex].options!.length,
                    itemBuilder: (context, index) {
                      final correctIndex = widget
                          .questions[_currentQuestionIndex].options!
                          .indexOf(widget
                              .questions[_currentQuestionIndex].options!
                              .firstWhere((element) => element.isCorrect == 1));
                      final isCorrect = index == correctIndex;
                      final isSelected = index == _selectedOptionIndex;
                      Widget trailingIcon = const SizedBox();
                      Color containerColor;
                      Color borderColor;

                      if (_selectedOptionIndex != null) {
                        if (isSelected) {
                          // If the option is selected, check if it's correct or not
                          containerColor = isCorrect
                              ? const Color(0xFF12D18E) // Green for correct
                              : const Color(0xFFF75555); // Red for incorrect
                          borderColor = containerColor;
                          trailingIcon = isCorrect
                              ? Image.asset(Images.tickImg,
                                  height: 20.h, width: 20.w) // Correct icon
                              : Image.asset(Images.closeImg,
                                  height: 20.h, width: 20.w); // Incorrect icon
                        } else {
                          // If it's not selected, the wrong options should show the close icon, and correct option should show the tick icon
                          containerColor = isCorrect
                              ? const Color(0xFF12D18E) // Green for correct
                              : const Color(
                                  0xFFF75555); // Default color for other options
                          borderColor = AppColors.white;

                          trailingIcon = isCorrect
                              ? Image.asset(Images.tickImg,
                                  height: 20.h, width: 20.w) // Correct icon
                              : Image.asset(Images.closeImg,
                                  height: 20.h, width: 20.w); // Incorrect icon
                        }
                      } else {
                        // Default color when no option is selected
                        containerColor = index == 0
                            ? const Color(0xFF3779FF)
                            : index == 1
                                ? const Color(0xFFF75555)
                                : index == 2
                                    ? const Color(0xFFFF981F)
                                    : const Color(0xFF12D18E);
                        borderColor = AppColors.white;
                        trailingIcon =
                            const SizedBox(); // No icon when no option is selected
                      }

                      return InkWell(
                        onTap: () => _checkAnswer(index),
                        child: Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12.r),
                              // border: Border.all(color: borderColor),
                              color: containerColor,
                              boxShadow: const [
                                BoxShadow(
                                  color: Colors.black,
                                  offset: Offset(0, 6),
                                ),
                              ]),
                          child: Stack(
                            children: [
                              Center(
                                child: Text(
                                  widget.questions[_currentQuestionIndex]
                                      .options![index].answerText!,
                                  style: TextStyle(
                                    fontSize: 18.sp,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.white,
                                  ),
                                ),
                              ),
                              Positioned(
                                  right: 10.w, top: 10.h, child: trailingIcon)
                            ],
                            // Icon(
                            //   isSelected
                            //       ? isCorrect
                            //       ? Icons.check
                            //       : Icons.close
                            //       : Icons.abc,
                            //   size: 16.r,
                            //   color: AppColors.white,
                            // ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                if (!_isLast)
                  // Padding(
                  //   padding: EdgeInsets.symmetric(horizontal: 16.w),
                  //   child: Row(
                  //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //     children: [
                  //       // AppOutlinedButton(
                  //       //   onTap: () {},
                  //       //   title: 'Back',
                  //       //   width: 164,
                  //       //   color: Color(0xFF87CEEB),
                  //       //   height: 32,
                  //       //   textSize: 12,
                  //       // ),
                  //       Expanded(
                  //         child: AppFilledButton(
                  //           // width: 164,
                  //           height: 40.sp,
                  //           radius: 8.r,
                  //           color: Color(0xFF87CEEB),
                  //           textSize: 12.sp,
                  //           onTap: () {
                  //             _nextQuestion();
                  //           },
                  //           title: 'Next',
                  //         ),
                  //       ),
                  //     ],
                  //   ),
                  // )
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                            child: _selectedOptionIndex != null
                                ? AppFilledButton(
                                    height: 55.h,
                                    radius: 30,
                                    textSize: 12,
                                    color: const Color(0xFF6949FF),
                                    boxShadow: const [
                                      BoxShadow(
                                        color: Color(0xFF543ACC),
                                        offset: Offset(0, 6),
                                      ),
                                    ],
                                    onTap: () {
                                      _nextQuestion();
                                    },
                                    title: 'Next',
                                  )
                                : const SizedBox()),
                      ],
                    ),
                  )
                else
                  // Padding(
                  //   padding: EdgeInsets.symmetric(horizontal: 10.0.w),
                  //   child: AppFilledButton(
                  //     // width: 355,
                  //     height: 40.sp,
                  //     radius: 8,
                  //     textSize: 12,
                  //     color: Color(0xFF87CEEB),
                  //     onTap: () {
                  //       _nextQuestion();
                  //     },
                  //     title: 'Next',
                  //   ),
                  // ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10.0.w),
                    child: AppFilledButton(
                      height: 55.h,
                      radius: 30,
                      textSize: 12,
                      color: const Color(0xFF6949FF),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0xFF543ACC),
                          offset: Offset(0, 6),
                        ),
                      ],
                      onTap: () {
                        _nextQuestion();
                      },
                      title: 'Next',
                    ),
                  ),

                24.hb,
              ],
            ),
    );
  }
}