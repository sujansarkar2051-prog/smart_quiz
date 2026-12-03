import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'admin_config.dart';
import 'custom_exam_features.dart';
import 'custom_exam_models.dart';
import 'study_plan_models.dart';

class SixtyDayRoutineScreen extends StatelessWidget {
  final Widget? adminAuthAction;

  const SixtyDayRoutineScreen({super.key, this.adminAuthAction});

  DocumentReference<Map<String, dynamic>> get _plan =>
      FirebaseFirestore.instance.collection('study_plans').doc('shared_60_day');

  CollectionReference<Map<String, dynamic>> get _days =>
      _plan.collection('days');

  Future<void> _editDay(
    BuildContext context,
    int dayNumber,
    StudyPlanDay? existing,
  ) async {
    final topics = await showDialog<List<CustomExamTopic>>(
      context: context,
      builder: (_) => _EditStudyPlanDayDialog(
        dayNumber: dayNumber,
        initialTopics: existing?.topics ?? const [],
      ),
    );
    if (topics == null) return;

    try {
      final batch = FirebaseFirestore.instance.batch();
      batch.set(_plan, {
        'title': '৬০ দিনের পড়ার রুটিন',
        'durationDays': 60,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
      batch.set(_days.doc(_dayDocumentId(dayNumber)), {
        'dayNumber': dayNumber,
        'topics': topics.map((topic) => topic.toMap()).toList(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
      await batch.commit();
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('দিন ${_bengaliNumber(dayNumber)} সংরক্ষণ হয়েছে।'),
        ),
      );
    } on FirebaseException catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('রুটিন সংরক্ষণ করা যায়নি: ${error.message}')),
        );
      }
    }
  }

  void _openDayExam(BuildContext context, List<CustomExamTopic> topics) {
    Navigator.push<void>(
      context,
      MaterialPageRoute<void>(
        builder: (_) => CustomExamScreen(
          adminAuthAction: adminAuthAction,
          allowedTopics: topics,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('৬০ দিনের রুটিন'),
        actions: [?adminAuthAction],
      ),
      body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, authSnapshot) {
          final isAdmin = authSnapshot.data?.email == adminEmail;
          return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
            stream: _days.snapshots(),
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return _RoutineMessage(
                  message: '৬০ দিনের রুটিন লোড করা যায়নি: ${snapshot.error}',
                );
              }
              if (!snapshot.hasData) {
                return const Center(child: CircularProgressIndicator());
              }

              final days = <int, StudyPlanDay>{};
              final invalidDays = <String>[];
              for (final doc in snapshot.data!.docs) {
                try {
                  final day = StudyPlanDay.fromMap(doc.id, doc.data());
                  days[day.dayNumber] = day;
                } on FormatException catch (error) {
                  invalidDays.add('${doc.id}: ${error.message}');
                }
              }

              return Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 900),
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: 60 + (invalidDays.isEmpty ? 0 : 1),
                    itemBuilder: (context, index) {
                      if (index == 0 && invalidDays.isNotEmpty) {
                        return Card(
                          color: Theme.of(context).colorScheme.errorContainer,
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Text(
                              'কিছু রুটিন ডাটা পড়া যায়নি:\n'
                              '${invalidDays.join('\n')}',
                            ),
                          ),
                        );
                      }
                      final dayNumber =
                          index + 1 - (invalidDays.isEmpty ? 0 : 1);
                      final day = days[dayNumber];
                      return _dayCard(
                        context,
                        dayNumber,
                        day,
                        isAdmin: isAdmin,
                      );
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _dayCard(
    BuildContext context,
    int dayNumber,
    StudyPlanDay? day, {
    required bool isAdmin,
  }) {
    final topics = day?.topics ?? const <CustomExamTopic>[];
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ExpansionTile(
        leading: CircleAvatar(child: Text(_bengaliNumber(dayNumber))),
        title: Text('দিন ${_bengaliNumber(dayNumber)}'),
        subtitle: Text(
          topics.isEmpty
              ? 'এই দিনের অধ্যায় এখনো যোগ করা হয়নি'
              : '${_bengaliNumber(topics.length)}টি অধ্যায়',
        ),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        children: [
          if (topics.isNotEmpty)
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final topic in topics) Chip(label: Text(topic.label)),
              ],
            ),
          const SizedBox(height: 8),
          Wrap(
            alignment: WrapAlignment.end,
            spacing: 8,
            children: [
              if (isAdmin)
                OutlinedButton.icon(
                  onPressed: () => _editDay(context, dayNumber, day),
                  icon: const Icon(Icons.edit_outlined),
                  label: Text(topics.isEmpty ? 'অধ্যায় যোগ করুন' : 'সম্পাদনা'),
                ),
              if (topics.isNotEmpty)
                FilledButton.icon(
                  onPressed: () => _openDayExam(context, topics),
                  icon: const Icon(Icons.quiz_outlined),
                  label: const Text('এই অধ্যায়গুলো থেকে পরীক্ষা'),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _EditStudyPlanDayDialog extends StatefulWidget {
  final int dayNumber;
  final List<CustomExamTopic> initialTopics;

  const _EditStudyPlanDayDialog({
    required this.dayNumber,
    required this.initialTopics,
  });

  @override
  State<_EditStudyPlanDayDialog> createState() =>
      _EditStudyPlanDayDialogState();
}

class _EditStudyPlanDayDialogState extends State<_EditStudyPlanDayDialog> {
  late final Future<QuerySnapshot<Map<String, dynamic>>> _subjectsFuture =
      FirebaseFirestore.instance.collection('subjects').get();
  Future<QuerySnapshot<Map<String, dynamic>>>? _chaptersFuture;
  List<QueryDocumentSnapshot<Map<String, dynamic>>> _subjectDocs = [];
  List<QueryDocumentSnapshot<Map<String, dynamic>>> _chapterDocs = [];
  late final List<CustomExamTopic> _topics = [...widget.initialTopics];
  String? _subjectId;
  String? _chapterId;
  String? _errorMessage;

  String _name(QueryDocumentSnapshot<Map<String, dynamic>> doc) =>
      (doc.data()['name'] ?? doc.id).toString();

  CollectionReference<Map<String, dynamic>> _chapters(String subjectId) =>
      FirebaseFirestore.instance
          .collection('subjects')
          .doc(subjectId)
          .collection('chapters');

  void _selectSubject(String? subjectId) {
    setState(() {
      _subjectId = subjectId;
      _chapterId = null;
      _errorMessage = null;
      _chaptersFuture = subjectId == null ? null : _chapters(subjectId).get();
    });
  }

  void _addTopic() {
    final subjectId = _subjectId;
    final chapterId = _chapterId;
    if (subjectId == null || chapterId == null) {
      setState(() => _errorMessage = 'বিষয় ও অধ্যায়—দুটিই বেছে নিন।');
      return;
    }
    if (_topics.any(
      (topic) => topic.subjectId == subjectId && topic.chapterId == chapterId,
    )) {
      setState(() => _errorMessage = 'এই অধ্যায়টি ইতিমধ্যে যোগ করা হয়েছে।');
      return;
    }
    final subject = _subjectDocs.where((doc) => doc.id == subjectId);
    final chapter = _chapterDocs.where((doc) => doc.id == chapterId);
    if (subject.isEmpty || chapter.isEmpty) {
      setState(() => _errorMessage = 'বিষয় বা অধ্যায়ের তথ্য লোড হয়নি।');
      return;
    }
    setState(() {
      _topics.add(
        CustomExamTopic(
          subjectId: subjectId,
          subjectName: _name(subject.first),
          chapterId: chapterId,
          chapterName: _name(chapter.first),
        ),
      );
      _errorMessage = null;
    });
  }

  Widget _subjectPicker() {
    return FutureBuilder<QuerySnapshot<Map<String, dynamic>>>(
      future: _subjectsFuture,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Text('বিষয় লোড করা যায়নি: ${snapshot.error}');
        }
        if (!snapshot.hasData) {
          return const LinearProgressIndicator();
        }
        _subjectDocs = snapshot.data!.docs;
        return DropdownButtonFormField<String>(
          initialValue: _subjectId,
          decoration: const InputDecoration(
            labelText: 'বিষয়',
            border: OutlineInputBorder(),
          ),
          items: [
            for (final doc in _subjectDocs)
              DropdownMenuItem(value: doc.id, child: Text(_name(doc))),
          ],
          onChanged: _selectSubject,
        );
      },
    );
  }

  Widget _chapterPicker() {
    final future = _chaptersFuture;
    if (future == null) {
      return const InputDecorator(
        decoration: InputDecoration(
          labelText: 'অধ্যায়',
          border: OutlineInputBorder(),
        ),
        child: Text('আগে বিষয় বাছুন'),
      );
    }
    return FutureBuilder<QuerySnapshot<Map<String, dynamic>>>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Text('অধ্যায় লোড করা যায়নি: ${snapshot.error}');
        }
        if (!snapshot.hasData) {
          return const LinearProgressIndicator();
        }
        _chapterDocs = [...snapshot.data!.docs];
        _chapterDocs.sort((left, right) {
          final leftOrder = left.data()['order'];
          final rightOrder = right.data()['order'];
          if (leftOrder is num && rightOrder is num) {
            return leftOrder.compareTo(rightOrder);
          }
          return _name(left).compareTo(_name(right));
        });
        return DropdownButtonFormField<String>(
          initialValue: _chapterId,
          decoration: const InputDecoration(
            labelText: 'অধ্যায়',
            border: OutlineInputBorder(),
          ),
          items: [
            for (final doc in _chapterDocs)
              DropdownMenuItem(value: doc.id, child: Text(_name(doc))),
          ],
          onChanged: (value) => setState(() {
            _chapterId = value;
            _errorMessage = null;
          }),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('দিন ${_bengaliNumber(widget.dayNumber)}-এর অধ্যায়'),
      content: SizedBox(
        width: 520,
        height: 480,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _subjectPicker(),
            const SizedBox(height: 12),
            _chapterPicker(),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerRight,
              child: OutlinedButton.icon(
                onPressed: _addTopic,
                icon: const Icon(Icons.add),
                label: const Text('অধ্যায় যোগ করুন'),
              ),
            ),
            if (_errorMessage != null)
              Text(
                _errorMessage!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            const Divider(),
            Expanded(
              child: _topics.isEmpty
                  ? const Center(
                      child: Text('এখনো কোনো অধ্যায় যোগ করা হয়নি।'),
                    )
                  : ListView(
                      children: [
                        for (var index = 0; index < _topics.length; index++)
                          ListTile(
                            title: Text(_topics[index].label),
                            trailing: IconButton(
                              tooltip: 'বাদ দিন',
                              onPressed: () =>
                                  setState(() => _topics.removeAt(index)),
                              icon: const Icon(Icons.close),
                            ),
                          ),
                      ],
                    ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('বাতিল'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, [..._topics]),
          child: const Text('সংরক্ষণ'),
        ),
      ],
    );
  }
}

String _dayDocumentId(int dayNumber) =>
    'day_${dayNumber.toString().padLeft(2, '0')}';

String _bengaliNumber(int value) {
  const digits = '০১২৩৪৫৬৭৮৯';
  return value.toString().split('').map((digit) {
    final number = int.tryParse(digit);
    return number == null ? digit : digits[number];
  }).join();
}

class _RoutineMessage extends StatelessWidget {
  final String message;

  const _RoutineMessage({required this.message});

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Text(message, textAlign: TextAlign.center),
    ),
  );
}
