import 'package:flutter_test/flutter_test.dart';
import 'package:smart_quiz/study_plan_models.dart';

void main() {
  test('reads a numbered day with selected subjects and chapters', () {
    final day = StudyPlanDay.fromMap('day_02', {
      'dayNumber': 2,
      'topics': [
        {
          'subjectId': 'math',
          'subjectName': 'গণিত',
          'chapterId': 'chapter_3',
          'chapterName': 'তৃতীয় অধ্যায়',
        },
      ],
    });

    expect(day.dayNumber, 2);
    expect(day.topics.single.label, 'গণিত · তৃতীয় অধ্যায়');
  });

  test('rejects invalid day numbers and malformed chapter assignments', () {
    expect(
      () => StudyPlanDay.fromMap('day_61', {'topics': []}),
      throwsFormatException,
    );
    expect(
      () => StudyPlanDay.fromMap('day_01', {'dayNumber': 1.5, 'topics': []}),
      throwsFormatException,
    );
    expect(
      () => StudyPlanDay.fromMap('day_01', {
        'topics': [
          {'subjectId': 'math'},
        ],
      }),
      throwsFormatException,
    );
  });
}
