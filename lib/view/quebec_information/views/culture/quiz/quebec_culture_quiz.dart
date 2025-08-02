import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/quebec_information/views/culture/quiz/quebec_culture_quiz_intro.dart';
import 'package:ir_mobile_app/view/quebec_information/views/quiz/quebec_quiz_home.dart';
import 'package:ir_mobile_app/view/quebec_information/views/quiz/widgets/quiz_tile.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../../component_library/colors/app_colors.dart';
import '../../../../../providers/quiz_provider/quiz_provider.dart';

class QuebecCultureQuiz extends ConsumerWidget {
  const QuebecCultureQuiz({super.key});

  static String route = "QuebecCultureQuiz";

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cultureQuiz = ref.watch(cultureQuizProvider);
    return QuebecQuizHome(
      child: cultureQuiz.when(
        data: (quiz) {
          if (quiz == null || quiz.data!.isEmpty) {
            return const Center(
              child: Text("No quizzes available at the moment."),
            );
          }
          return ListView.builder(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            itemCount: quiz.data!.length,
            itemBuilder: (context, index) {
              final quizItem = quiz.data![index];
              return QuizTile(
                isNetworkImage: true,
                title: quizItem.title ?? 'Quiz Title',
                imagePath: quizItem.imagePath ?? "",
                // Provide a default image
                description:
                    quizItem.description ?? "No description available.",
                onTap: () async {
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (context) =>
                        const Center(child: CircularProgressIndicator()),
                  );
                  try {
                    // Fetch the quiz detail using the provider
                    final cultureQuizDetail = await ref
                        .read(cultureDetailQuizProvider(quizItem.id!).future);
                    if (context.mounted) {
                      // Dismiss the loading indicator
                      Navigator.of(context).pop();
                      // Navigate to the QuebecCultureQuizIntro page with the fetched data
                      Navigator.pushNamed(
                        context,
                        arguments: cultureQuizDetail,
                        QuebecCultureQuizIntro.route,
                      );
                    }
                  } catch (error) {
                    // Dismiss the loading indicator in case of an error
                    if (context.mounted) {
                      Navigator.of(context).pop();
                      // Show an error message
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text("Error"),
                          content: Text("Failed to load quiz details: $error"),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.of(context).pop(),
                              child: const Text("OK"),
                            ),
                          ],
                        ),
                      );
                    }
                  }
                },
              );
            },
          );
        },
        loading: () => Shimmer.fromColors(
          baseColor: Colors.grey.shade100,
          highlightColor: Colors.grey.shade300,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: 10,
            itemBuilder: (context, index) {
              return Column(
                children: [
                  Padding(
                    padding: EdgeInsets.all(8.0.w),
                    child: Row(
                      children: [
                        Container(
                          height: 70.h,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.darkGrey,
                          ),
                          width: 70.h,
                        ),
                        10.wb,
                        Expanded(
                          child: Container(
                            height: 70.h,
                            decoration: BoxDecoration(
                                color: AppColors.darkGrey,
                                borderRadius: BorderRadius.circular(10.r)),
                            width: double.infinity,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
        error: (error, stackTrace) => Center(
          child: Text("An error occurred: ${error.toString()}"),
        ),
      ),
    );
  }
}
