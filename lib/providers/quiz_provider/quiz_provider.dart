import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ir_mobile_app/api_model_classes/quebec_information/culture/culture_quiz_detail_model.dart';
import 'package:ir_mobile_app/api_model_classes/quebec_information/legal/legal_quiz_detail_model.dart';
import 'package:ir_mobile_app/models/quiz/quiz_model.dart';

import '../../api/api_services/quebec_information/quebec_information_services.dart';
import '../../api_model_classes/quebec_information/culture/culture_quiz_model.dart';
import '../../api_model_classes/quebec_information/culture/culture_quiz_result_model.dart';
import '../../api_model_classes/quebec_information/legal/legal_quiz_model.dart';

class QuizNotifier extends StateNotifier<QuizModel> {
  QuizNotifier()
      : super(QuizModel(currentQuestionIndex: 0, selectedOption: null));

  // Questions and answers
  final List<Map<String, dynamic>> questions = [
    {
      "question": "Where did the person go after work?",
      "options": ["Coffee shop", "Library", "Home", "Park"],
      "correctAnswer": 0,
    },
    {
      "question": "What time does the meeting start?",
      "options": ["10:00 AM", "11:30 AM", "1:00 PM", "3:00 PM"],
      "correctAnswer": 1,
    },
    {
      "question": "What is the capital of France?",
      "options": ["Berlin", "Madrid", "Paris", "Rome"],
      "correctAnswer": 2,
    },
  ];

  // Select an option
  void selectOption(int selectedOption) {
    if (!state.showCorrectAnswer) {
      bool isCorrect = selectedOption ==
          questions[state.currentQuestionIndex]["correctAnswer"];

      // Update the correctAnswersCount if the selected answer is correct
      state = state.copyWith(
        selectedOption: selectedOption,
        correctAnswersCount:
        isCorrect ? state.correctAnswersCount + 1 : state.correctAnswersCount,
      );
    }
  }

  // Show the correct answer
  void revealAnswer() {
    state = state.copyWith(showCorrectAnswer: true);
  }

  // Move to the next question
  void nextQuestion() {
    if (state.currentQuestionIndex < questions.length - 1) {
      state = QuizModel(
        currentQuestionIndex: state.currentQuestionIndex + 1,
        selectedOption: null,
      );
    } else {
      // Quiz completed
      // Optionally handle completion logic here
    }
  }
}

/// Riverpod Provider for QuizNotifier
final quizProvider = StateNotifierProvider<QuizNotifier, QuizModel>(
      (ref) => QuizNotifier(),
);


class QuizNotifier1 extends StateNotifier<QuizModel1> {
  QuizNotifier1()
      : super(QuizModel1(currentQuestionIndex: 0, selectedOption: null));

  // Questions and answers
  final List<Map<String, dynamic>> questions1 = [
    {
      "question": "Where did the person go after work?",
      "options": ["Coffee shop", "Library", "Home", "Park"],
      "correctAnswer": 0,
    },
    {
      "question": "What time does the meeting start?",
      "options": ["10:00 AM", "11:30 AM", "1:00 PM", "3:00 PM"],
      "correctAnswer": 1,
    },
    {
      "question": "What is the capital of France?",
      "options": ["Berlin", "Madrid", "Paris", "Rome"],
      "correctAnswer": 2,
    },
  ];

  // Select an option
  void selectOption(int selectedOption) {
    if (!state.showCorrectAnswer) {
      bool isCorrect = selectedOption ==
          questions1[state.currentQuestionIndex]["correctAnswer"];

      // Update the correctAnswersCount if the selected answer is correct
      state = state.copyWith(
        selectedOption: selectedOption,
        correctAnswersCount:
        isCorrect ? state.correctAnswersCount + 1 : state.correctAnswersCount,
      );
    }
  }

  // Show the correct answer
  void revealAnswer() {
    state = state.copyWith(showCorrectAnswer: true);
  }

  // Move to the next question
  void nextQuestion() {
    if (state.currentQuestionIndex < questions1.length - 1) {
      state = QuizModel1(
        currentQuestionIndex: state.currentQuestionIndex + 1,
        selectedOption: null,
      );
    } else {
      // Quiz completed
      // Optionally handle completion logic here
    }
  }
}


final quizProvider1 = StateNotifierProvider<QuizNotifier1, QuizModel1>(
      (ref) => QuizNotifier1(),
);

final cultureQuizProvider = FutureProvider<CultureQuizModel?>((ref) async {
  return QuebecInformationServices.getCultureQuiz();
});

final legalAidQuizProvider = FutureProvider<LegalQuizModel?>((ref) async {
  return QuebecInformationServices.getLegalQuiz();
});

final cultureDetailQuizProvider =
FutureProvider.family<CultureQuizDetailModel?, int>((ref, id) async {
  return QuebecInformationServices.getCultureDetailQuiz(id);
});

class CultureQuizSubmitArgs {
  final String id;
  final String totalQue;
  final String correctAns;
  final bool isLegal;

  CultureQuizSubmitArgs(this.id, this.totalQue, this.correctAns,this.isLegal);
}

final cultureResultSubmitProvider =
FutureProvider.family<CultureQuizResultModel?, CultureQuizSubmitArgs?>(
        (ref, args) async {
      final quizId = args!.id;
      final totalQue = args.totalQue;
      final correctAns = args.correctAns;
      final isLegal = args.isLegal;

      return QuebecInformationServices.submitCultureQuizAns(
          quizId, totalQue, correctAns,isLegal);
    });

final legalDetailQuizProvider =
FutureProvider.family<LegalQuizDetailModel?, int>((ref, id) async {
  return QuebecInformationServices.getLegalDetailQuiz(id);
});