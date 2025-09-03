part of 'quiz_bloc.dart';

abstract class QuizState {}

class LoadingQuiz extends QuizState {}

class LoadedQuiz extends QuizState {
  final List<Question>? questions;
  final bool isSelected;
  final dynamic currentIndex;
  final String? selectedOption;
  final bool answered;
  final dynamic points;

  LoadedQuiz({
    required this.questions,
    required this.currentIndex,
    required this.selectedOption,
    required this.answered,
    required this.points,
    required this.isSelected,
  });

  LoadedQuiz copyWith({
    List<Question>? questions,
    dynamic currentIndex,
    String? selectedOption,
    final bool? answered,
    int? points,
    bool? isSelected,
  }) {
    return LoadedQuiz(
      questions: questions ?? this.questions,
      currentIndex: currentIndex ?? this.currentIndex,
      selectedOption: selectedOption ?? this.selectedOption,
      answered: answered ?? this.answered,
      points: points ?? this.points,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}

class ErrorQuiz extends QuizState {
  final String message;
  ErrorQuiz(this.message);
}
