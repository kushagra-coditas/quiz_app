import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tutorial_rest_api/presentation/bloc/quiz_bloc.dart';
import 'package:tutorial_rest_api/presentation/screens/test_screen.dart';

void main() {
  runApp(
    BlocProvider<QuizBloc>(
      create: (BuildContext context) => QuizBloc(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quiz App',
      debugShowCheckedModeBanner: false,
      home: TestScreen(),
    );
  }
}
