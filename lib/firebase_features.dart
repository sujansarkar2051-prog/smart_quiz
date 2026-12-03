import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import 'admin_config.dart';

class FirestoreExamCategoryScreen extends StatelessWidget {
  final String categoryId;
  final String title;
  final Widget? adminAuthAction;

  const FirestoreExamCategoryScreen({
    super.key,
    required this.categoryId,
    required this.title,
    this.adminAuthAction,
  });

  CollectionReference<Map<String, dynamic>> get _sets => FirebaseFirestore
      .instance
      .collection('exam_categories')
      .doc(categoryId)
      .collection('sets');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: [
          ?adminAuthAction,
          _AdminWriteAction(
            tooltip: 'কুইজ যোগ করুন',
            onPressed: () => _addQuizSet(context),
          ),
        ],
      ),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: _sets.snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return _FeatureError(
              message: 'কুইজ লোড করা যায়নি: ${snapshot.error}',
            );
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = [...snapshot.data!.docs];
          docs.sort(
            (left, right) => (left.data()['title'] ?? '').toString().compareTo(
              (right.data()['title'] ?? '').toString(),
            ),
          );
          if (docs.isEmpty) {
            return const _FeatureEmptyState(
              title: 'এখনো কোনো কুইজ নেই',
              message: 'অ্যাডমিন লগইন করে উপরের + বাটন থেকে কুইজ যোগ করুন।',
            );
          }

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 820),
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: docs.length,
                itemBuilder: (context, index) {
                  final doc = docs[index];
                  final data = doc.data();
                  final setTitle = (data['title'] ?? 'কুইজ').toString();
                  final description = (data['description'] ?? '').toString();
                  final count = data['questionCount'];
                  final details = [
                    if (description.isNotEmpty) description,
                    if (count is num) '$countটি প্রশ্ন',
                  ];
                  return Card(
                    child: ListTile(
                      leading: CircleAvatar(child: Text('${index + 1}')),
                      title: Text(setTitle),
                      subtitle: details.isEmpty
                          ? null
                          : Text(details.join('\n')),
                      isThreeLine: details.length > 1,
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => Navigator.push<void>(
                        context,
                        MaterialPageRoute<void>(
                          builder: (_) => FirestoreCategoryQuizScreen(
                            categoryTitle: title,
                            setId: doc.id,
                            setTitle: setTitle,
                            categoryId: categoryId,
                            adminAuthAction: adminAuthAction,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _addQuizSet(BuildContext context) async {
    final draft = await showDialog<_QuizSetDraft>(
      context: context,
      builder: (_) => const _AddQuizSetDialog(),
    );
    if (draft == null) return;

    try {
      final set = await _sets.add({
        'title': draft.title,
        'description': draft.description,
        'questionCount': 0,
        'createdAt': FieldValue.serverTimestamp(),
      });
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('কুইজ তৈরি হয়েছে।')));
      await Navigator.push<void>(
        context,
        MaterialPageRoute<void>(
          builder: (_) => FirestoreCategoryQuizScreen(
            categoryId: categoryId,
            categoryTitle: title,
            setId: set.id,
            setTitle: draft.title,
            adminAuthAction: adminAuthAction,
          ),
        ),
      );
    } on FirebaseException catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('কুইজ যোগ করা যায়নি: ${error.message}')),
        );
      }
    }
  }
}

class _QuizSetDraft {
  final String title;
  final String description;

  const _QuizSetDraft(this.title, this.description);
}

class _AddQuizSetDialog extends StatefulWidget {
  const _AddQuizSetDialog();

  @override
  State<_AddQuizSetDialog> createState() => _AddQuizSetDialogState();
}

class _AddQuizSetDialogState extends State<_AddQuizSetDialog> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('নতুন কুইজ যোগ করুন'),
      content: SizedBox(
        width: 420,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _titleController,
                autofocus: true,
                decoration: const InputDecoration(labelText: 'কুইজের নাম'),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'কুইজের নাম লিখুন'
                    : null,
              ),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(labelText: 'বর্ণনা (ঐচ্ছিক)'),
                maxLines: 2,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('বাতিল'),
        ),
        FilledButton(
          onPressed: () {
            if (!_formKey.currentState!.validate()) return;
            Navigator.pop(
              context,
              _QuizSetDraft(
                _titleController.text.trim(),
                _descriptionController.text.trim(),
              ),
            );
          },
          child: const Text('তৈরি করুন'),
        ),
      ],
    );
  }
}

