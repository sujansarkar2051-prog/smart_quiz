import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import 'custom_exam_print.dart';

class CustomExamScreen extends StatelessWidget {
  final Widget? adminAuthAction;
  final List<CustomExamTopic> allowedTopics;

  const CustomExamScreen({
    super.key,
    this.adminAuthAction,
    this.allowedTopics = const [],
  });

  @override
  Widget build(BuildContext context) => CustomExamBuilderScreen(
    adminAuthAction: adminAuthAction,
    allowedTopics: allowedTopics,
  );
}

class CustomExamBuilderScreen extends StatefulWidget {
  final Widget? adminAuthAction;
  final List<CustomExamTopic> allowedTopics;

  const CustomExamBuilderScreen({
    super.key,
    this.adminAuthAction,
    this.allowedTopics = const [],
  });

  @override
  State<CustomExamBuilderScreen> createState() =>
      _CustomExamBuilderScreenState();
}

class _CustomExamBuilderScreenState extends State<CustomExamBuilderScreen> {
  final _titleController = TextEditingController();
  final Map<String, CustomExamQuestion> _selectedQuestions = {};
  late Future<QuerySnapshot<Map<String, dynamic>>> _subjectsFuture;
  Future<QuerySnapshot<Map<String, dynamic>>>? _chaptersFuture;
  Future<QuerySnapshot<Map<String, dynamic>>>? _sessionsFuture;
  Future<QuerySnapshot<Map<String, dynamic>>>? _questionsFuture;
  String? _subjectId;
  String? _chapterId;
  String? _sessionId;

  CollectionReference<Map<String, dynamic>> get _subjects =>
      FirebaseFirestore.instance.collection('subjects');

