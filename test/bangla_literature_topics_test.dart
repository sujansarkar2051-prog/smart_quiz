import 'package:flutter_test/flutter_test.dart';
import 'package:smart_quiz/bangla_literature_topics.dart';

void main() {
  test('contains the four Bengali literature TOC entries', () {
    expect(banglaLiteratureTopics, hasLength(4));
    expect(banglaLiteratureTopics.toSet(), hasLength(4));
    expect(banglaLiteratureTopics.first, 'বাঙালি জাতি');
    expect(banglaLiteratureTopics.last, 'বাংলা সাহিত্যের ইতিহাসের যুগবিভাগ');
  });
}
