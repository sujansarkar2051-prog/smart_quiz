import 'custom_exam_models.dart';

class StudyPlanDay {
  final int dayNumber;
  final List<CustomExamTopic> topics;

  const StudyPlanDay({required this.dayNumber, required this.topics});

  factory StudyPlanDay.fromMap(String documentId, Map<String, dynamic> data) {
    final rawDayNumber = data['dayNumber'];
    final documentNumber = int.tryParse(documentId.replaceFirst('day_', ''));
    if (rawDayNumber is num && rawDayNumber % 1 != 0) {
      throw const FormatException('Routine dayNumber must be a whole number.');
    }
    final dayNumber = rawDayNumber is num
        ? rawDayNumber.toInt()
        : documentNumber;
    if (dayNumber == null || dayNumber < 1 || dayNumber > 60) {
      throw const FormatException('Routine dayNumber must be from 1 to 60.');
    }

    final rawTopics = data['topics'] ?? const <dynamic>[];
    if (rawTopics is! List) {
      throw const FormatException('Routine topics must be a list.');
    }
    final topics = <CustomExamTopic>[];
    for (final rawTopic in rawTopics) {
      if (rawTopic is! Map || rawTopic.keys.any((key) => key is! String)) {
        throw const FormatException('Each routine topic must be a map.');
      }
      topics.add(CustomExamTopic.fromMap(Map<String, dynamic>.from(rawTopic)));
    }
    return StudyPlanDay(dayNumber: dayNumber, topics: topics);
  }

  Map<String, Object?> toMap() => {
    'dayNumber': dayNumber,
    'topics': topics.map((topic) => topic.toMap()).toList(),
  };
}
