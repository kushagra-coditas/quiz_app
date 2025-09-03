enum QuestionType {
  multipleChoice,
  trueFalse,
  fillBlank,
  numerical,
  multipleSelect,
  ordering,
  matching,
  unknown,
}

class Question {
  final String? id;
  final QuestionType? type;
  final String? question;
  final List<String>? options;
  final dynamic answers;
  final dynamic correctAnswers;

  Question({
    this.id,
    this.type,
    this.question,
    this.options,
    this.answers,
    this.correctAnswers,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['id'],
      type: mapType(json['type']),
      question: json['question'],
      options: json['options'] != null
          ? List<String>.from(json['options'])
          : <String>[],
      answers: json['answers'],
      correctAnswers: json['correctAnswers'],
    );
  }

  static QuestionType mapType(String? type) {
    switch (type) {
      case 'multiple_choice':
        return QuestionType.multipleChoice;
      case 'true_false':
        return QuestionType.trueFalse;
      case 'fill_blank':
        return QuestionType.fillBlank;
      case 'numerical':
        return QuestionType.numerical;
      case 'multiple_select':
        return QuestionType.multipleSelect;
      case 'ordering':
        return QuestionType.ordering;
      case 'matching':
        return QuestionType.matching;
      default:
        return QuestionType.unknown;
    }
  }
}

