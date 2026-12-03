import 'firebase_features.dart' show FirestoreQuizQuestion;

class CustomExamTopic {
  final String subjectId;
  final String subjectName;
  final String chapterId;
  final String chapterName;

  const CustomExamTopic({
    required this.subjectId,
    required this.subjectName,
    required this.chapterId,
    required this.chapterName,
  });

  factory CustomExamTopic.fromMap(Map<String, dynamic> data) {
    String requiredString(String key) {
      final value = data[key];
      if (value is! String || value.trim().isEmpty) {
        throw FormatException('Routine topics need a non-empty $key field.');
      }
      return value;
    }

    return CustomExamTopic(
      subjectId: requiredString('subjectId'),
      subjectName: requiredString('subjectName'),
      chapterId: requiredString('chapterId'),
      chapterName: requiredString('chapterName'),
    );
  }

  String get label => '$subjectName · $chapterName';

  Map<String, Object?> toMap() => {
    'subjectId': subjectId,
    'subjectName': subjectName,
    'chapterId': chapterId,
    'chapterName': chapterName,
  };
}

class CustomExamQuestion {
  final String sourcePath;
  final String subjectName;
  final String chapterName;
  final String sessionName;
  final String question;
  final List<String> options;
  final int answerIndex;
  final String explanation;

  const CustomExamQuestion({
    required this.sourcePath,
    required this.subjectName,
    required this.chapterName,
    required this.sessionName,
    required this.question,
    required this.options,
    required this.answerIndex,
    required this.explanation,
  });

  factory CustomExamQuestion.fromMap(
    Map<String, dynamic> data, {
    String? fallbackPath,
  }) {
    final parsed = FirestoreQuizQuestion.fromMap(data);
    return CustomExamQuestion(
      sourcePath: (data['sourcePath'] ?? fallbackPath ?? '').toString(),
      subjectName: (data['subjectName'] ?? 'বিষয়').toString(),
      chapterName: (data['chapterName'] ?? 'অধ্যায়').toString(),
      sessionName: (data['sessionName'] ?? 'সেশন').toString(),
      question: parsed.question,
      options: parsed.options,
      answerIndex: parsed.answerIndex,
      explanation: parsed.explanation,
    );
  }

  String get sourceLabel => '$subjectName · $chapterName · $sessionName';
}

int calculateCustomExamScore(
  List<CustomExamQuestion> questions,
  Map<int, int> answers,
) {
  var score = 0;
  for (var index = 0; index < questions.length; index++) {
    if (answers[index] == questions[index].answerIndex) score++;
  }
  return score;
}
