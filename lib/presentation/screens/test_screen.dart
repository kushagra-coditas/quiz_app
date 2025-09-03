import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tutorial_rest_api/presentation/bloc/quiz_bloc.dart';
import 'package:tutorial_rest_api/data/data_models/questions_model.dart';

class TestScreen extends StatelessWidget {
  const TestScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider<QuizBloc>(
      create: (_) => QuizBloc()..add(LoadQuiz()),
      child: BlocBuilder<QuizBloc, QuizState>(
        builder: (BuildContext context, QuizState state) {
          if (state is LoadingQuiz) {
            return Scaffold(body: Center(child: CircularProgressIndicator()));
          } else if (state is LoadedQuiz) {
            final Question currentQuestion =
                state.questions![state.currentIndex];

            return Scaffold(
              appBar: AppBar(
                title: Text('Question ${state.currentIndex + 1}'),
                automaticallyImplyLeading: true,
              ),
              body: Center(
                child: Column(
                  children: <Widget>[
                    Center(
                      child: Text(currentQuestion.question ?? 'No Question'),
                    ),
                    SizedBox(height: 20),

                    ...currentQuestion.options!.map(
                      (String option) => GestureDetector(
                        onTap: () {
                          if (!state.answered) {
                            context.read<QuizBloc>().add(SelectAnswer(option));
                          }
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Center(
                            child: Container(
                              height: 45,
                              width: 325,
                              margin: EdgeInsets.symmetric(vertical: 12),
                              padding: EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: state.selectedOption == option
                                    ? const Color.fromARGB(159, 157, 0, 255)
                                    : const Color.fromARGB(255, 227, 116, 255),
                              ),
                              child: Center(
                                child: Text(
                                  option,
                                  style: TextStyle(color: Colors.black),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    ElevatedButton(
                      onPressed:
                          state.currentIndex < state.questions!.length - 1
                          ? () {
                              context.read<QuizBloc>().add(NextQuestion());
                            }
                          : null,
                      style: ElevatedButton.styleFrom(),
                      child: Text('Next Question'),
                    ),
                    SizedBox(height: 10),
                    Text('Points Scored: ${state.points}'),
                  ],
                ),
              ),
            );
          }
          //error state handling:
          return Scaffold(body: Center(child: Text('Error')));
        },
      ),
    );
  }
}