class FirestoreCategoryQuizScreen extends StatefulWidget {
  final String categoryId;
  final String categoryTitle;
  final String setId;
  final String setTitle;
  final Widget? adminAuthAction;

  const FirestoreCategoryQuizScreen({
    super.key,
    required this.categoryId,
    required this.categoryTitle,
    required this.setId,
    required this.setTitle,
    this.adminAuthAction,
  });

  @override
  State<FirestoreCategoryQuizScreen> createState() =>
      _FirestoreCategoryQuizScreenState();
}

class _FirestoreCategoryQuizScreenState
    extends State<FirestoreCategoryQuizScreen> {
  late Future<List<FirestoreQuizQuestion>> _questions;
  int _index = 0;
  int _score = 0;
  int? _selectedIndex;

  @override
  void initState() {
    super.initState();
    _questions = _loadQuestions();
  }

  DocumentReference<Map<String, dynamic>> get _setReference => FirebaseFirestore
      .instance
      .collection('exam_categories')
      .doc(widget.categoryId)
      .collection('sets')
      .doc(widget.setId);

  CollectionReference<Map<String, dynamic>> get _questionCollection =>
      _setReference.collection('questions');

  Future<List<FirestoreQuizQuestion>> _loadQuestions() async {
    final result = await _questionCollection.get();
    return result.docs
        .map((doc) => FirestoreQuizQuestion.fromMap(doc.data()))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.setTitle),
        actions: [
          if (widget.adminAuthAction != null) widget.adminAuthAction!,
          _AdminWriteAction(
            tooltip: 'প্রশ্ন যোগ করুন',
            onPressed: _addQuestion,
          ),
        ],
      ),
      body: FutureBuilder<List<FirestoreQuizQuestion>>(
        future: _questions,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return _FeatureError(
              message: 'প্রশ্ন লোড করা যায়নি: ${snapshot.error}',
            );
          }
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          final questions = snapshot.data ?? const <FirestoreQuizQuestion>[];
          if (questions.isEmpty) {
            return const _FeatureEmptyState(
              title: 'এই কুইজে কোনো প্রশ্ন নেই',
              message: 'অ্যাডমিন লগইন করে উপরের + বাটন থেকে প্রশ্ন যোগ করুন।',
            );
          }
          if (_index >= questions.length) return _result(questions.length);
          return _questionView(questions[_index], questions.length);
        },
      ),
    );
  }

  Future<void> _addQuestion() async {
    final draft = await showDialog<_QuizQuestionDraft>(
      context: context,
      builder: (_) => const _AddQuizQuestionDialog(),
    );
    if (draft == null) return;

    try {
      final batch = FirebaseFirestore.instance.batch();
      batch.set(_questionCollection.doc(), {
        'question': draft.question,
        'options': draft.options,
        'answerIndex': draft.answerIndex,
        'explanation': draft.explanation,
        'createdAt': FieldValue.serverTimestamp(),
      });
      batch.update(_setReference, {'questionCount': FieldValue.increment(1)});
      await batch.commit();
      if (!mounted) return;
      setState(() {
        _questions = _loadQuestions();
        _index = 0;
        _score = 0;
        _selectedIndex = null;
      });
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('প্রশ্ন যোগ হয়েছে।')));
    } on FirebaseException catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('প্রশ্ন যোগ করা যায়নি: ${error.message}')),
        );
      }
    }
  }

  Widget _questionView(FirestoreQuizQuestion question, int total) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 760),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              LinearProgressIndicator(value: (_index + 1) / total),
              const SizedBox(height: 12),
              Text(
                '${widget.categoryTitle} · প্রশ্ন ${_index + 1}/$total',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 18),
              Text(
                question.question,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              for (
                var optionIndex = 0;
                optionIndex < question.options.length;
                optionIndex++
              )
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: _answerButton(question, optionIndex),
                ),
              if (_selectedIndex != null) ...[
                const SizedBox(height: 8),
                Text(
                  question.explanation,
                  style: const TextStyle(color: Colors.blueGrey),
                ),
                const Spacer(),
                FilledButton(
                  onPressed: () => setState(() {
                    _index++;
                    _selectedIndex = null;
                  }),
                  child: Text(
                    _index + 1 == total ? 'ফলাফল দেখুন' : 'পরের প্রশ্ন',
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _answerButton(FirestoreQuizQuestion question, int index) {
    final selected = _selectedIndex == index;
    final isCorrect = index == question.answerIndex;
    final background = _selectedIndex == null
        ? null
        : isCorrect
        ? Colors.green.shade100
        : selected
        ? Colors.red.shade100
        : null;

    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        alignment: Alignment.centerLeft,
        backgroundColor: background,
        padding: const EdgeInsets.all(14),
      ),
      onPressed: _selectedIndex != null
          ? null
          : () => setState(() {
              _selectedIndex = index;
              if (index == question.answerIndex) _score++;
            }),
      child: Text(question.options[index]),
    );
  }

  Widget _result(int total) {
    return Center(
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
            'আপনার ফলাফল: $_score / $total',
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 18),
          FilledButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('ফিরে যান'),
          ),
        ],
      ),
    );
  }
}