  @override
  void initState() {
    super.initState();
    _subjectsFuture = _subjects.get();
    if (widget.allowedTopics.isNotEmpty) {
      final firstTopic = widget.allowedTopics.first;
      _subjectId = firstTopic.subjectId;
      _chapterId = firstTopic.chapterId;
      _chaptersFuture = _chapters(firstTopic.subjectId).get();
      _sessionsFuture = _sessions(
        firstTopic.subjectId,
        firstTopic.chapterId,
      ).get();
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  CollectionReference<Map<String, dynamic>> _chapters(String subjectId) =>
      _subjects.doc(subjectId).collection('chapters');

  CollectionReference<Map<String, dynamic>> _sessions(
    String subjectId,
    String chapterId,
  ) => _chapters(subjectId).doc(chapterId).collection('sessions');

  CollectionReference<Map<String, dynamic>> _questions(
    String subjectId,
    String chapterId,
    String sessionId,
  ) => _sessions(subjectId, chapterId).doc(sessionId).collection('questions');

  String _documentName(QueryDocumentSnapshot<Map<String, dynamic>> doc) =>
      (doc.data()['name'] ?? doc.id).toString();

  List<QueryDocumentSnapshot<Map<String, dynamic>>> _sortedDocs(
    List<QueryDocumentSnapshot<Map<String, dynamic>>> docs,
  ) {
    docs.sort((left, right) {
      final leftOrder = left.data()['order'];
      final rightOrder = right.data()['order'];
      if (leftOrder is num && rightOrder is num) {
        return leftOrder.compareTo(rightOrder);
      }
      if (leftOrder is num) return -1;
      if (rightOrder is num) return 1;
      return _documentName(left).compareTo(_documentName(right));
    });
    return docs;
  }

  void _selectSubject(String? value) {
    setState(() {
      _subjectId = value;
      _chapterId = null;
      _sessionId = null;
      _sessionsFuture = null;
      _questionsFuture = null;
      _chaptersFuture = value == null ? null : _chapters(value).get();
    });
  }

  void _selectChapter(String? value) {
    final subjectId = _subjectId;
    setState(() {
      _chapterId = value;
      _sessionId = null;
      _questionsFuture = null;
      _sessionsFuture = subjectId == null || value == null
          ? null
          : _sessions(subjectId, value).get();
    });
  }

  void _selectSession(String? value) {
    final subjectId = _subjectId;
    final chapterId = _chapterId;
    setState(() {
      _sessionId = value;
      _questionsFuture = subjectId == null || chapterId == null || value == null
          ? null
          : _questions(subjectId, chapterId, value).get();
    });
  }

  Widget _sourceDropdown({
    required String label,
    required Future<QuerySnapshot<Map<String, dynamic>>>? future,
    required String? selectedId,
    required ValueChanged<String?>? onChanged,
  }) {
    if (future == null) {
      return DropdownButtonFormField<String>(
        initialValue: null,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        items: const [],
        onChanged: null,
      );
    }
    return FutureBuilder<QuerySnapshot<Map<String, dynamic>>>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return InputDecorator(
            decoration: InputDecoration(
              labelText: label,
              border: const OutlineInputBorder(),
              errorText: 'লোড করা যায়নি',
            ),
            child: Text('${snapshot.error}'),
          );
        }
        if (!snapshot.hasData) {
          return InputDecorator(
            decoration: InputDecoration(
              labelText: label,
              border: const OutlineInputBorder(),
            ),
            child: const LinearProgressIndicator(),
          );
        }
        var docs = _sortedDocs([...snapshot.data!.docs]);
        if (widget.allowedTopics.isNotEmpty && label == 'বিষয়') {
          final allowedIds = widget.allowedTopics
              .map((topic) => topic.subjectId)
              .toSet();
          docs = docs.where((doc) => allowedIds.contains(doc.id)).toList();
        } else if (widget.allowedTopics.isNotEmpty && label == 'অধ্যায়') {
          final allowedIds = widget.allowedTopics
              .where((topic) => topic.subjectId == _subjectId)
              .map((topic) => topic.chapterId)
              .toSet();
          docs = docs.where((doc) => allowedIds.contains(doc.id)).toList();
        }
        _cachedDocuments[future] = docs;
        final validIds = docs.map((doc) => doc.id).toSet();
        return DropdownButtonFormField<String>(
          initialValue: validIds.contains(selectedId) ? selectedId : null,
          decoration: InputDecoration(
            labelText: label,
            border: const OutlineInputBorder(),
          ),
          items: [
            for (final doc in docs)
              DropdownMenuItem(value: doc.id, child: Text(_documentName(doc))),
          ],
          onChanged: onChanged,
        );
      },
    );
  }

  Widget _sourcePicker() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _sourceDropdown(
          label: 'বিষয়',
          future: _subjectsFuture,
          selectedId: _subjectId,
          onChanged: _selectSubject,
        ),
        const SizedBox(height: 12),
        _sourceDropdown(
          label: 'অধ্যায়',
          future: _chaptersFuture,
          selectedId: _chapterId,
          onChanged: _selectChapter,
        ),
        const SizedBox(height: 12),
        _sourceDropdown(
          label: 'সেশন / টপিক',
          future: _sessionsFuture,
          selectedId: _sessionId,
          onChanged: _selectSession,
        ),
      ],
    );
  }

  Widget _questionPicker() {
    final future = _questionsFuture;
    if (future == null) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 20),
        child: Text('প্রশ্ন দেখতে বিষয়, অধ্যায় ও সেশন নির্বাচন করুন।'),
      );
    }
    return FutureBuilder<QuerySnapshot<Map<String, dynamic>>>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _CustomExamMessage(
            message: 'প্রশ্ন লোড করা যায়নি: ${snapshot.error}',
          );
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final docs = [...snapshot.data!.docs]
          ..sort((left, right) => left.id.compareTo(right.id));
        if (docs.isEmpty) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Text('এই সেশনে কোনো প্রশ্ন নেই।'),
          );
        }
        final subjectName = _selectedName(_subjectsFuture, _subjectId);
        final chapterName = _selectedName(_chaptersFuture, _chapterId);
        final sessionName = _selectedName(_sessionsFuture, _sessionId);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'এই সেশনের প্রশ্ন (${docs.length})',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            for (final doc in docs)
              _questionCheckbox(
                doc,
                subjectName: subjectName,
                chapterName: chapterName,
                sessionName: sessionName,
              ),
          ],
        );
      },
    );
  }

  String _selectedName(
    Future<QuerySnapshot<Map<String, dynamic>>>? future,
    String? id,
  ) {
    if (future == null || id == null) return '';
    final snapshot = future;
    return _nameFromFuture(snapshot, id);
  }

  String _nameFromFuture(
    Future<QuerySnapshot<Map<String, dynamic>>> future,
    String id,
  ) {
    final docs = _cachedDocuments[future];
    if (docs != null) {
      for (final doc in docs) {
        if (doc.id == id) return _documentName(doc);
      }
    }
    return id;
  }

  final Map<
    Future<QuerySnapshot<Map<String, dynamic>>>,
    List<QueryDocumentSnapshot<Map<String, dynamic>>>
  >
  _cachedDocuments = {};

  Widget _questionCheckbox(
    QueryDocumentSnapshot<Map<String, dynamic>> doc, {
    required String subjectName,
    required String chapterName,
    required String sessionName,
  }) {
    final CustomExamQuestion question;
    try {
      question = CustomExamQuestion.fromMap(
        doc.data(),
        fallbackPath: doc.reference.path,
      );
    } on FormatException catch (error) {
      return ListTile(
        title: const Text('এই প্রশ্নটি বাছাই করা যাচ্ছে না'),
        subtitle: Text(error.message),
        leading: const Icon(Icons.error_outline, color: Colors.red),
      );
    }

    final sourceQuestion = CustomExamQuestion(
      sourcePath: doc.reference.path,
      subjectName: subjectName,
      chapterName: chapterName,
      sessionName: sessionName,
      question: question.question,
      options: question.options,
      answerIndex: question.answerIndex,
      explanation: question.explanation,
    );
    final selected = _selectedQuestions.containsKey(sourceQuestion.sourcePath);
    return CheckboxListTile(
      value: selected,
      controlAffinity: ListTileControlAffinity.leading,
      title: Text(sourceQuestion.question),
      subtitle: Text(sourceQuestion.options.join('  ·  ')),
      onChanged: (checked) {
        setState(() {
          if (checked == true) {
            _selectedQuestions[sourceQuestion.sourcePath] = sourceQuestion;
          } else {
            _selectedQuestions.remove(sourceQuestion.sourcePath);
          }
        });
      },
    );
  }

  Widget _selectedQuestionList() {
    final selected = _selectedQuestions.values.toList();
    if (selected.isEmpty) {
      return const Text('এখনো কোনো প্রশ্ন বাছাই করা হয়নি।');
    }
    return ExpansionTile(
      tilePadding: EdgeInsets.zero,
      title: Text('বাছাই করা প্রশ্ন (${selected.length})'),
      children: [
        for (var index = 0; index < selected.length; index++)
          ListTile(
            leading: CircleAvatar(child: Text('${index + 1}')),
            title: Text(selected[index].question),
            subtitle: Text(selected[index].sourceLabel),
            trailing: IconButton(
              tooltip: 'প্রশ্ন বাদ দিন',
              onPressed: () => setState(
                () => _selectedQuestions.remove(selected[index].sourcePath),
              ),
              icon: const Icon(Icons.close),
            ),
          ),
      ],
    );
  }

  Future<void> _printPaper() async {
    if (_selectedQuestions.isEmpty) return;
    final title = _titleController.text.trim().isEmpty
        ? 'নির্বাচিত প্রশ্নপত্র'
        : _titleController.text.trim();
    final opened = await printCustomExamPaper(
      title,
      _selectedQuestions.values.toList(),
    );
    if (!mounted) return;
    if (!opened) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'পৃষ্ঠা খোলেনি—ব্রাউজারে pop-up অনুমতি দিন বা Chrome/Web-এ খুলুন।',
          ),
        ),
      );
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'A4 পৃষ্ঠা নতুন ট্যাবে খুলেছে; নাম-রোল লিখে প্রিন্ট/PDF করুন।',
        ),
      ),
    );
  }

  void _startExam() {
    final title = _titleController.text.trim();
    if (_selectedQuestions.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('অন্তত একটি প্রশ্ন বাছাই করুন।')),
      );
      return;
    }
    Navigator.push<void>(
      context,
      MaterialPageRoute<void>(
        builder: (_) => _CustomExamTakeScreen(
          title: title.isEmpty ? 'নির্বাচিত পরীক্ষা' : title,
          questions: _selectedQuestions.values.toList(),
        ),
      ),
    );
  }

  void _previewQuestions() {
    if (_selectedQuestions.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('প্রথমে অন্তত একটি প্রশ্ন বাছাই করুন।')),
      );
      return;
    }

    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('বাছাই করা প্রশ্ন'),
        content: SizedBox(
          width: 600,
          height: 450,
          child: ListView.builder(
            itemCount: _selectedQuestions.length,
            itemBuilder: (context, index) {
              final question = _selectedQuestions.values.elementAt(index);
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${index + 1}. ${question.question}',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 6),
                    for (final option in question.options) Text('• $option'),
                  ],
                ),
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('বন্ধ করুন'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final questionCount = _selectedQuestions.length;
    return Scaffold(
      appBar: AppBar(
        title: const Text('পরীক্ষার প্রশ্ন বাছাই'),
        actions: [if (widget.adminAuthAction != null) widget.adminAuthAction!],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    TextField(
                      controller: _titleController,
                      decoration: const InputDecoration(
                        labelText: 'পরীক্ষার নাম',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'বিষয়, অধ্যায় ও সেশন বেছে নিয়ে প্রশ্ন সিলেক্ট করুন। '
                      'অন্য অধ্যায় থেকে প্রশ্ন নিতে নির্বাচন বদলান; আগের '
                      'সিলেকশনগুলো থাকবে। যে কেউ নিজের প্রশ্ন বেছে পরীক্ষা '
                      'দিতে পারবেন।',
                    ),
                    const SizedBox(height: 16),
                    _sourcePicker(),
                    const SizedBox(height: 16),
                    _questionPicker(),
                    const Divider(height: 32),
                    _selectedQuestionList(),
                  ],
                ),
              ),
              SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                  child: Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      Text('বাছাই: $questionCountটি'),
                      OutlinedButton.icon(
                        onPressed: _previewQuestions,
                        icon: const Icon(Icons.visibility_outlined),
                        label: const Text('প্রশ্ন দেখুন'),
                      ),
                      OutlinedButton.icon(
                        onPressed: questionCount == 0 ? null : _printPaper,
                        icon: const Icon(Icons.picture_as_pdf_outlined),
                        label: const Text('A4 পৃষ্ঠা দেখুন / PDF'),
                      ),
                      FilledButton.icon(
                        onPressed: _startExam,
                        icon: const Icon(Icons.play_arrow),
                        label: const Text('পরীক্ষা দিন'),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CustomExamTakeScreen extends StatefulWidget {
  final String title;
  final List<CustomExamQuestion> questions;

  const _CustomExamTakeScreen({required this.title, required this.questions});

  @override
  State<_CustomExamTakeScreen> createState() => _CustomExamTakeScreenState();
}

class _CustomExamTakeScreenState extends State<_CustomExamTakeScreen> {
  final Map<int, int> _answers = {};
  bool _submitted = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: _submitted ? _result(widget.questions) : _examView(),
    );
  }

  Widget _examView() {
    final questions = widget.questions;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'উত্তর দিয়েছেন ${_answers.length}/${questions.length}',
                ),
              ),
              FilledButton(
                onPressed: () => setState(() => _submitted = true),
                child: const Text('জমা দিন'),
              ),
            ],
          ),
        ),
        LinearProgressIndicator(
          value: questions.isEmpty ? 0 : _answers.length / questions.length,
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: questions.length,
            itemBuilder: (context, index) {
              final question = questions[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        '${index + 1}. ${question.sourceLabel}',
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        question.question,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      RadioGroup<int>(
                        groupValue: _answers[index],
                        onChanged: (value) {
                          if (value == null) return;
                          setState(() => _answers[index] = value);
                        },
                        child: Column(
                          children: [
                            for (
                              var optionIndex = 0;
                              optionIndex < question.options.length;
                              optionIndex++
                            )
                              RadioListTile<int>(
                                value: optionIndex,
                                contentPadding: EdgeInsets.zero,
                                title: Text(question.options[optionIndex]),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _result(List<CustomExamQuestion> questions) {
    final score = calculateCustomExamScore(questions, _answers);
    final unanswered = questions.length - _answers.length;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 500),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.emoji_events_outlined,
                size: 64,
                color: Colors.amber,
              ),
              const SizedBox(height: 12),
              Text(
                'আপনার নম্বর: $score / ${questions.length}',
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              if (unanswered > 0) ...[
                const SizedBox(height: 8),
                Text('উত্তর দেননি: $unansweredটি'),
              ],
              const SizedBox(height: 18),
              FilledButton(
                onPressed: () => showDialog<void>(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('উত্তর ও ব্যাখ্যা'),
                    content: SizedBox(
                      width: 600,
                      height: 450,
                      child: ListView.builder(
                        itemCount: questions.length,
                        itemBuilder: (context, index) {
                          final question = questions[index];
                          final selected = _answers[index];
                          final isCorrect = selected == question.answerIndex;
                          final yourAnswer = selected == null
                              ? 'উত্তর দেননি'
                              : question.options[selected];

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${index + 1}. ${question.question}',
                                  style: Theme.of(context).textTheme.titleSmall
                                      ?.copyWith(fontWeight: FontWeight.w700),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'আপনার উত্তর: $yourAnswer',
                                  style: TextStyle(
                                    color: isCorrect
                                        ? Colors.green
                                        : Colors.red,
                                  ),
                                ),
                                Text(
                                  'সঠিক উত্তর: '
                                  '${question.options[question.answerIndex]}',
                                  style: const TextStyle(color: Colors.green),
                                ),
                                if (question.explanation.isNotEmpty) ...[
                                  const SizedBox(height: 6),
                                  Text('ব্যাখ্যা: ${question.explanation}'),
                                ],
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('বন্ধ করুন'),
                      ),
                    ],
                  ),
                ),
                child: const Text('উত্তর ও ব্যাখ্যা দেখুন'),
              ),
              const SizedBox(height: 8),
              FilledButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('ফিরে যান'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CustomExamMessage extends StatelessWidget {
  final String message;

  const _CustomExamMessage({required this.message});

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Text(message, textAlign: TextAlign.center),
    ),
  );
}
