import 'package:flutter_test/flutter_test.dart';
import 'package:smart_quiz/bangla_language_usage_questions.dart';

void main() {
  test('contains 65 valid Bengali language usage MCQs', () {
    expect(banglaLanguageUsageQuestions, hasLength(65));

    for (final question in banglaLanguageUsageQuestions) {
      expect(question.question, isNotEmpty);
      expect(question.options, hasLength(4));
      expect(question.answerIndex, inInclusiveRange(0, 3));
      expect(question.explanation, isNotEmpty);
    }
  });
}
