import 'package:flutter_test/flutter_test.dart';
import 'package:smart_quiz/bangla_literary_figures.dart';

void main() {
  test('contains 121 unique literary figure table-of-contents entries', () {
    expect(banglaLiteraryFigures, hasLength(121));
    expect(banglaLiteraryFigures.toSet(), hasLength(121));
    expect(banglaLiteraryFigures.first, 'বড়ু চণ্ডীদাস');
    expect(banglaLiteraryFigures.last, 'রুদ্র মুহম্মদ শহিদুল্লাহ');
  });
}
