import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ir_mobile_app/view/quebec_information/views/quiz/widgets/quiz_questions_page.dart';
import '../../../../../api_model_classes/quebec_information/culture/culture_quiz_detail_model.dart';

class QuebecCultureQuizQuestionsPage extends ConsumerWidget {
  const QuebecCultureQuizQuestionsPage({super.key});

  static String route = "QuebecCultureQuizQuestionsPage";

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cultureQuizDetail =
        ModalRoute.of(context)?.settings.arguments as CultureQuizDetailModel?;
    return QuizQuestionsPage(
      questions: cultureQuizDetail!.data!.questions!,
      quizId: cultureQuizDetail.data!.id!.toString(),
    );
  }
}
