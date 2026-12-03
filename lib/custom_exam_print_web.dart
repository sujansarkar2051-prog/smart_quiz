// ignore_for_file: avoid_web_libraries_in_flutter, deprecated_member_use

import 'dart:async';
import 'dart:html' as html;

import 'custom_exam_paper.dart';
import 'custom_exam_models.dart';

Future<bool> printCustomExamPaper(
  String title,
  List<CustomExamQuestion> questions,
) async {
  final htmlDocument = buildCustomExamPaperHtml(title, questions);
  final blob = html.Blob([htmlDocument], 'text/html;charset=utf-8');
  final url = html.Url.createObjectUrlFromBlob(blob);
  final printWindow = html.window.open(url, '_blank');
  if (printWindow is! html.Window) {
    html.Url.revokeObjectUrl(url);
    return false;
  }

  Timer(const Duration(minutes: 2), () => html.Url.revokeObjectUrl(url));
  return true;
}
