import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tutorial_rest_api/data/data_models/questions_model.dart';

part 'quiz_event.dart';
part 'quiz_state.dart';

class QuizBloc extends Bloc<QuizEvent, QuizState> {
  QuizBloc() : super(LoadingQuiz()) {
    on<LoadQuiz>(onLoadQuiz);
    on<SelectAnswer>(onSelectAnswer);
    on<NextQuestion>(onNextQuestion);
  }
  Future<void> onLoadQuiz(LoadQuiz event, Emitter<QuizState> emit) async {
    emit(LoadingQuiz());
    try {
      final String jsonString = await rootBundle.loadString(
        'lib/assets/quiz_questions.json',
      );
      final dynamic data = jsonDecode(jsonString);

      final List<dynamic> questionsJson = data['questions'] as List<dynamic>;
      final List<Question> questions = questionsJson
          .map((dynamic q) => Question.fromJson(q))
          .toList();
      emit(
        LoadedQuiz(
          questions: questions,
          currentIndex: 0,
          selectedOption: null,
          answered: false,
          points: 0,
          isSelected: false,
        ),
      );
    } catch (e) {
      emit(ErrorQuiz('Failed to load quiz: $e'));
    }
  }

  void onSelectAnswer(SelectAnswer event, Emitter<QuizState> emit) {
    if (state is LoadedQuiz) {
      final LoadedQuiz loaded = state as LoadedQuiz;
      final Question currentQuestion = loaded.questions![loaded.currentIndex];
      final bool isCorrect =
          event.selectedOption == currentQuestion.correctAnswers;

      int newPoints = loaded.points;
      if (isCorrect) newPoints++;

      emit(
        loaded.copyWith(
          selectedOption: event.selectedOption,
          answered: true,
          points: newPoints,
        ),
      );
    }
  }

  void onNextQuestion(NextQuestion event, Emitter<QuizState> emit) {
    if (state is LoadedQuiz) {
      final LoadedQuiz loaded = state as LoadedQuiz;

      if (loaded.currentIndex < loaded.questions!.length - 1) {
        emit(
          loaded.copyWith(
            currentIndex: loaded.currentIndex + 1,
            selectedOption: null,
            answered: false,
          ),
        );
      }
    }
  }
}
