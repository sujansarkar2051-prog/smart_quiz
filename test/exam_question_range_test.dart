import 'package:flutter_test/flutter_test.dart';
import 'package:smart_quiz/main.dart';

void main() {
  test('formats visible numbering with Bengali digits', () {
    expect(toBengaliNumber(1), '১');
    expect(toBengaliNumber(143), '১৪৩');
  });

  test('removes embedded list numbers from names', () {
    expect(stripLeadingListNumber('১. বাংলা সাহিত্য'), 'বাংলা সাহিত্য');
    expect(stripLeadingListNumber('14. মহাকাব্য'), 'মহাকাব্য');
    expect(stripLeadingListNumber('১৭) ব্যাকরণ'), 'ব্যাকরণ');
    expect(stripLeadingListNumber('১বাংলা গদ্যসাহিত্য'), 'বাংলা গদ্যসাহিত্য');
  });

  test('reads existing Bengali and English leading numbers', () {
    expect(leadingListNumber('১৩. বাংলা কাব্য ও কবিতা'), 13);
    expect(leadingListNumber('14. মহাকাব্য'), 14);
    expect(leadingListNumber('১2ভ্রমণকাহিনী'), 12);
    expect(leadingListNumber('সেশন'), isNull);
  });

  test('contains the modern-era table of contents in document order', () {
    expect(modernEraTableOfContents, hasLength(31));
    expect(modernEraTableOfContents[0], 'বাংলা গদ্য সাহিত্য');
    expect(modernEraTableOfContents[1], 'ফোর্ট উইলিয়াম কলেজ');
    expect(modernEraTableOfContents[12], 'বাংলা কাব্য ও কবিতা');
  });

  test('parses Bengali-numbered question ranges', () {
    expect(parseExamQuestionRange('৩১ থেকে ৬০', 143), [31, 60]);
    expect(parseExamQuestionRange('৬১-১০০', 143), [61, 100]);
  });

  test('accepts a range with Arabic numerals and spaced dashes', () {
    expect(parseExamQuestionRange(' 1 – 30 ', 143), [1, 30]);
  });

  test('rejects invalid or out-of-bounds ranges', () {
    expect(parseExamQuestionRange('০-৩০', 143), isNull);
    expect(parseExamQuestionRange('৬০-৩১', 143), isNull);
    expect(parseExamQuestionRange('১৪০-১৪৪', 143), isNull);
    expect(parseExamQuestionRange('৩০', 143), isNull);
  });
}
