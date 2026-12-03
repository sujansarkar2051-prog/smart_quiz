import 'custom_exam_models.dart';

String buildCustomExamPaperHtml(
  String title,
  List<CustomExamQuestion> questions,
) {
  final content = StringBuffer()
    ..write(
      '<!doctype html><html lang="bn"><head><meta charset="utf-8">'
      '<meta name="viewport" content="width=device-width,initial-scale=1">'
      '<title>${_escapeHtml(title)}</title><style>'
      '@page{size:A4;margin:14mm}'
      'body{font-family:"Nirmala UI","Noto Sans Bengali",sans-serif;'
      'color:#111;font-size:9.5pt;line-height:1.35;margin:0}'
      'h1{text-align:center;font-size:16pt;margin:0 0 9px}'
      '.toolbar{display:flex;justify-content:space-between;align-items:center;'
      'gap:16px;margin:16px auto;max-width:210mm}'
      '.toolbar button{font:inherit;padding:7px 12px;cursor:pointer}'
      '.paper{box-sizing:border-box;max-width:210mm;min-height:297mm;'
      'padding:14mm;margin:0 auto}'
      '.identity{display:grid;grid-template-columns:1fr 1fr;gap:8px 18px;'
      'padding:8px 0;border-top:1px solid #444;border-bottom:1px solid #444}'
      '.field{display:flex;align-items:baseline;gap:8px;white-space:nowrap}'
      '.field input{font:inherit;min-width:0;flex:1;border:0;'
      'border-bottom:1px solid #555;outline:0;background:transparent}'
      '.address{grid-column:span 2}'
      '.count{text-align:right;font-size:8pt;margin:4px 0 9px}'
      '.exam-columns{column-count:2;column-gap:8mm;column-rule:1px solid #bbb}'
      '.question{display:inline-block;width:100%;vertical-align:top;'
      'break-inside:avoid;page-break-inside:avoid;margin:0 0 8px}'
      '.source{font-size:7.5pt;color:#555;margin-bottom:2px}'
      '.prompt{font-weight:600}'
      '.options{display:grid;grid-template-columns:1fr 1fr;'
      'font-size:8.5pt;gap:2px 6px;margin-top:4px}'
      '.option{padding-left:2px}'
      '@media screen{body{background:#eee}.paper{background:white;'
      'box-shadow:0 0 8px #bbb}}'
      '@media print{.toolbar{display:none}.paper{max-width:none;'
      'min-height:0;padding:0}'
      '.field input{color:#111}}'
      '</style></head><body><div class="toolbar">'
      '<span>নাম, রোল, আইডি ও ঠিকানা লিখে প্রিন্ট/PDF করুন।</span>'
      '<button type="button" onclick="window.print()">প্রিন্ট / PDF সেভ</button>'
      '</div><main class="paper"><h1>${_escapeHtml(title)}</h1>'
      '<section class="identity">'
      '<label class="field">নাম<input type="text" name="name"></label>'
      '<label class="field">রোল<input type="text" name="roll"></label>'
      '<label class="field">আইডি<input type="text" name="id"></label>'
      '<label class="field address">ঠিকানা<input type="text" name="address"></label>'
      '</section><div class="count">মোট প্রশ্ন: ${questions.length}</div>'
      '<section class="exam-columns">',
    );
  const optionLabels = ['ক', 'খ', 'গ', 'ঘ'];
  for (var index = 0; index < questions.length; index++) {
    final question = questions[index];
    content
      ..write('<article class="question"><div class="source">')
      ..write('${index + 1}. ${_escapeHtml(question.sourceLabel)}</div>')
      ..write('<div class="prompt">${_escapeHtml(question.question)}</div>')
      ..write('<div class="options">');
    for (
      var optionIndex = 0;
      optionIndex < question.options.length;
      optionIndex++
    ) {
      final label = optionIndex < optionLabels.length
          ? optionLabels[optionIndex]
          : '${optionIndex + 1}';
      content.write(
        '<div class="option">$label. '
        '${_escapeHtml(question.options[optionIndex])}</div>',
      );
    }
    content.write('</div></article>');
  }
  content.write('</section></main></body></html>');
  return content.toString();
}

String _escapeHtml(String value) => value
    .replaceAll('&', '&amp;')
    .replaceAll('<', '&lt;')
    .replaceAll('>', '&gt;')
    .replaceAll('"', '&quot;')
    .replaceAll("'", '&#39;');
