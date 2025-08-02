import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ir_mobile_app/api_model_classes/quebec_information/culture/culture_quiz_detail_model.dart';
import 'package:ir_mobile_app/view/quebec_information/views/culture/quiz/quebec_cluture_quiz_loading_screen.dart';
import 'package:ir_mobile_app/view/quebec_information/views/culture/quiz/quebec_culture_quiz_questions_page.dart';
import 'package:ir_mobile_app/view/quebec_information/views/quiz/widgets/quiz_intro_page.dart';

class QuebecCultureQuizIntro extends ConsumerWidget {
  const QuebecCultureQuizIntro({super.key});

  static String route = "QuebecCultureQuizIntro";

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cultureQuizDetail =
        ModalRoute.of(context)?.settings.arguments as CultureQuizDetailModel?;
    if (cultureQuizDetail == null) {
      return const Scaffold(
        body: Center(child: Text("No quiz details available.")),
      );
    }
    return QuizIntroPage(
      bgImage: cultureQuizDetail.data!.featuredImage ??
          "https://encrypted-tbn2.gstatic.com/images?q=tbn:ANd9GcRNQKUnpn_kxZ0-rJjqGQaZwFbnH105NkPOiIGnDEvnF1dBU8d2",
      title: cultureQuizDetail.data!.title ?? "Quebec Culture Quiz",
      description: cultureQuizDetail.data!.description ??
          "Test your knowledge of Quebec's history, language, and unique traditions!",
      heading: "heading",
      // You can change this if needed
      onTap: () {
        Navigator.push(context, MaterialPageRoute(
          builder: (context) {
            return CultureQuizLoadingScreen(
              cultureQuizDetail: cultureQuizDetail,
            );
          },
        ));
      },
    );
  }
}
