import 'package:flutter_test/flutter_test.dart';
import 'package:smart_quiz/firebase_features.dart';

void main() {
  test('parses a Firestore quiz question', () {
    final question = FirestoreQuizQuestion.fromMap({
      'question': '1 + 1 = ?',
      'options': ['1', '2'],
      'answerIndex': 1,
      'explanation': 'যোগফল ২।',
    });

    expect(question.question, '1 + 1 = ?');
    expect(question.options, ['1', '2']);
    expect(question.answerIndex, 1);
    expect(question.explanation, 'যোগফল ২।');
  });

  test('rejects a Firestore quiz answer index outside the options list', () {
    expect(
      () => FirestoreQuizQuestion.fromMap({
        'question': '1 + 1 = ?',
        'options': ['1', '2'],
        'answerIndex': 2,
      }),
      throwsFormatException,
    );
  });

  test('rejects non-string options and fractional answer indexes', () {
    expect(
      () => FirestoreQuizQuestion.fromMap({
        'question': '1 + 1 = ?',
        'options': ['1', 2],
        'answerIndex': 1,
      }),
      throwsFormatException,
    );
    expect(
      () => FirestoreQuizQuestion.fromMap({
        'question': '1 + 1 = ?',
        'options': ['1', '2'],
        'answerIndex': 1.5,
      }),
      throwsFormatException,
    );
  });
}
