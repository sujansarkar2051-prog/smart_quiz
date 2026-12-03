import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'admin_config.dart';
import 'bangla_grammar_topics.dart';
import 'bangla_pronunciation_questions.dart';
import 'custom_exam_features.dart';
import 'firebase_options.dart';
import 'firebase_features.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const QuizApp());
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Quiz',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const PortalDashboardScreen(),
    );
  }
}

class Question {
  final String question;
  final List<String> options;
  final int answerIndex;
  final String explanation;

  const Question({
    required this.question,
    required this.options,
    required this.answerIndex,
    required this.explanation,
  });

  factory Question.fromMap(Map<String, dynamic> map) => Question(
    question: (map['question'] ?? '').toString(),
    options: List<String>.from(map['options'] ?? const <String>[]),
    answerIndex: ((map['answerIndex'] ?? 0) as num).toInt(),
    explanation: (map['explanation'] ?? '').toString(),
  );
}

class AdminAuthButton extends StatefulWidget {
  const AdminAuthButton({super.key});

  @override
  State<AdminAuthButton> createState() => _AdminAuthButtonState();
}

class _AdminAuthButtonState extends State<AdminAuthButton> {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        final user = snapshot.data;
        final isAdmin = user?.email == adminEmail;
        if (!isAdmin) {
          return const SizedBox.shrink();
        }
        return IconButton(
          tooltip: 'লগআউট',
          onPressed: () async {
            try {
              await FirebaseAuth.instance.signOut();
            } on FirebaseAuthException catch (error) {
              if (!context.mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('লগআউট করা যায়নি: ${error.message}')),
              );
            }
          },
          icon: const Icon(Icons.logout),
        );
      },
    );
  }
}

class AdminOnly extends StatelessWidget {
  final Widget child;

  const AdminOnly({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, authSnapshot) {
        if (authSnapshot.hasError) {
          return Tooltip(
            message: 'অ্যাডমিন লগইন যাচাই করা যায়নি: ${authSnapshot.error}',
            child: const Icon(Icons.error_outline),
          );
        }
        final user = authSnapshot.data;
        return user != null && user.email == adminEmail
            ? child
            : const SizedBox.shrink();
      },
    );
  }
}

class AdminLoginDialog extends StatefulWidget {
  const AdminLoginDialog({super.key});

  @override
  State<AdminLoginDialog> createState() => _AdminLoginDialogState();
}

class _AdminLoginDialogState extends State<AdminLoginDialog> {
  final _emailController = TextEditingController(text: adminEmail);
  final _passwordController = TextEditingController();
  bool _isSigningIn = false;
  String? _errorMessage;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _signIn() async {
    setState(() {
      _isSigningIn = true;
      _errorMessage = null;
    });

    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );
      if (mounted) Navigator.pop(context);
    } on FirebaseAuthException catch (error) {
      if (mounted) {
        setState(() {
          _errorMessage = 'লগইন করা যায়নি: ${error.message ?? error.code}';
        });
      }
    } finally {
      if (mounted) {
        setState(() => _isSigningIn = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('অ্যাডমিন লগইন'),
      content: SizedBox(
        width: 360,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(labelText: 'ইমেইল'),
            ),
            TextField(
              controller: _passwordController,
              obscureText: true,
              onSubmitted: (_) => _signIn(),
              decoration: const InputDecoration(labelText: 'পাসওয়ার্ড'),
            ),
            if (_errorMessage != null) ...[
              const SizedBox(height: 12),
              Text(
                _errorMessage!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isSigningIn ? null : () => Navigator.pop(context),
          child: const Text('বাতিল'),
        ),
        FilledButton(
          onPressed: _isSigningIn ? null : _signIn,
          child: _isSigningIn
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text('লগইন'),
        ),
      ],
    );
  }
}

class PortalDashboardScreen extends StatefulWidget {
  const PortalDashboardScreen({super.key});

  @override
  State<PortalDashboardScreen> createState() => _PortalDashboardScreenState();
}

class _PortalDashboardScreenState extends State<PortalDashboardScreen> {
  static const _navItems = <_PortalNavItem>[
    _PortalNavItem('হোম', Icons.home_outlined),
    _PortalNavItem('আমার বিষয়', Icons.menu_book_outlined),
    _PortalNavItem('রুটিন', Icons.calendar_month_outlined),
    _PortalNavItem('স্মার্ট সার্চ', Icons.search),
    _PortalNavItem('প্যাকেজ', Icons.workspace_premium_outlined),
  ];

  static const _studyItems = <_PortalStudyItem>[
    _PortalStudyItem('ভিডিও সেকশন', Icons.play_circle_outline),
    _PortalStudyItem('PDF সেকশন', Icons.picture_as_pdf_outlined),
    _PortalStudyItem('আলোচনা পোস্ট', Icons.forum_outlined),
    _PortalStudyItem('অডিও সেকশন', Icons.volume_up_outlined),
    _PortalStudyItem('স্টাডি গ্রুপ', Icons.groups_outlined),
    _PortalStudyItem('প্র্যাকটিস', Icons.task_alt_outlined),
  ];