class _QuizQuestionDraft {
  final String question;
  final List<String> options;
  final int answerIndex;
  final String explanation;

  const _QuizQuestionDraft({
    required this.question,
    required this.options,
    required this.answerIndex,
    required this.explanation,
  });
}

class _AddQuizQuestionDialog extends StatefulWidget {
  const _AddQuizQuestionDialog();

  @override
  State<_AddQuizQuestionDialog> createState() => _AddQuizQuestionDialogState();
}

class _AddQuizQuestionDialogState extends State<_AddQuizQuestionDialog> {
  static const _optionLabels = ['A', 'B', 'C', 'D'];

  final _formKey = GlobalKey<FormState>();
  final _questionController = TextEditingController();
  final _optionControllers = List.generate(4, (_) => TextEditingController());
  final _explanationController = TextEditingController();
  int _answerIndex = 0;

  @override
  void dispose() {
    _questionController.dispose();
    for (final controller in _optionControllers) {
      controller.dispose();
    }
    _explanationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('নতুন প্রশ্ন যোগ করুন'),
      content: SizedBox(
        width: 520,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: _questionController,
                  autofocus: true,
                  decoration: const InputDecoration(labelText: 'প্রশ্ন'),
                  maxLines: 2,
                  validator: (value) => value == null || value.trim().isEmpty
                      ? 'প্রশ্ন লিখুন'
                      : null,
                ),
                const SizedBox(height: 8),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text('অপশন লিখে সঠিক উত্তরের বাটনটি নির্বাচন করুন'),
                ),
                for (var index = 0; index < _optionControllers.length; index++)
                  TextFormField(
                    controller: _optionControllers[index],
                    decoration: InputDecoration(
                      labelText: 'অপশন ${_optionLabels[index]}',
                    ),
                    validator: (value) => value == null || value.trim().isEmpty
                        ? 'অপশন লিখুন'
                        : null,
                  ),
                const SizedBox(height: 8),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text('সঠিক উত্তর নির্বাচন করুন'),
                ),
                const SizedBox(height: 6),
                SegmentedButton<int>(
                  segments: [
                    for (var index = 0; index < _optionLabels.length; index++)
                      ButtonSegment<int>(
                        value: index,
                        label: Text(_optionLabels[index]),
                      ),
                  ],
                  selected: {_answerIndex},
                  onSelectionChanged: (selection) =>
                      setState(() => _answerIndex = selection.first),
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _explanationController,
                  decoration: const InputDecoration(
                    labelText: 'ব্যাখ্যা (ঐচ্ছিক)',
                  ),
                  maxLines: 2,
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('বাতিল'),
        ),
        FilledButton(
          onPressed: () {
            if (!_formKey.currentState!.validate()) return;
            Navigator.pop(
              context,
              _QuizQuestionDraft(
                question: _questionController.text.trim(),
                options: _optionControllers
                    .map((controller) => controller.text.trim())
                    .toList(),
                answerIndex: _answerIndex,
                explanation: _explanationController.text.trim(),
              ),
            );
          },
          child: const Text('প্রশ্ন সংরক্ষণ'),
        ),
      ],
    );
  }
}

