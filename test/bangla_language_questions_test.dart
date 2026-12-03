import 'package:flutter_test/flutter_test.dart';
import 'package:smart_quiz/bangla_language_questions.dart';

void main() {
  test('contains 10 valid Bengali language MCQs', () {
    expect(banglaLanguageQuestions, hasLength(10));

    for (final question in banglaLanguageQuestions) {
      expect(question.question, isNotEmpty);
      expect(question.options, hasLength(4));
      expect(question.answerIndex, inInclusiveRange(0, 3));
      expect(question.explanation, isNotEmpty);
    }
  });
}
