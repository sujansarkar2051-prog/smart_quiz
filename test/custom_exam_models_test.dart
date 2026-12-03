import 'package:flutter_test/flutter_test.dart';
import 'package:smart_quiz/custom_exam_models.dart';

void main() {
  CustomExamQuestion question(int answerIndex) => CustomExamQuestion(
    sourcePath: 'subjects/s1/chapters/c1/sessions/t1/questions/q1',
    subjectName: 'গণিত',
    chapterName: 'অধ্যায় ১',
    sessionName: 'সেশন ১',
    question: '১ + ১ = কত?',
    options: const ['১', '২', '৩', '৪'],
    answerIndex: answerIndex,
    explanation: '',
  );

  test('scores correct answers and counts unanswered as incorrect', () {
    final questions = [question(1), question(2), question(0)];

    expect(calculateCustomExamScore(questions, {0: 1, 1: 1}), 1);
    expect(calculateCustomExamScore(questions, {0: 1, 1: 2, 2: 0}), 3);
  });
}