class FirestoreQuizQuestion {
  final String question;
  final List<String> options;
  final int answerIndex;
  final String explanation;

  const FirestoreQuizQuestion({
    required this.question,
    required this.options,
    required this.answerIndex,
    required this.explanation,
  });

  factory FirestoreQuizQuestion.fromMap(Map<String, dynamic> data) {
    final rawQuestion = data['question'];
    final rawOptions = data['options'];
    final rawAnswer = data['answerIndex'];
    if (rawQuestion is! String ||
        rawQuestion.trim().isEmpty ||
        rawOptions is! List ||
        rawOptions.length < 2 ||
        rawOptions.any((option) => option is! String) ||
        rawAnswer is! num ||
        rawAnswer % 1 != 0) {
      throw const FormatException(
        'Question documents need question, at least two options, and numeric answerIndex fields.',
      );
    }

    final question = rawQuestion.trim();
    final options = List<String>.from(rawOptions);
    final answerIndex = rawAnswer.toInt();
    if (answerIndex < 0 || answerIndex >= options.length) {
      throw const FormatException('answerIndex is outside the options list.');
    }

    return FirestoreQuizQuestion(
      question: question,
      options: options,
      answerIndex: answerIndex,
      explanation: (data['explanation'] ?? '').toString(),
    );
  }
}

class FirestoreRoutineScreen extends StatefulWidget {
  const FirestoreRoutineScreen({super.key});

  @override
  State<FirestoreRoutineScreen> createState() => _FirestoreRoutineScreenState();
}

class _FirestoreRoutineScreenState extends State<FirestoreRoutineScreen> {
  static const _days = [
    'সব দিন',
    'শনিবার',
    'রবিবার',
    'সোমবার',
    'মঙ্গলবার',
    'বুধবার',
    'বৃহস্পতিবার',
    'শুক্রবার',
  ];

