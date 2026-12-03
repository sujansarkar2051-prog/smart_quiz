import 'custom_exam_models.dart';
import 'custom_exam_print_stub.dart'
    if (dart.library.html) 'custom_exam_print_web.dart'
    as implementation;

export 'custom_exam_models.dart';

Future<bool> printCustomExamPaper(
  String title,
  List<CustomExamQuestion> questions,
) {
  return implementation.printCustomExamPaper(title, questions);
}
