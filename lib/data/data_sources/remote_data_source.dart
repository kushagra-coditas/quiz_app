import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;

Future<void> loadJsonFromAssets() async {
   final String jsonString = await rootBundle.loadString('lib/assets/quiz_questions.json');
  return jsonDecode(jsonString);
}