  static const _examItems = <_PortalStudyItem>[
    _PortalStudyItem('প্রশ্ন ব্যাংক', Icons.quiz_outlined),
    _PortalStudyItem('জব সলিউশন', Icons.work_outline),
    _PortalStudyItem('বিষয়', Icons.menu_book_outlined),
    _PortalStudyItem('নিজেই প্রশ্ন তৈরি করুন', Icons.assignment_add),
    _PortalStudyItem('শিক্ষক নিবন্ধন', Icons.school_outlined),
    _PortalStudyItem('ব্যাংক প্রিপারেশন', Icons.account_balance_outlined),
    _PortalStudyItem('বিসিএস প্রশ্ন ব্যাংক', Icons.library_books_outlined),
  ];

  int _selectedNav = 0;

  void _showComingSoon(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$feature ফিচারটি এখনো যোগ করা হয়নি')),
    );
  }

  void _onNavigationTap(
    BuildContext context,
    int index, {
    required bool closeDrawer,
  }) {
    final rootContext = this.context;
    if (closeDrawer) Navigator.pop(context);
    setState(() => _selectedNav = index);

    if (index == 0) return;
    if (index == 1) {
      Navigator.push<void>(
        rootContext,
        MaterialPageRoute<void>(builder: (_) => const SubjectScreen()),
      );
      return;
    }
    if (index == 2) {
      Navigator.push<void>(
        rootContext,
        MaterialPageRoute<void>(builder: (_) => const FirestoreRoutineScreen()),
      );
      return;
    }
    if (index == 3) {
      Navigator.push<void>(
        rootContext,
        MaterialPageRoute<void>(
          builder: (_) => FirestoreSearchScreen(
            onOpenSubject: (subjectId, subjectName) => Navigator.push<void>(
              rootContext,
              MaterialPageRoute<void>(
                builder: (_) => ChapterScreen(
                  subjectId: subjectId,
                  subjectName: subjectName,
                ),
              ),
            ),
            onOpenCategory: (categoryId, title) =>
                _openFirestoreCategory(rootContext, categoryId, title),
            onOpenMedia: (type, title) =>
                _openMediaLibrary(rootContext, type, title),
          ),
        ),
      );
      return;
    }
    if (index == 4) {
      Navigator.push<void>(
        rootContext,
        MaterialPageRoute<void>(builder: (_) => const PackageScreen()),
      );
      return;
    }
    _showComingSoon(rootContext, _navItems[index].label);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final wideLayout = constraints.maxWidth >= 900;
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: wideLayout
              ? null
              : AppBar(
                  title: const _PortalBrand(),
                  leading: Builder(
                    builder: (context) => IconButton(
                      tooltip: 'মেনু',
                      onPressed: () => Scaffold.of(context).openDrawer(),
                      icon: const Icon(Icons.menu),
                    ),
                  ),
                  actions: const [AdminAuthButton(), SizedBox(width: 8)],
                ),
          drawer: wideLayout
              ? null
              : Drawer(child: _sidebar(context, closeDrawer: true)),
          body: wideLayout
              ? Row(
                  children: [
                    SizedBox(
                      width: 250,
                      child: _sidebar(context, closeDrawer: false),
                    ),
                    const VerticalDivider(width: 1),
                    Expanded(child: _dashboardBody(wideLayout: true)),
                  ],
                )
              : _dashboardBody(wideLayout: false),
        );
      },
    );
  }

  Widget _sidebar(BuildContext context, {required bool closeDrawer}) {
    return ColoredBox(
      color: Colors.white,
      child: Column(
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 20, 12, 24),
            child: Align(
              alignment: Alignment.centerLeft,
              child: _PortalBrand(),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              itemCount: _navItems.length,
              itemBuilder: (context, index) {
                final item = _navItems[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Material(
                    color: Colors.transparent,
                    child: ListTile(
                      selected: _selectedNav == index,
                      selectedColor: const Color(0xFF2445B8),
                      selectedTileColor: const Color(0xFFE5ECFF),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      leading: Icon(item.icon),
                      title: Text(item.label),
                      onTap: () => _onNavigationTap(
                        context,
                        index,
                        closeDrawer: closeDrawer,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const Divider(height: 1),
          const Padding(
            padding: EdgeInsets.all(16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Smart Quiz',
                style: TextStyle(color: Colors.blueGrey, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _dashboardBody({required bool wideLayout}) {
    return Column(
      children: [
        if (wideLayout)
          Container(
            height: 64,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: Color(0xFFE7E7E7))),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  tooltip: 'নোটিফিকেশন',
                  onPressed: () => _showNotifications(context),
                  icon: const Icon(Icons.notifications_none),
                ),
                const AdminAuthButton(),
                const SizedBox(width: 12),
                const CircleAvatar(
                  radius: 18,
                  child: Icon(Icons.person_outline, size: 20),
                ),
              ],
            ),
          ),
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(wideLayout ? 32 : 16),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1400),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _sectionHeader('Exam Section'),
                    const SizedBox(height: 14),
                    _examSection(),
                    const SizedBox(height: 30),
                    _sectionHeader('Study Section'),
                    const SizedBox(height: 14),
                    _studySection(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _sectionHeader(String title) {
    return Container(
      height: 38,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: const Color(0xFF293CB8),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _examSection() {
    return _responsiveGrid(
      itemCount: _examItems.length,
      itemBuilder: (context, index) {
        final item = _examItems[index];
        return _portalTile(
          icon: item.icon,
          title: item.label,
          onTap: () => _openExamCategory(context, item.label),
        );
      },
    );
  }

  void _openExamCategory(BuildContext context, String category) {
    if (category == 'বিষয়') {
      Navigator.push<void>(
        context,
        MaterialPageRoute<void>(builder: (_) => const SubjectScreen()),
      );
      return;
    }
    if (category == 'নিজেই প্রশ্ন তৈরি করুন') {
      Navigator.push<void>(
        context,
        MaterialPageRoute<void>(
          builder: (_) =>
              const CustomExamScreen(adminAuthAction: AdminAuthButton()),
        ),
      );
      return;
    }
    final categoryId = switch (category) {
      'প্রশ্ন ব্যাংক' => 'question_bank',
      'জব সলিউশন' => 'job_solutions',
      'শিক্ষক নিয়োগ ও নিবন্ধন' => 'teacher_recruitment_and_registration',
      'ব্যাংক প্রিপারেশন' => 'bank_preparation',
      'বিসিএস প্রশ্ন ব্যাংক' => 'bcs_question_bank',
      'প্র্যাকটিস' => 'practice',
      _ => category,
    };
    _openFirestoreCategory(context, categoryId, category);
  }

  void _openFirestoreCategory(
    BuildContext context,
    String categoryId,
    String title,
  ) {
    Navigator.push<void>(
      context,
      MaterialPageRoute<void>(
        builder: (_) => FirestoreExamCategoryScreen(
          categoryId: categoryId,
          title: title,
          adminAuthAction: const AdminAuthButton(),
        ),
      ),
    );
  }

  void _openMediaLibrary(BuildContext context, String type, String title) {
    Navigator.push<void>(
      context,
      MaterialPageRoute<void>(
        builder: (_) => FirestoreMediaLibraryScreen(type: type, title: title),
      ),
    );
  }

  void _openStudyFeature(BuildContext context, String feature) {
    final screen = switch (feature) {
      'ভিডিও সেকশন' => const FirestoreMediaLibraryScreen(
        title: 'ভিডিও লেকচার',
        type: 'video',
      ),
      'PDF সেকশন' => const FirestoreMediaLibraryScreen(
        title: 'PDF সেকশন',
        type: 'pdf',
      ),
      'আলোচনা পোস্ট' => const FirestoreDiscussionScreen(),
      'অডিও সেকশন' => const FirestoreMediaLibraryScreen(
        title: 'অডিও সেকশন',
        type: 'audio',
      ),
      'স্টাডি গ্রুপ' => const FirestoreStudyGroupsScreen(),
      'প্র্যাকটিস' => const FirestoreExamCategoryScreen(
        categoryId: 'practice',
        title: 'প্র্যাকটিস',
        adminAuthAction: AdminAuthButton(),
      ),
      _ => null,
    };
    if (screen == null) {
      _showComingSoon(context, feature);
      return;
    }
    Navigator.push<void>(
      context,
      MaterialPageRoute<void>(builder: (_) => screen),
    );
  }

  void _showNotifications(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('নোটিফিকেশন'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.info_outline),
              title: Text('ডেমো কনটেন্ট প্রস্তুত'),
              subtitle: Text('নমুনা ফিচারগুলো ব্যবহার করে দেখুন।'),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.payment_outlined),
              title: Text('পেমেন্ট বন্ধ আছে'),
              subtitle: Text('bKash checkout এখনো সংযুক্ত নয়।'),
            ),
          ],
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

  Widget _studySection() {
    return _responsiveGrid(
      itemCount: _studyItems.length,
      itemBuilder: (context, index) {
        final item = _studyItems[index];
        return _portalTile(
          icon: item.icon,
          title: item.label,
          onTap: () => _openStudyFeature(context, item.label),
        );
      },
    );
  }

  Widget _responsiveGrid({
    required int itemCount,
    required Widget Function(BuildContext, int) itemBuilder,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = (constraints.maxWidth / 320).floor().clamp(1, 3);
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            mainAxisExtent: 56,
          ),
          itemCount: itemCount,
          itemBuilder: itemBuilder,
        );
      },
    );
  }

  Widget _portalTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(15),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFFD8D8D8)),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Row(
            children: [
              Icon(icon, size: 21, color: const Color(0xFF202020)),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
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

class _PortalBrand extends StatefulWidget {
  const _PortalBrand();

  @override
  State<_PortalBrand> createState() => _PortalBrandState();
}

class _PortalBrandState extends State<_PortalBrand> {
  Timer? _tapResetTimer;
  int _tapCount = 0;

  @override
  void dispose() {
    _tapResetTimer?.cancel();
    super.dispose();
  }

  void _handleFiveTapLogin() {
    final user = FirebaseAuth.instance.currentUser;
    if (user?.email == adminEmail) return;

    _tapResetTimer?.cancel();
    _tapResetTimer = Timer(const Duration(seconds: 3), () {
      if (mounted) setState(() => _tapCount = 0);
    });

    setState(() => _tapCount++);
    if (_tapCount >= 5) {
      _tapResetTimer?.cancel();
      setState(() => _tapCount = 0);
      showDialog<void>(
        context: context,
        builder: (_) => const AdminLoginDialog(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _handleFiveTapLogin,
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.quiz, color: Color(0xFF293CB8), size: 28),
          SizedBox(width: 8),
          Text(
            'Smart Quiz',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

class _PortalNavItem {
  final String label;
  final IconData icon;

  const _PortalNavItem(this.label, this.icon);
}

class _PortalStudyItem {
  final String label;
  final IconData icon;

  const _PortalStudyItem(this.label, this.icon);
}

class PackageScreen extends StatefulWidget {
  const PackageScreen({super.key});

  @override
  State<PackageScreen> createState() => _PackageScreenState();
}

class _PackageScreenState extends State<PackageScreen> {
  static const _categories = <String>[
    'প্রশ্ন ব্যাংক',
    'জব সলিউশন',
    'বিষয়',
    'শিক্ষক নিবন্ধন',
    'ব্যাংক প্রিপারেশন',
    'বিসিএস প্রশ্ন ব্যাংক',
  ];

  String _selectedCategory = _categories.first;
  int _selectedMonths = 1;

  Future<void> _showPaymentNotReady() {
    return showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('bKash পেমেন্ট এখনো বন্ধ আছে'),
        content: const Text(
          'এখনো bKash checkout server সংযুক্ত নেই। পেমেন্ট বা প্যাকেজ কিনতে পেমেন্ট সিস্টেম যোগ করা হবে।',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('ঠিক আছে'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),
      appBar: AppBar(title: const Text('প্যাকেজ')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 620),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Card(
              color: Colors.white,
              elevation: 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Icon(
                      Icons.workspace_premium,
                      size: 44,
                      color: Color(0xFF293CB8),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'প্রিমিয়াম প্যাকেজ',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'আপনার নির্বাচিত বিষয় এবং সময় অনুযায়ী প্যাকেজ বেছে নিন।',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
                    DropdownButtonFormField<String>(
                      initialValue: _selectedCategory,
                      decoration: const InputDecoration(
                        labelText: 'বিষয়',
                        border: OutlineInputBorder(),
                      ),
                      items: [
                        for (final category in _categories)
                          DropdownMenuItem(
                            value: category,
                            child: Text(category),
                          ),
                      ],
                      onChanged: (value) {
                        if (value != null) {
                          setState(() => _selectedCategory = value);
                        }
                      },
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<int>(
                      initialValue: _selectedMonths,
                      decoration: const InputDecoration(
                        labelText: 'মাস',
                        border: OutlineInputBorder(),
                      ),
                      items: [
                        for (var month = 1; month <= 12; month++)
                          DropdownMenuItem(
                            value: month,
                            child: Text('$month মাস'),
                          ),
                      ],
                      onChanged: (value) {
                        if (value != null) {
                          setState(() => _selectedMonths = value);
                        }
                      },
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE9EDFF),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'মোট মূল্য',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                          Text(
                            '৳০',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF293CB8),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: _showPaymentNotReady,
                      icon: const Icon(Icons.lock_outline),
                      label: const Text('bKash দিয়ে পেমেন্ট করুন'),
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFFD52B74),
                        minimumSize: const Size.fromHeight(48),
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'পেমেন্ট এখনো বন্ধ আছে; শিগগিরই bKash checkout সংযুক্ত হবে।',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.blueGrey, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class SubjectScreen extends StatefulWidget {
  const SubjectScreen({super.key});

  @override
  State<SubjectScreen> createState() => _SubjectScreenState();
}

class _SubjectScreenState extends State<SubjectScreen> {
  static const _subjectNames = <String>[
    'বাংলা',
    'ইংরেজি',
    'গণিত',
    'আইসিটি',
    'বাংলাদেশ ও বিশ্বপরিচয়',
    'পদার্থবিজ্ঞান',
    'রসায়ন',
    'জীববিজ্ঞান',
    'সাধারণ বিজ্ঞান',
    'ভূগোল',
    'ইতিহাস',
    'ইসলাম শিক্ষা',
  ];

  CollectionReference<Map<String, dynamic>> get _subjects =>
      FirebaseFirestore.instance.collection('subjects');

  Future<void> _addSubject() async {
    final name = await _showTextDialog(
      title: 'নতুন বিষয়',
      hint: 'বিষয়ের নাম',
    );
    if (name == null) return;
    await _subjects.add({
      'name': name,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> _seedSubjects() async {
    final existing = await _subjects.limit(1).get();
    if (existing.docs.isNotEmpty) return;

    final batch = FirebaseFirestore.instance.batch();
    for (final name in _subjectNames) {
      final ref = _subjects.doc();
      batch.set(ref, {'name': name, 'createdAt': FieldValue.serverTimestamp()});
    }
    await batch.commit();
  }

  Future<String?> _showTextDialog({
    required String title,
    required String hint,
  }) {
    final controller = TextEditingController();
    return showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: InputDecoration(hintText: hint),
          textInputAction: TextInputAction.done,
          onSubmitted: (value) {
            Navigator.pop(context, value.trim());
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('বাতিল'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: const Text('যোগ করুন'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Quiz'),
        actions: [
          const AdminAuthButton(),
          AdminOnly(
            child: IconButton(
              tooltip: 'প্রাথমিক ১২টি বিষয় যোগ করুন',
              onPressed: _seedSubjects,
              icon: const Icon(Icons.playlist_add),
            ),
          ),
        ],
      ),
      floatingActionButton: AdminOnly(
        child: FloatingActionButton(
          onPressed: _addSubject,
          tooltip: 'নতুন বিষয়',
          child: const Icon(Icons.add),
        ),
      ),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: _subjects.snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('ডাটা আনতে সমস্যা:\n${snapshot.error}'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data!.docs;
          if (docs.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('কোনো বিষয় যোগ করা হয়নি'),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: _seedSubjects,
                    icon: const Icon(Icons.playlist_add),
                    label: const Text('প্রাথমিক ১২টি বিষয় যোগ করুন'),
                  ),
                ],
              ),
            );
          }

          return LayoutBuilder(
            builder: (context, constraints) {
              final columns = (constraints.maxWidth / 240).floor().clamp(2, 5);
              return GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.25,
                ),
                itemCount: docs.length,
                itemBuilder: (context, index) {
                  final doc = docs[index];
                  final name = (doc.data()['name'] ?? 'বিষয়').toString();
                  return Card(
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ChapterScreen(
                            subjectId: doc.id,
                            subjectName: name,
                          ),
                        ),
                      ),
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.menu_book, size: 38),
                              const SizedBox(height: 10),
                              Text(
                                name,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}

class ChapterScreen extends StatefulWidget {
  final String subjectId;
  final String subjectName;

  const ChapterScreen({
    super.key,
    required this.subjectId,
    required this.subjectName,
  });

  @override
  State<ChapterScreen> createState() => _ChapterScreenState();
}

class _ChapterScreenState extends State<ChapterScreen> {
  static const _banglaGrammarChapterName = 'বাংলা ভাষা ও ব্যাকরণ';
  bool _isImportingGrammarTopics = false;
  bool _isImportingBanglaPronunciationQuestions = false;

  CollectionReference<Map<String, dynamic>> get _chapters => FirebaseFirestore
      .instance
      .collection('subjects')
      .doc(widget.subjectId)
      .collection('chapters');

  Future<void> _importBanglaGrammarTopics() async {
    if (_isImportingGrammarTopics) return;
    setState(() => _isImportingGrammarTopics = true);
    try {
      final chapterSnapshot = await _chapters
          .where('name', isEqualTo: _banglaGrammarChapterName)
          .limit(1)
          .get();
      final chapter = chapterSnapshot.docs.isEmpty
          ? _chapters.doc('bangla_language_grammar')
          : chapterSnapshot.docs.first.reference;
      if (chapterSnapshot.docs.isEmpty) {
        await chapter.set({
          'name': _banglaGrammarChapterName,
          'createdAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
      }

      final sessions = chapter.collection('sessions');
      final existingSessions = await sessions.get();
      final existingNames = existingSessions.docs
          .map(
            (doc) => (doc.data()['name'] ?? '').toString().trim().toLowerCase(),
          )
          .toSet();
      final newTopics = <int>[];
      for (var index = 0; index < banglaGrammarTopics.length; index++) {
        final topic = banglaGrammarTopics[index];
        if (existingNames.add(topic.trim().toLowerCase())) {
          newTopics.add(index);
        }
      }

      if (newTopics.isNotEmpty) {
        final batch = FirebaseFirestore.instance.batch();
        for (final index in newTopics) {
          final topicNumber = (index + 1).toString().padLeft(2, '0');
          batch.set(sessions.doc('grammar_docx_$topicNumber'), {
            'name': banglaGrammarTopics[index],
            'order': index,
            'createdAt': FieldValue.serverTimestamp(),
          }, SetOptions(merge: true));
        }
        await batch.commit();
      }

      if (!mounted) return;
      final message = newTopics.isEmpty
          ? 'বাংলা ব্যাকরণের বিষয়গুলো আগে থেকেই যোগ করা আছে।'
          : '${newTopics.length}টি বাংলা ব্যাকরণের বিষয় যোগ হয়েছে।';
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(message)));
    } on FirebaseException catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('বিষয়গুলো যোগ করা যায়নি: ${error.message}')),
      );
    } finally {
      if (mounted) setState(() => _isImportingGrammarTopics = false);
    }
  }

  Future<void> _importBanglaPronunciationQuestions() async {
    if (_isImportingBanglaPronunciationQuestions) return;
    setState(() => _isImportingBanglaPronunciationQuestions = true);
    try {
      final chapterSnapshot = await _chapters
          .where('name', isEqualTo: _banglaGrammarChapterName)
          .limit(1)
          .get();
      final chapter = chapterSnapshot.docs.isEmpty
          ? _chapters.doc('bangla_language_grammar')
          : chapterSnapshot.docs.first.reference;
      if (chapterSnapshot.docs.isEmpty) {
        await chapter.set({
          'name': _banglaGrammarChapterName,
          'createdAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
      }

      final sessions = chapter.collection('sessions');
      final sessionSnapshot = await sessions
          .where('name', isEqualTo: 'বাংলা শব্দের উচ্চারণ')
          .limit(1)
          .get();
      final session = sessionSnapshot.docs.isEmpty
          ? sessions.doc('grammar_docx_06')
          : sessionSnapshot.docs.first.reference;
      final questions = session.collection('questions');
      final existingIds = (await questions.get()).docs
          .map((doc) => doc.id)
          .toSet();
      final newQuestions = <int>[
        for (
          var index = 0;
          index < banglaPronunciationQuestions.length;
          index++
        )
          if (!existingIds.contains(
            'pronunciation_docx_${(index + 1).toString().padLeft(3, '0')}',
          ))
            index,
      ];

      if (sessionSnapshot.docs.isEmpty || newQuestions.isNotEmpty) {
        final batch = FirebaseFirestore.instance.batch();
        if (sessionSnapshot.docs.isEmpty) {
          batch.set(session, {
            'name': 'বাংলা শব্দের উচ্চারণ',
            'order': 5,
            'documentPath': 'বাংলা ভাষা ও ব্যাকরণ/বাংলা শব্দের উচ্চারণ.docx',
            'createdAt': FieldValue.serverTimestamp(),
          }, SetOptions(merge: true));
        }
        for (final index in newQuestions) {
          final question = banglaPronunciationQuestions[index];
          final questionNumber = (index + 1).toString().padLeft(3, '0');
          batch.set(questions.doc('pronunciation_docx_$questionNumber'), {
            'question': question.question,
            'options': question.options,
            'answerIndex': question.answerIndex,
            'explanation': question.explanation,
            'createdAt': FieldValue.serverTimestamp(),
          });
        }
        await batch.commit();
      }

      if (!mounted) return;
      final message = newQuestions.isEmpty
          ? 'বাংলা শব্দের উচ্চারণের প্রশ্নগুলো আগে থেকেই যোগ করা আছে।'
          : '${newQuestions.length}টি বাংলা শব্দের উচ্চারণের প্রশ্ন যোগ হয়েছে।';
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(message)));
    } on FirebaseException catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'বাংলা শব্দের উচ্চারণের প্রশ্ন যোগ করা যায়নি: ${error.message}',
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isImportingBanglaPronunciationQuestions = false);
      }
    }
  }

  Future<String?> _askName(String title, String hint) {
    final controller = TextEditingController();
    return showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: InputDecoration(hintText: hint),
          onSubmitted: (value) => Navigator.pop(context, value.trim()),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('বাতিল'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: const Text('যোগ করুন'),
          ),
        ],
      ),
    );
  }

  Future<void> _addChapter() async {
    final name = await _askName('নতুন অধ্যায়', 'অধ্যায়ের নাম');
    if (name == null || name.isEmpty) return;
    await _chapters.add({
      'name': name,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.subjectName),
        actions: [
          const AdminAuthButton(),
          if (widget.subjectName == 'বাংলা')
            AdminOnly(
              child: TextButton.icon(
                onPressed: _isImportingGrammarTopics
                    ? null
                    : _importBanglaGrammarTopics,
                icon: _isImportingGrammarTopics
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.library_add_outlined),
                label: const Text('ব্যাকরণ যোগ'),
              ),
            ),
          if (widget.subjectName == 'বাংলা')
            AdminOnly(
              child: IconButton(
                tooltip: 'বাংলা শব্দের উচ্চারণের প্রশ্ন যোগ',
                onPressed: _isImportingBanglaPronunciationQuestions
                    ? null
                    : _importBanglaPronunciationQuestions,
                icon: _isImportingBanglaPronunciationQuestions
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.record_voice_over_outlined),
              ),
            ),
        ],
      ),
      floatingActionButton: AdminOnly(
        child: FloatingActionButton(
          onPressed: _addChapter,
          child: const Icon(Icons.add),
        ),
      ),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: _chapters.snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('ডাটা আনতে সমস্যা:\n${snapshot.error}'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final docs = snapshot.data!.docs;
          if (docs.isEmpty) {
            return const Center(child: Text('এখনো কোনো অধ্যায় যোগ হয়নি'));
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: docs.length,
            separatorBuilder: (_, _) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final doc = docs[index];
              final name = (doc.data()['name'] ?? 'অধ্যায়').toString();
              return Card(
                child: ListTile(
                  leading: CircleAvatar(child: Text('${index + 1}')),
                  title: Text(name),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SessionScreen(
                        subjectId: widget.subjectId,
                        subjectName: widget.subjectName,
                        chapterId: doc.id,
                        chapterName: name,
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class SessionScreen extends StatefulWidget {
  final String subjectId;
  final String subjectName;
  final String chapterId;
  final String chapterName;

  const SessionScreen({
    super.key,
    required this.subjectId,
    required this.subjectName,
    required this.chapterId,
    required this.chapterName,
  });

  CollectionReference<Map<String, dynamic>> get _sessions => FirebaseFirestore
      .instance
      .collection('subjects')
      .doc(subjectId)
      .collection('chapters')
      .doc(chapterId)
      .collection('sessions');

  @override
  State<SessionScreen> createState() => _SessionScreenState();
}

class _SessionScreenState extends State<SessionScreen> {
  Future<String?> _askName(String title, String hint) {
    final controller = TextEditingController();
    return showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: InputDecoration(hintText: hint),
          onSubmitted: (value) => Navigator.pop(context, value.trim()),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('বাতিল'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: const Text('যোগ করুন'),
          ),
        ],
      ),
    );
  }

  Future<void> _addSession() async {
    final name = await _askName('নতুন সেশন', 'সেশনের নাম');
    if (name == null || name.isEmpty) return;
    await widget._sessions.add({
      'name': name,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.subjectName} " ${widget.chapterName}'),
        actions: const [AdminAuthButton()],
      ),
      floatingActionButton: AdminOnly(
        child: FloatingActionButton(
          onPressed: _addSession,
          child: const Icon(Icons.add),
        ),
      ),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: widget._sessions.snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('ডাটা আনতে সমস্যা:\n${snapshot.error}'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final docs = [...snapshot.data!.docs];
          docs.sort((left, right) {
            final leftOrder = left.data()['order'];
            final rightOrder = right.data()['order'];
            if (leftOrder is num && rightOrder is num) {
              return leftOrder.compareTo(rightOrder);
            }
            if (leftOrder is num) return -1;
            if (rightOrder is num) return 1;
            return left.id.compareTo(right.id);
          });
          if (docs.isEmpty) {
            return const Center(child: Text('এখনো কোনো সেশন যোগ হয়নি'));
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: docs.length,
            separatorBuilder: (_, _) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final doc = docs[index];
              final name = (doc.data()['name'] ?? 'সেশন').toString();
              return Card(
                child: ListTile(
                  leading: const Icon(Icons.quiz),
                  title: Text(name),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => QuizScreen(
                        subjectId: widget.subjectId,
                        subjectName: widget.subjectName,
                        chapterId: widget.chapterId,
                        chapterName: widget.chapterName,
                        sessionId: doc.id,
                        sessionName: name,
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class QuizScreen extends StatefulWidget {
  final String subjectId;
  final String subjectName;
  final String chapterId;
  final String chapterName;
  final String sessionId;
  final String sessionName;

  const QuizScreen({
    super.key,
    required this.subjectId,
    required this.subjectName,
    required this.chapterId,
    required this.chapterName,
    required this.sessionId,
    required this.sessionName,
  });

  CollectionReference<Map<String, dynamic>> get _questions => FirebaseFirestore
      .instance
      .collection('subjects')
      .doc(subjectId)
      .collection('chapters')
      .doc(chapterId)
      .collection('sessions')
      .doc(sessionId)
      .collection('questions');

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late Future<List<Question>> _future;
  int _index = 0;
  int _score = 0;
  int? _selected;
  final Map<int, int> _answers = {};
  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<List<Question>> _load() async {
    final snap = await widget._questions.get();
    return snap.docs.map((doc) => Question.fromMap(doc.data())).toList();
  }

  Future<void> _addQuestion() async {
    final question = await _askText('প্রশ্ন', 'প্রশ্নটি লিখুন');
    if (!mounted) return;
    if (question == null || question.isEmpty) return;

    final options = <String>[];
    for (var i = 1; i <= 4; i++) {
      final option = await _askText('বিকল্প $i', '$i নং বিকল্প');
      if (!mounted) return;
      if (option == null || option.isEmpty) return;
      options.add(option);
    }

    final answer = await showDialog<int>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('সঠিক উত্তর নির্বাচন করুন'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < options.length; i++)
              ListTile(
                title: Text(options[i]),
                onTap: () => Navigator.pop(context, i),
              ),
          ],
        ),
      ),
    );
    if (!mounted) return;
    if (answer == null) return;
    final explanation = await _askText('ব্যাখ্যা', 'উত্তরের ব্যাখ্যা লিখুন');
    if (!mounted) return;
    if (explanation == null || explanation.isEmpty) return;
    await widget._questions.add({
      'question': question,
      'options': options,
      'answerIndex': answer,
      'explanation': explanation,
      'createdAt': FieldValue.serverTimestamp(),
    });
    if (!mounted) return;
    setState(() {
      _index = 0;
      _score = 0;
      _selected = null;
      _answers.clear();
      _future = _load();
    });
  }

  Future<String?> _askText(String title, String hint) {
    final controller = TextEditingController();
    return showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: InputDecoration(hintText: hint),
          maxLines: title == 'প্রশ্ন' || title == 'ব্যাখ্যা' ? 5 : 1,
          onSubmitted: (value) => Navigator.pop(context, value.trim()),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('বাতিল'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: const Text('ঠিক আছে'),
          ),
        ],
      ),
    );
  }

  void _restart() {
    setState(() {
      _index = 0;
      _score = 0;
      _selected = null;
      _answers.clear();
      _future = _load();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.subjectName} " ${widget.sessionName}'),
        actions: [
          const AdminAuthButton(),
          AdminOnly(
            child: IconButton(
              tooltip: 'নতুন MCQ',
              onPressed: _addQuestion,
              icon: const Icon(Icons.add),
            ),
          ),
        ],
      ),
      body: FutureBuilder<List<Question>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('ডাটা আনতে সমস্যা:\n${snapshot.error}'));
          }
          final questions = snapshot.data ?? [];
          if (questions.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('এই সেশনে কোনো MCQ নেই'),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: _addQuestion,
                    icon: const Icon(Icons.add),
                    label: const Text('প্রথম MCQ যোগ করুন'),
                  ),
                ],
              ),
            );
          }
          if (_index >= questions.length) {
            return _result(questions);
          }
          return _questionView(questions[_index], questions);
        },
      ),
    );
  }

  Widget _questionView(Question question, List<Question> questions) {
    final total = questions.length;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              LinearProgressIndicator(value: (_index + 1) / total),
              const SizedBox(height: 8),
              Text(
                'প্রশ্ন ${_index + 1} / $total',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                runSpacing: 8,
                children: [
                  OutlinedButton.icon(
                    onPressed: () => showDialog<void>(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('সকল প্রশ্ন'),
                        content: SizedBox(
                          width: 600,
                          height: 450,
                          child: ListView.builder(
                            itemCount: questions.length,
                            itemBuilder: (context, index) {
                              final item = questions[index];
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 14),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${index + 1}. ${item.question}',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleSmall,
                                    ),
                                    for (final option in item.options)
                                      Text('• $option'),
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
                    icon: const Icon(Icons.visibility_outlined),
                    label: const Text('প্রশ্ন দেখুন'),
                  ),
                  FilledButton.icon(
                    onPressed: _restart,
                    icon: const Icon(Icons.replay),
                    label: const Text('পরীক্ষা দিন'),
                  ),
                  FilledButton.icon(
                    onPressed: () => setState(() {
                      _index = questions.length;
                      _selected = null;
                    }),
                    icon: const Icon(Icons.done_all),
                    label: const Text('জমা দিন'),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                question.question,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              for (var i = 0; i < question.options.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size.fromHeight(48),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      backgroundColor: _optionColor(question, i),
                    ),
                    onPressed: _selected == null
                        ? () => setState(() {
                            _answers[_index] = i;
                            if (i == question.answerIndex) _score++;
                            _index++;
                            _selected = null;
                          })
                        : null,
                    child: Text(
                      question.options[i],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              if (_selected != null && question.explanation.isNotEmpty)
                OutlinedButton(
                  onPressed: () => showDialog<void>(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('ব্যাখ্যা'),
                      content: SingleChildScrollView(
                        child: Text(question.explanation),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('বন্ধ করুন'),
                        ),
                      ],
                    ),
                  ),
                  child: const Text('ব্যাখ্যা দেখুন'),
                ),
              if (_selected != null) ...[
                const SizedBox(height: 8),
                FilledButton(
                  onPressed: () => setState(() {
                    _index++;
                    _selected = null;
                  }),
                  child: Text(
                    _index + 1 >= total ? 'ফলাফল দেখুন' : 'পরবর্তী প্রশ্ন',
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Color? _optionColor(Question question, int i) {
    if (_selected == null) return null;
    if (i == question.answerIndex) return Colors.green.shade300;
    if (i == _selected) return Colors.red.shade300;
    return null;
  }

  Widget _result(List<Question> questions) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.emoji_events, size: 80, color: Colors.amber),
          const SizedBox(height: 12),
          Text(
            'আপনার স্কোর: $_score / ${questions.length}',
            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: () => showDialog<void>(
              context: context,
              builder: (context) => AlertDialog(
                title: const Text('উত্তর ও ব্যাখ্যা'),
                content: SizedBox(
                  width: 500,
                  height: 400,
                  child: ListView.builder(
                    itemCount: questions.length,
                    itemBuilder: (context, index) {
                      final question = questions[index];
                      final selected = _answers[index];
                      final isCorrect = selected == question.answerIndex;
                      final yourAnswer = selected == null
                          ? 'উত্তর দেননি'
                          : question.options[selected];

                      return ListTile(
                        leading: Icon(
                          isCorrect ? Icons.check_circle : Icons.cancel,
                          color: isCorrect ? Colors.green : Colors.red,
                        ),
                        title: Text(question.question),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'আপনার উত্তর: $yourAnswer',
                              style: TextStyle(
                                color: isCorrect ? Colors.green : Colors.red,
                              ),
                            ),
                            Text(
                              'সঠিক উত্তর: ${question.options[question.answerIndex]}',
                              style: const TextStyle(color: Colors.green),
                            ),
                            if (question.explanation.isNotEmpty) ...[
                              const SizedBox(height: 6),
                              Text(
                                'ব্যাখ্যা: ${question.explanation}',
                                style: const TextStyle(
                                  color: Colors.blueGrey,
                                  height: 1.35,
                                ),
                              ),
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
          const SizedBox(height: 12),
          FilledButton(
            onPressed: _restart,
            child: const Text('আবার পরীক্ষা দিন'),
          ),
        ],
      ),
    );
  }
}
