import 'package:flutter_test/flutter_test.dart';
import 'package:smart_quiz/bangla_medieval_era_topics.dart';

void main() {
  test('contains 13 unique medieval-era table-of-contents entries', () {
    expect(banglaMedievalEraTopics, hasLength(13));
    expect(banglaMedievalEraTopics.toSet(), hasLength(13));
    expect(banglaMedievalEraTopics.first, 'অন্ধকার যুগ');
    expect(banglaMedievalEraTopics.last, 'যুগ সন্ধিক্ষণ');
  });
}
