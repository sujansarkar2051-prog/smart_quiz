import 'package:flutter_test/flutter_test.dart';
import 'package:smart_quiz/bangla_grammar_study_topic_questions.dart';

void main() {
  test('contains 20 valid grammar study-topic MCQs', () {
    expect(banglaGrammarStudyTopicQuestions, hasLength(20));

    for (final question in banglaGrammarStudyTopicQuestions) {
      expect(question.question, isNotEmpty);
      expect(question.options, hasLength(4));
      expect(question.answerIndex, inInclusiveRange(0, 3));
      expect(question.explanation, isNotEmpty);
    }
  });
}
