class BanglaLanguageQuestion {
  final String question;
  final List<String> options;
  final int answerIndex;
  final String explanation;

  const BanglaLanguageQuestion({
    required this.question,
    required this.options,
    required this.answerIndex,
    required this.explanation,
  });
}

const banglaLanguageQuestions = <BanglaLanguageQuestion>[
  BanglaLanguageQuestion(
    question: "ভাষা কী?",
    options: <String>[
      "শব্দের উচ্চারণ",
      "ধ্বনির উচ্চারণ",
      "বাক্যের উচ্চারণ",
      "ভাবের উচ্চারণ",
    ],
    answerIndex: 3,
    explanation: "মানুষ তার মনের ভাব অন্যের কাছে প্রকাশ করার জন্য বাগ্‌যন্ত্রের সাহায্যে যে অর্থবোধক ধ্বনি বা ধ্বনিসমষ্টি উচ্চারণ করে, তাকেই ভাষা বলে।",
  ),
  BanglaLanguageQuestion(
    question: "নির্দিষ্ট পরিবেশে মানুষের বস্তু ও ভাবের প্রতীক কোনটি?",
    options: <String>["ভাষা", "শব্দ", "ধ্বনি", "বাক্য"],
    answerIndex: 0,
    explanation: "নির্দিষ্ট সমাজ ও পরিবেশে মানুষ পারস্পরিক ভাব বিনিময়ের জন্য যে ধ্বনিসমষ্টি ব্যবহার করে, তা বস্তু ও ভাবের প্রতীক হিসেবে কাজ করে—এটিই ভাষা।",
  ),
  BanglaLanguageQuestion(
    question: "মনের ভাব প্রকাশের মাধ্যম কোনটি?",
    options: <String>["চিত্র", "ভাষা", "ইঙ্গিত", "আচরণ"],
    answerIndex: 1,
    explanation: "চিত্র, ইঙ্গিত বা আচরণ আংশিকভাবেই মনের ভাব বোঝায়; মনের সূক্ষ্ম ও পূর্ণাঙ্গ ভাব প্রকাশের প্রধান মাধ্যম হলো ভাষা।",
  ),
  BanglaLanguageQuestion(
    question: "মানুষের মুখে উচ্চারিত অর্থবোধক ও মনোভাব প্রকাশক ধ্বনির সমষ্টিকে কী বলে?",
    options: <String>["বর্ণ", "শব্দ", "বাক্য", "ভাষা"],
    answerIndex: 3,
    explanation: "মানুষের কণ্ঠনিঃসৃত অর্থবোধক ও মনোভাব প্রকাশক ধ্বনিসমষ্টিকে ব্যাকরণে ভাষা বলা হয়।",
  ),
  BanglaLanguageQuestion(
    question: "ভাষার মৌলিক অংশ কয়টি?",
    options: <String>["৪টি", "৬টি", "২টি", "কোনোটিই নয়"],
    answerIndex: 0,
    explanation: "প্রত্যেক ভাষার ৪টি মৌলিক অংশ: ধ্বনি, শব্দ, বাক্য এবং অর্থ।",
  ),
  BanglaLanguageQuestion(
    question: "প্রত্যেক ভাষার তিনটি মৌলিক অংশ হলো—",
    options: <String>[
      "ধ্বনি, শব্দ, বাক্য",
      "ধ্বনি, শব্দ, বর্ণ",
      "শব্দ, বাক্য, সমাস",
      "উপসর্গ, অনুসর্গ, শব্দ",
    ],
    answerIndex: 0,
    explanation: "ভাষার মৌলিক অংশ ৪টি হলেও প্রধান তিনটি অংশ সাধারণভাবে ধ্বনি, শব্দ ও বাক্য হিসেবে ধরা হয়।",
  ),
  BanglaLanguageQuestion(
    question: "ব্যাকরণ ও ভাষার মধ্যে কোনটি আগে সৃষ্টি হয়েছে?",
    options: <String>["ব্যাকরণ", "ভাষা", "ব্যাকরণ ও ভাষা", "কোনোটিই নয়"],
    answerIndex: 1,
    explanation: "মানুষ আগে ভাষা সৃষ্টি করে; পরে ভাষাকে বিশ্লেষণ ও সুশৃঙ্খল করার জন্য ব্যাকরণ রচনা হয়।",
  ),
  BanglaLanguageQuestion(
    question: "কোনটি ভাষার বৈশিষ্ট্য নয়?",
    options: <String>[
      "অর্থদ্যোতকতা",
      "জনসমাজে ব্যবহারযোগ্যতা",
      "মানুষের কণ্ঠনিঃসৃত ধ্বনি",
      "ইশারা বা অঙ্গভঙ্গি",
    ],
    answerIndex: 3,
    explanation: "ভাষা হলো বাগ্‌যন্ত্রের সাহায্যে উচ্চারিত অর্থবোধক ধ্বনি। ইশারা বা অঙ্গভঙ্গি কেবল শারীরিক সংকেত এবং ভাষার মৌলিক বৈশিষ্ট্য নয়।",
  ),
  BanglaLanguageQuestion(
    question: "দেশ-কাল-পরিবেশভেদে কিসের পার্থক্য ঘটে?",
    options: <String>["ধ্বনির", "ভাষার", "অর্থের", "শব্দের"],
    answerIndex: 1,
    explanation: "ভৌগোলিক অবস্থান, সময় ও সামাজিক পরিবেশের পরিবর্তনের সঙ্গে মানুষের ভাষার রূপ ও উচ্চারণের বৈচিত্র্য দেখা দেয়।",
  ),
  BanglaLanguageQuestion(
    question: "মানুষের দেহের যেসব অঙ্গ-প্রত্যঙ্গ ধ্বনি তৈরিতে সহায়তা করে তাকে কী বলে?",
    options: <String>[
      "বাক্‌প্রত্যঙ্গ",
      "অঙ্গধ্বনি",
      "স্বরতন্ত্রী",
      "নাসিকাতন্ত্র",
    ],
    answerIndex: 0,
    explanation: "ফুসফুস, শ্বাসনালি, স্বরতন্ত্রী, জিহ্বা, তালু, দাঁত ও ঠোঁটসহ ধ্বনি তৈরিতে ব্যবহৃত অঙ্গ-প্রত্যঙ্গগুলোকে বাগ্‌যন্ত্র বা বাক্‌প্রত্যঙ্গ বলে।",
  ),
];
