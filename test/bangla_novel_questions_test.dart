import 'package:flutter_test/flutter_test.dart';
import 'package:smart_quiz/bangla_novel_questions.dart';

void main() {
  test('contains 29 valid novel MCQs from the DOCX', () {
    expect(banglaNovelQuestions, hasLength(29));

    for (final question in banglaNovelQuestions) {
      expect(question.question, isNotEmpty);
      expect(question.options, hasLength(4));
      expect(question.answerIndex, inInclusiveRange(0, 3));
      expect(question.explanation, isNotEmpty);
    }
  });
}
