import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/providers/quiz_provider/quiz_provider.dart';
import 'package:ir_mobile_app/view/quebec_information/views/legal_aspect/quiz/legal_aspect_quiz_intro.dart';
import 'package:ir_mobile_app/view/quebec_information/views/quiz/quebec_quiz_home.dart';
import 'package:ir_mobile_app/view/quebec_information/views/quiz/widgets/quiz_tile.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../../component_library/colors/app_colors.dart';

class LegalAspectQuiz extends ConsumerWidget {
  const LegalAspectQuiz({super.key});

  static String route = "LegalAspectQuiz";

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final legalQuiz = ref.watch(legalAidQuizProvider);
    return QuebecQuizHome(
      child: legalQuiz.when(
        data: (quiz) {
          if (quiz == null || quiz.data!.isEmpty) {
            return const Center(
              child: Text("No quizzes available at the moment."),
            );
          }
          return ListView.builder(
            shrinkWrap: true,
            itemCount: quiz.data![0].legalAspectQuiz!.length,
            itemBuilder: (context, index) {
              final quizItem = quiz.data![0].legalAspectQuiz![index];
              return Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0.h),
                child: QuizTile(
                  isNetworkImage: true,
                  title: quizItem.title ?? 'Quiz Title',
                  imagePath: quizItem.featuredImage ?? "",
                  // Provide a default image
                  description:
                      quizItem.description ?? "No description available.",
                  onTap: () async {
                    _handleQuizTap(context, ref, quizItem.id, quizItem.title,
                        quizItem.description, quizItem.featuredImage);
                  },
                ),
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

  Future<void> _handleQuizTap(
    BuildContext context,
    WidgetRef ref,
    int? quizId,
    String? title,
    String? description,
    String? featuredImage,
  ) async {
    if (quizId == null) return;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );

    try {
      final legalQuizDetail =
          await ref.read(legalDetailQuizProvider(quizId).future);
      if (context.mounted) {
        Navigator.of(context).pop();

        Navigator.pushNamed(
          context,
          arguments: {
            'arg1': legalQuizDetail,
            'arg2': title,
            'arg3': description,
            'arg4': featuredImage,
          },
          LegalAspectQuizIntro.route,
        );
      }
    } catch (error) {
      if (context.mounted) {
        Navigator.pop(context); // Dismiss loading indicator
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
  }
}
