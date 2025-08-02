import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ir_mobile_app/api_model_classes/quebec_information/legal/legal_quiz_detail_model.dart';
import '../../quiz/widgets/legal_question_page.dart';

class LegalAspectQuizQuestionsPage extends ConsumerWidget {
  const LegalAspectQuizQuestionsPage({super.key});

  static String route = "LegalAspectQuizQuestionsPage";

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final legalQuizDetail =
        ModalRoute.of(context)?.settings.arguments as LegalQuizDetailModel?;
    return LegalQuizQuestionsPage(
      questions: legalQuizDetail!.data!,
      quizId: legalQuizDetail.data![0].id.toString(),
    );
  }
}