  String _selectedDay = 'সব দিন';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('রুটিন')),
      body: Column(
        children: [
          SizedBox(
            height: 56,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              scrollDirection: Axis.horizontal,
              itemCount: _days.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) => Center(
                child: ChoiceChip(
                  label: Text(_days[index]),
                  selected: _selectedDay == _days[index],
                  onSelected: (_) =>
                      setState(() => _selectedDay = _days[index]),
                ),
              ),
            ),
          ),
          Expanded(
            child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
              stream: FirebaseFirestore.instance
                  .collection('study_routines')
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return _FeatureError(
                    message: 'রুটিন লোড করা যায়নি: ${snapshot.error}',
                  );
                }
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final docs = snapshot.data!.docs.where((doc) {
                  return _selectedDay == 'সব দিন' ||
                      doc.data()['day'] == _selectedDay;
                }).toList();
                if (docs.isEmpty) {
                  return const _FeatureEmptyState(
                    title: 'এই দিনের কোনো রুটিন নেই',
                    message: 'Firebase Console-এর study_routines collection-এ day, subject, startTime ও description যোগ করুন।',
                  );
                }
                docs.sort(
                  (left, right) => (left.data()['startTime'] ?? '')
                      .toString()
                      .compareTo((right.data()['startTime'] ?? '').toString()),
                );
                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    final data = docs[index].data();
                    return Card(
                      child: ListTile(
                        leading: CircleAvatar(child: Text('${index + 1}')),
                        title: Text(
                          (data['subject'] ?? data['title'] ?? 'পড়াশোনা')
                              .toString(),
                        ),
                        subtitle: Text(
                          [
                            if ((data['day'] ?? '').toString().isNotEmpty)
                              data['day'].toString(),
                            if ((data['startTime'] ?? '').toString().isNotEmpty)
                              data['startTime'].toString(),
                            if ((data['description'] ?? '')
                                .toString()
                                .isNotEmpty)
                              data['description'].toString(),
                          ].join(' · '),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class FirestoreSearchScreen extends StatefulWidget {
  final void Function(String subjectId, String subjectName) onOpenSubject;
  final void Function(String categoryId, String title) onOpenCategory;
  final void Function(String type, String title) onOpenMedia;

  const FirestoreSearchScreen({
    super.key,
    required this.onOpenSubject,
    required this.onOpenCategory,
    required this.onOpenMedia,
  });

  @override
  State<FirestoreSearchScreen> createState() => _FirestoreSearchScreenState();
}

class _FirestoreSearchScreenState extends State<FirestoreSearchScreen> {
  Future<List<_SearchResult>>? _searchFuture;

  Future<List<_SearchResult>> _search(String query) async {
    final results = await Future.wait([
      FirebaseFirestore.instance.collection('subjects').get(),
      FirebaseFirestore.instance.collection('exam_categories').get(),
      FirebaseFirestore.instance.collection('study_media').get(),
    ]);
    final hits = <_SearchResult>[];

    for (final doc in results[0].docs) {
      final name = (doc.data()['name'] ?? '').toString();
      if (name.toLowerCase().contains(query)) {
        hits.add(
          _SearchResult(name, 'বিষয়', Icons.menu_book, 'subject', doc.id),
        );
      }
    }
    for (final doc in results[1].docs) {
      final title = (doc.data()['title'] ?? doc.id).toString();
      if (title.toLowerCase().contains(query)) {
        hits.add(
          _SearchResult(
            title,
            'Exam Section',
            Icons.quiz_outlined,
            'category',
            doc.id,
          ),
        );
      }
    }
    for (final doc in results[2].docs) {
      final data = doc.data();
      final title = (data['title'] ?? '').toString();
      if (title.toLowerCase().contains(query)) {
        hits.add(
          _SearchResult(
            title,
            (data['type'] ?? 'study_media').toString(),
            Icons.play_circle_outline,
            (data['type'] ?? '').toString(),
            doc.id,
          ),
        );
      }
    }
    return hits;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('স্মার্ট সার্চ')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  autofocus: true,
                  onChanged: (value) {
                    final query = value.trim().toLowerCase();
                    setState(() {
                      _searchFuture = query.length < 2 ? null : _search(query);
                    });
                  },
                  decoration: const InputDecoration(
                    hintText: 'বিষয় বা কনটেন্ট খুঁজুন',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              Expanded(
                child: _searchFuture == null
                    ? const _FeatureEmptyState(
                        title: 'সার্চ শুরু করুন',
                        message:
                            'কমপক্ষে ২টি অক্ষর লিখে বিষয় বা কনটেন্ট খুঁজুন।',
                      )
                    : FutureBuilder<List<_SearchResult>>(
                        future: _searchFuture,
                        builder: (context, snapshot) {
                          if (snapshot.hasError) {
                            return _FeatureError(
                              message: 'সার্চ করা যায়নি: ${snapshot.error}',
                            );
                          }
                          if (!snapshot.hasData) {
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          }
                          final results = snapshot.data!;
                          if (results.isEmpty) {
                            return const _FeatureEmptyState(
                              title: 'কোনো ফলাফল নেই',
                              message: 'অন্য শব্দ দিয়ে আবার চেষ্টা করুন।',
                            );
                          }
                          return ListView.builder(
                            itemCount: results.length,
                            itemBuilder: (context, index) {
                              final result = results[index];
                              return ListTile(
                                leading: Icon(result.icon),
                                title: Text(result.title),
                                subtitle: Text(result.subtitle),
                                trailing: const Icon(Icons.chevron_right),
                                onTap: () {
                                  switch (result.route) {
                                    case 'subject':
                                      widget.onOpenSubject(
                                        result.id,
                                        result.title,
                                      );
                                    case 'category':
                                      widget.onOpenCategory(
                                        result.id,
                                        result.title,
                                      );
                                    default:
                                      widget.onOpenMedia(
                                        result.route,
                                        result.title,
                                      );
                                  }
                                },
                              );
                            },
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SearchResult {
  final String title;
  final String subtitle;
  final IconData icon;
  final String route;
  final String id;

  const _SearchResult(
    this.title,
    this.subtitle,
    this.icon,
    this.route,
    this.id,
  );
}

class FirestoreMediaLibraryScreen extends StatelessWidget {
  final String type;
  final String title;

  const FirestoreMediaLibraryScreen({
    super.key,
    required this.type,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: FirebaseFirestore.instance
            .collection('study_media')
            .where('type', isEqualTo: type)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return _FeatureError(
              message: 'মিডিয়া লোড করা যায়নি: ${snapshot.error}',
            );
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final docs = snapshot.data!.docs;
          if (docs.isEmpty) {
            return _FeatureEmptyState(
              title: 'এখনো কোনো ${_typeLabel(type)} নেই',
              message:
                  'Firebase Console-এ study_media collection-এ type="$type", title, category এবং storagePath দিয়ে ডাটা যোগ করুন।',
            );
          }
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1000),
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: docs.length,
                itemBuilder: (context, index) {
                  final data = docs[index].data();
                  final itemTitle = (data['title'] ?? 'কনটেন্ট').toString();
                  final category = (data['category'] ?? '').toString();
                  final description = (data['description'] ?? '').toString();
                  final duration = data['durationSeconds'];
                  final detail = [
                    if (category.isNotEmpty) category,
                    if (duration is num && (type == 'video' || type == 'audio'))
                      _formatMediaDuration(duration.toInt()),
                    if (description.isNotEmpty) description,
                  ].join(' · ');
                  return Card(
                    child: ListTile(
                      leading: CircleAvatar(child: Icon(_mediaIcon(type))),
                      title: Text(itemTitle),
                      subtitle: Text(
                        detail.isEmpty ? _typeLabel(type) : detail,
                      ),
                      trailing: const Icon(Icons.open_in_new),
                      onTap: () => _openMedia(context, data),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _openMedia(
    BuildContext context,
    Map<String, dynamic> data,
  ) async {
    final storagePath = (data['storagePath'] ?? '').toString().trim();
    final directUrl = (data['url'] ?? '').toString().trim();
    if (storagePath.isEmpty && directUrl.isEmpty) {
      _showMessage(context, 'এই কনটেন্টে storagePath বা url দেওয়া নেই।');
      return;
    }

    try {
      final url = storagePath.isNotEmpty
          ? await _storageReference(storagePath).getDownloadURL()
          : directUrl;
      final uri = Uri.tryParse(url);
      if (uri == null || !uri.hasScheme) {
        if (context.mounted) {
          _showMessage(context, 'এই কনটেন্টের URL সঠিক নয়।');
        }
        return;
      }
      final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!opened && context.mounted) {
        _showMessage(context, 'ফাইল খোলা যায়নি: URL launcher ব্যর্থ হয়েছে।');
      }
    } on FirebaseException catch (error) {
      if (context.mounted) {
        _showMessage(context, 'Storage থেকে ফাইল আনা যায়নি: ${error.message}');
      }
    } on PlatformException catch (error) {
      if (context.mounted) {
        _showMessage(context, 'ফাইল খোলা যায়নি: ${error.message}');
      }
    }
  }

  Reference _storageReference(String path) {
    return path.startsWith('gs://')
        ? FirebaseStorage.instance.refFromURL(path)
        : FirebaseStorage.instance.ref(path);
  }

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }
}

class FirestoreDiscussionScreen extends StatelessWidget {
  const FirestoreDiscussionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('আলোচনা পোস্ট')),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: FirebaseFirestore.instance
            .collection('discussion_posts')
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return _FeatureError(
              message: 'আলোচনা লোড করা যায়নি: ${snapshot.error}',
            );
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final docs = snapshot.data!.docs;
          if (docs.isEmpty) {
            return const _FeatureEmptyState(
              title: 'এখনো কোনো আলোচনা নেই',
              message: 'Firebase Console-এ discussion_posts collection-এ title, content এবং author দিয়ে পোস্ট যোগ করুন।',
            );
          }
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 820),
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: docs.length,
                itemBuilder: (context, index) {
                  final doc = docs[index];
                  final data = doc.data();
                  return Card(
                    child: ListTile(
                      leading: const CircleAvatar(
                        child: Icon(Icons.forum_outlined),
                      ),
                      title: Text((data['title'] ?? 'আলোচনা').toString()),
                      subtitle: Text(
                        '${(data['author'] ?? '').toString()} · ${(data['content'] ?? '').toString()}',
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => Navigator.push<void>(
                        context,
                        MaterialPageRoute<void>(
                          builder: (_) => _FirestoreDiscussionDetailScreen(
                            postId: doc.id,
                            title: (data['title'] ?? 'আলোচনা').toString(),
                            content: (data['content'] ?? '').toString(),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}

class _FirestoreDiscussionDetailScreen extends StatelessWidget {
  final String postId;
  final String title;
  final String content;

  const _FirestoreDiscussionDetailScreen({
    required this.postId,
    required this.title,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Text(content, style: const TextStyle(fontSize: 17)),
          ),
          const Divider(height: 1),
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'মন্তব্য',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
              stream: FirebaseFirestore.instance
                  .collection('discussion_posts')
                  .doc(postId)
                  .collection('comments')
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return _FeatureError(
                    message: 'মন্তব্য লোড করা যায়নি: ${snapshot.error}',
                  );
                }
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final docs = snapshot.data!.docs;
                if (docs.isEmpty) {
                  return const _FeatureEmptyState(
                    title: 'কোনো মন্তব্য নেই',
                    message: 'নতুন মন্তব্য Firebase Console থেকে যোগ করুন।',
                  );
                }
                return ListView(
                  children: [
                    for (final doc in docs)
                      ListTile(
                        leading: const CircleAvatar(
                          child: Icon(Icons.person_outline),
                        ),
                        title: Text((doc.data()['author'] ?? '').toString()),
                        subtitle: Text(
                          (doc.data()['content'] ?? '').toString(),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class FirestoreStudyGroupsScreen extends StatelessWidget {
  const FirestoreStudyGroupsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('স্টাডি গ্রুপ')),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: FirebaseFirestore.instance
            .collection('study_groups')
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return _FeatureError(
              message: 'স্টাডি গ্রুপ লোড করা যায়নি: ${snapshot.error}',
            );
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final docs = snapshot.data!.docs;
          if (docs.isEmpty) {
            return const _FeatureEmptyState(
              title: 'এখনো কোনো স্টাডি গ্রুপ নেই',
              message: 'Firebase Console-এ study_groups collection-এ name, description ও memberCount দিয়ে গ্রুপ যোগ করুন।',
            );
          }
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 820),
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: docs.length,
                itemBuilder: (context, index) {
                  final data = docs[index].data();
                  final members = data['memberCount'];
                  return Card(
                    child: ListTile(
                      leading: const CircleAvatar(
                        child: Icon(Icons.groups_outlined),
                      ),
                      title: Text((data['name'] ?? 'স্টাডি গ্রুপ').toString()),
                      subtitle: Text(
                        [
                          (data['description'] ?? '').toString(),
                          if (members is num) '$members জন সদস্য',
                        ].where((part) => part.isNotEmpty).join(' · '),
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}

class _AdminWriteAction extends StatelessWidget {
  final String tooltip;
  final VoidCallback onPressed;

  const _AdminWriteAction({required this.tooltip, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, authSnapshot) {
        final user = authSnapshot.data;
        if (user?.email != adminEmail) return const SizedBox.shrink();

        return IconButton(
          tooltip: tooltip,
          onPressed: onPressed,
          icon: const Icon(Icons.add),
        );
      },
    );
  }
}

class _FeatureEmptyState extends StatelessWidget {
  final String title;
  final String message;

  const _FeatureEmptyState({required this.title, required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.inbox_outlined, size: 46, color: Colors.blueGrey),
            const SizedBox(height: 12),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Text(message, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

class _FeatureError extends StatelessWidget {
  final String message;

  const _FeatureError({required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Text(
          message,
          textAlign: TextAlign.center,
          style: TextStyle(color: Theme.of(context).colorScheme.error),
        ),
      ),
    );
  }
}

IconData _mediaIcon(String type) => switch (type) {
  'video' => Icons.play_circle_outline,
  'audio' => Icons.headphones,
  'pdf' => Icons.picture_as_pdf_outlined,
  _ => Icons.insert_drive_file_outlined,
};

String _typeLabel(String type) => switch (type) {
  'video' => 'ভিডিও',
  'audio' => 'অডিও',
  'pdf' => 'PDF',
  _ => 'কনটেন্ট',
};

String _formatMediaDuration(int seconds) {
  final minutes = seconds ~/ 60;
  final remainingSeconds = seconds % 60;
  return '$minutes:${remainingSeconds.toString().padLeft(2, '0')}';
}
