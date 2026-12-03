import 'package:flutter_test/flutter_test.dart';
import 'package:smart_quiz/custom_exam_models.dart';
import 'package:smart_quiz/custom_exam_paper.dart';

void main() {
  test('builds a two-column A4 paper with editable student details', () {
    final html = buildCustomExamPaperHtml('মডেল পরীক্ষা', const [
      CustomExamQuestion(
        sourcePath: 'subjects/math/chapters/one/sessions/one/questions/q1',
        subjectName: 'গণিত',
        chapterName: 'প্রথম অধ্যায়',
        sessionName: 'সেশন ১',
        question: '১ + ১ = ?',
        options: ['১', '২', '৩', '৪'],
        answerIndex: 1,
        explanation: '',
      ),
    ]);

    expect(html, contains('@page{size:A4'));
    expect(html, contains('column-count:2'));
    expect(html, contains('name="name"'));
    expect(html, contains('name="roll"'));
    expect(html, contains('name="id"'));
    expect(html, contains('name="address"'));
    expect(html, contains('onclick="window.print()"'));
  });

  test('escapes question content before inserting it into the paper', () {
    final html = buildCustomExamPaperHtml('Test <script>', const [
      CustomExamQuestion(
        sourcePath: 's/c/t/q',
        subjectName: 'Math',
        chapterName: 'Chapter',
        sessionName: 'Topic',
        question: '<script>alert("x")</script>',
        options: ['A & B', 'C'],
        answerIndex: 0,
        explanation: '',
      ),
    ]);

    expect(html, contains('Test &lt;script&gt;'));
    expect(html, contains('&lt;script&gt;alert(&quot;x&quot;)&lt;/script&gt;'));
    expect(html, contains('A &amp; B'));
    expect(html, isNot(contains('<script>alert')));
  });
}
