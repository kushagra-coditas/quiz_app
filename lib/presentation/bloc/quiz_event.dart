part of 'quiz_bloc.dart';

abstract class QuizEvent {}

class LoadQuiz extends QuizEvent {}

class SelectAnswer extends QuizEvent {
  final String selectedOption;
  SelectAnswer(this.selectedOption);
}

class NextQuestion extends QuizEvent {}
