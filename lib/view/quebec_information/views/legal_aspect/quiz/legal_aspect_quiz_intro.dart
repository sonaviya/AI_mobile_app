import 'package:flutter/material.dart';
import 'package:ir_mobile_app/api_model_classes/quebec_information/legal/legal_quiz_detail_model.dart';
import 'package:ir_mobile_app/view/quebec_information/views/quiz/widgets/quiz_intro_page.dart';
import 'legal_quiz_loading_screen.dart';

class LegalAspectQuizIntro extends StatelessWidget {
  const LegalAspectQuizIntro({super.key});

  static String route = "LegalAspectQuizIntro";

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    final legalQuizDetail = args!['arg1'] as LegalQuizDetailModel?;
    final quizTitle = args['arg2'] as String?;
    final quizDescription = args['arg3'] as String?;
    final featuredImage = args['arg4'] as String?;
    if (legalQuizDetail == null) {
      return const Scaffold(
        body: Center(child: Text("No quiz details available.")),
      );
    }
    return LegalQuizIntroPage(
      bgImage: featuredImage ??
          "https://encrypted-tbn2.gstatic.com/images?q=tbn:ANd9GcRNQKUnpn_kxZ0-rJjqGQaZwFbnH105NkPOiIGnDEvnF1dBU8d2",
      title: quizTitle ?? "Quebec Legal Aspect Quiz",
      description: quizDescription ??
          "This quiz helps tenants better understand their rights and obligations regarding housing in Quebec, based on the most recent complaints filed with the Régie du logement.",
      heading: "Quebec Information Quiz",
      onTap: () {
        Navigator.push(context, MaterialPageRoute(
          builder: (context) {
            return LegalQuizLoadingScreen(
              legalQuizDetailModel: legalQuizDetail,
            );
          },
        ));
      },
    );
  }
}
