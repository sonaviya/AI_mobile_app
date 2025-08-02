class QuizModel {
  final int currentQuestionIndex;
  final int? selectedOption;
  final bool showCorrectAnswer;
  final int correctAnswersCount; // New field to store correct answers count

  QuizModel({
    required this.currentQuestionIndex,
    this.selectedOption,
    this.showCorrectAnswer = false,
    this.correctAnswersCount = 0, // Default to 0
  });

  QuizModel copyWith({
    int? currentQuestionIndex,
    int? selectedOption,
    bool? showCorrectAnswer,
    int? correctAnswersCount,
  }) {
    return QuizModel(
      currentQuestionIndex: currentQuestionIndex ?? this.currentQuestionIndex,
      selectedOption: selectedOption ?? this.selectedOption,
      showCorrectAnswer: showCorrectAnswer ?? this.showCorrectAnswer,
      correctAnswersCount: correctAnswersCount ?? this.correctAnswersCount,
    );
  }
}

class QuizModel1 {
  final int currentQuestionIndex;
  final int? selectedOption;
  final bool showCorrectAnswer;
  final int correctAnswersCount; // New field to store correct answers count

  QuizModel1({
    required this.currentQuestionIndex,
    this.selectedOption,
    this.showCorrectAnswer = false,
    this.correctAnswersCount = 0, // Default to 0
  });

  QuizModel1 copyWith({
    int? currentQuestionIndex,
    int? selectedOption,
    bool? showCorrectAnswer,
    int? correctAnswersCount,
  }) {
    return QuizModel1(
      currentQuestionIndex: currentQuestionIndex ?? this.currentQuestionIndex,
      selectedOption: selectedOption ?? this.selectedOption,
      showCorrectAnswer: showCorrectAnswer ?? this.showCorrectAnswer,
      correctAnswersCount: correctAnswersCount ?? this.correctAnswersCount,
    );
  }
}
