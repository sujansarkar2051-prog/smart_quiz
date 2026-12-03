import 'package:flutter_test/flutter_test.dart';
import 'package:smart_quiz/bangla_grammar_questions.dart';

void main() {
  test('contains 33 valid Bengali grammar MCQs', () {
    expect(banglaGrammarQuestions, hasLength(33));

    for (final question in banglaGrammarQuestions) {
      expect(question.question, isNotEmpty);
      expect(question.options, hasLength(4));
      expect(question.answerIndex, inInclusiveRange(0, 3));
      expect(question.explanation, isNotEmpty);
    }
  });
}
