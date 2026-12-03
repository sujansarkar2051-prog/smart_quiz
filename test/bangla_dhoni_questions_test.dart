import 'package:flutter_test/flutter_test.dart';
import 'package:smart_quiz/bangla_dhoni_questions.dart';

void main() {
  test('contains 143 valid Dhoni chapter questions', () {
    expect(banglaDhoniQuestions, hasLength(143));

    for (final question in banglaDhoniQuestions) {
      expect(question.question, isNotEmpty);
      expect(question.options, hasLength(4));
      expect(question.answerIndex, inInclusiveRange(0, 3));
      expect(question.explanation, isNotEmpty);
    }
  });
}
