class BanglaGrammarStudyTopicQuestion {
  final String question;
  final List<String> options;
  final int answerIndex;
  final String explanation;

  const BanglaGrammarStudyTopicQuestion({
    required this.question,
    required this.options,
    required this.answerIndex,
    required this.explanation,
  });
}

const banglaGrammarStudyTopicQuestions = <BanglaGrammarStudyTopicQuestion>[
  BanglaGrammarStudyTopicQuestion(
    question: "'Morphology' বঙ্গানুবাদ হলো—",
    options: <String>["রূপতত্ত্ব", "ধ্বনিতত্ত্ব", "অর্থতত্ত্ব", "বাক্যতত্ত্ব"],
    answerIndex: 0,
    explanation: "ইংরেজি 'Morphology' শব্দের বাংলা পরিভাষা হলো 'রূপতত্ত্ব' বা 'শব্দতত্ত্ব'। এখানে শব্দের গঠন ও রূপ পরিবর্তন নিয়ে আলোচনা করা হয়।",
  ),
  BanglaGrammarStudyTopicQuestion(
    question: "রূপতত্ত্বের অপর নাম কী?",
    options: <String>["বাক্যতত্ত্ব", "পদক্রম", "ধ্বনিতত্ত্ব", "শব্দতত্ত্ব"],
    answerIndex: 3,
    explanation: "রূপতত্ত্বে মূলত শব্দের গঠন, প্রকারভেদ ও রূপান্তর নিয়ে আলোচনা করা হয় বলে এর অপর নাম 'শব্দতত্ত্ব'।",
  ),
  BanglaGrammarStudyTopicQuestion(
    question: "বাংলা ব্যাকরণের ধ্বনিতত্ত্ব অংশে কোন বিষয়টি আলোচনা করা হয়?",
    options: <String>["সন্ধি", "সমাস", "কারক", "প্রত্যয়"],
    answerIndex: 0,
    explanation: "পাশাপাশি দুটি ধ্বনির মিলনকে সন্ধি বলে। ধ্বনি সংক্রান্ত বিষয় হওয়ায় 'সন্ধি' ব্যাকরণের ধ্বনিতত্ত্ব অংশে আলোচিত হয়। (সমাস ও প্রত্যয় রূপতত্ত্বে এবং কারক বাক্যতত্ত্বে আলোচিত হয়)।",
  ),
  BanglaGrammarStudyTopicQuestion(
    question: "'সন্ধি' ব্যাকরণের কোন অংশের আলোচ্য বিষয়?",
    options: <String>["রূপতত্ত্ব", "ধ্বনিতত্ত্ব", "পদক্রম", "বাক্য প্রকরণ"],
    answerIndex: 1,
    explanation: "ধ্বনির উচ্চারণ, পরিবর্তন, লোপ এবং ধ্বনির মিলন অর্থাৎ 'সন্ধি' ধ্বনিতত্ত্বের অন্তর্ভুক্ত।",
  ),
  BanglaGrammarStudyTopicQuestion(
    question: "'ণ-ত্ব ও ষ-ত্ব' বিধান ব্যাকরণের কোন অংশের আলোচ্য বিষয়?",
    options: <String>[
      "বাক্যতত্ত্ব",
      "ধ্বনিতত্ত্ব",
      "অভিধানতত্ত্ব",
      "রূপতত্ত্ব",
    ],
    answerIndex: 1,
    explanation: "তৎসম শব্দে 'ণ' এবং 'ষ' ধ্বনির সঠিক ব্যবহারের নিয়মকেই ণ-ত্ব ও ষ-ত্ব বিধান বলে। ধ্বনির ব্যবহার সম্পর্কিত হওয়ায় এটি ধ্বনিতত্ত্বের আলোচ্য বিষয়।",
  ),
  BanglaGrammarStudyTopicQuestion(
    question: "ক্রিয়ামূল, ক্রিয়ার কাল ও পুরুষ ইত্যাদি ব্যাকরণের কোন অংশের আলোচ্য বিষয়?",
    options: <String>["ধ্বনিতত্ত্ব", "রূপতত্ত্ব", "বাক্যতত্ত্ব", "পদক্রম"],
    answerIndex: 1,
    explanation: "ক্রিয়ামূল (ধাতু), ক্রিয়ার কাল, পুরুষ, বচন, লিঙ্গ, সমাস, উপসর্গ ও প্রত্যয়—এসবই শব্দের গঠন ও রূপান্তরের সাথে যুক্ত, তাই এগুলো রূপতত্ত্বে আলোচিত হয়।",
  ),
  BanglaGrammarStudyTopicQuestion(
    question: "ব্যাকরণের কোন অংশে 'কারক' সম্বন্ধে আলোচনা করা হয়?",
    options: <String>[
      "ধ্বনিতত্ত্বে",
      "অর্থতত্ত্বে",
      "বাক্যতত্ত্বে",
      "রূপতত্ত্বে",
    ],
    answerIndex: 2,
    explanation: "বাক্যস্থিত ক্রিয়াপদের সাথে নামপদের সম্পর্ককে কারক বলে। বাক্যের অভ্যন্তরীণ পদ-সম্পর্ক হওয়ায় কারক বাক্যতত্ত্বে (Syntax) আলোচিত হয়।",
  ),
  BanglaGrammarStudyTopicQuestion(
    question: "বচন, লিঙ্গ, পুরুষ ইত্যাদি আলোচিত হয়—",
    options: <String>[
      "বাক্যতত্ত্বে",
      "রূপতত্ত্বে",
      "অর্থতত্ত্বে",
      "ধ্বনিতত্ত্বে",
    ],
    answerIndex: 1,
    explanation: "বচন, লিঙ্গ ও পুরুষ শব্দের রূপগত পরিবর্তন ঘটায় বলে এগুলো ব্যাকরণের রূপতত্ত্ব বা শব্দতত্ত্ব অংশে আলোচিত হয়।",
  ),
  BanglaGrammarStudyTopicQuestion(
    question: "প্রকৃতি ও প্রত্যয় বাংলা ব্যাকরণের কোন অংশের আলোচ্য বিষয়?",
    options: <String>["বাক্যতত্ত্ব", "রূপতত্ত্ব", "অর্থতত্ত্ব", "ধ্বনিতত্ত্ব"],
    answerIndex: 1,
    explanation: "মৌলিক শব্দের বা ধাতুর (প্রকৃতি) সাথে প্রত্যয় যুক্ত হয়ে নতুন শব্দ গঠিত হয়। শব্দ গঠনের প্রক্রিয়া হওয়ায় এটি রূপতত্ত্বে আলোচিত হয়।",
  ),
  BanglaGrammarStudyTopicQuestion(
    question: "'বাগধারা' ব্যাকরণের কোন অংশে আলোচিত হয়?",
    options: <String>[
      "ধ্বনিতত্ত্বে",
      "অর্থতত্ত্বে",
      "বাক্যতত্ত্বে",
      "রূপতত্ত্বে",
    ],
    answerIndex: 1,
    explanation: "বাগধারা শব্দ বা শব্দগুচ্ছের আক্ষরিক অর্থ ছাপিয়ে বিশেষ অর্থ প্রকাশ করে। তাই শব্দের অর্থবিচার সংক্রান্ত বিষয় হিসেবে এটি অর্থতত্ত্বে (Semantics) আলোচিত হয়।",
  ),
  BanglaGrammarStudyTopicQuestion(
    question: "ব্যাকরণের উচ্চতর পর্যায়ে আলোচিত হয় কোনটি?",
    options: <String>["বাক্যতত্ত্ব", "রূপতত্ত্ব", "অর্থতত্ত্ব", "ধ্বনিতত্ত্ব"],
    answerIndex: 2,
    explanation: "ধ্বনি, শব্দ ও বাক্যের গঠন জানার পর শব্দের ও বাক্যের সূক্ষ্ম অর্থবিচার করা হয় বলে অর্থতত্ত্বকে ব্যাকরণের উচ্চতর পর্যায়ের আলোচ্য বিষয় বলা হয়।",
  ),
  BanglaGrammarStudyTopicQuestion(
    question: "শব্দতত্ত্বের অপর নাম কী?",
    options: <String>["রূপতত্ত্ব", "ধ্বনিতত্ত্ব", "পদক্রম", "বাক্যতত্ত্ব"],
    answerIndex: 0,
    explanation:
        "শব্দতত্ত্ব এবং রূপতত্ত্ব একই; ইংরেজিতে একে Morphology বলা হয়।",
  ),
  BanglaGrammarStudyTopicQuestion(
    question: "'ধাতুরূপ' ব্যাকরণের কোন অংশে আলোচিত হয়?",
    options: <String>[
      "রূপতত্ত্বে",
      "ধ্বনিতত্ত্বে",
      "বাক্যতত্ত্বে",
      "ছন্দতত্ত্বে",
    ],
    answerIndex: 0,
    explanation: "ধাতুর সাথে বিভক্তি যুক্ত হয়ে ক্রিয়াপদের বিভিন্ন রূপ তৈরি হয় (ধাতুরূপ), যা রূপতত্ত্বের আলোচ্য বিষয়।",
  ),
  BanglaGrammarStudyTopicQuestion(
    question: "কোনটি বাংলা ব্যাকরণের শাখা নয়?",
    options: <String>["রূপতত্ত্ব", "ধ্বনিতত্ত্ব", "ভাষাতত্ত্ব", "বাক্যতত্ত্ব"],
    answerIndex: 2,
    explanation: "বাংলা ব্যাকরণের প্রধান আলোচ্য শাখা বা অংশ চারটি: ধ্বনিতত্ত্ব, রূপতত্ত্ব, বাক্যতত্ত্ব ও অর্থতত্ত্ব। 'ভাষাতত্ত্ব' একটি স্বতন্ত্র ও বৃহত্তর জ্ঞানশাখা, ব্যাকরণের শাখা নয়।",
  ),
  BanglaGrammarStudyTopicQuestion(
    question: "Philology শব্দের পরিভাষা কোনটি?",
    options: <String>["দর্শনবিদ্যা", "ভাষাবিদ্যা", "মনোবিদ্যা", "ধ্বনিবিদ্যা"],
    answerIndex: 1,
    explanation:
        "ইংরেজি 'Philology' শব্দের বাংলা পরিভাষা হলো ভাষাবিদ্যা বা ভাষাতত্ত্ব।",
  ),
  BanglaGrammarStudyTopicQuestion(
    question: "বাংলা ব্যাকরণে রূপতত্ত্বের আলোচ্য বিষয় কোনটি?",
    options: <String>["ধ্বনি", "বিরাম চিহ্ন", "প্রত্যয়", "পদক্রম"],
    answerIndex: 2,
    explanation: "প্রদত্ত অপশনগুলোর মধ্যে 'প্রত্যয়' শব্দ গঠনের সাথে যুক্ত বলে এটি রূপতত্ত্বের আলোচ্য বিষয়। (ধ্বনি ধ্বনিতত্ত্বে এবং বিরাম চিহ্ন ও পদক্রম বাক্যতত্ত্বে আলোচিত হয়)।",
  ),
  BanglaGrammarStudyTopicQuestion(
    question: "ধ্বনিতত্ত্ব ও শব্দতত্ত্বকে বাক্যে যথাযথভাবে ব্যবহার করার বিধানের নামই—",
    options: <String>["রসতত্ত্ব", "রূপতত্ত্ব", "বাক্যতত্ত্ব", "ক্রিয়ার কাল"],
    answerIndex: 2,
    explanation: "ধ্বনি ও শব্দকে সুশৃঙ্খলভাবে বিন্যস্ত করে সার্থক বাক্য গঠনের নিয়ম-কানুন বাক্যতত্ত্বে আলোচনা করা হয়।",
  ),
  BanglaGrammarStudyTopicQuestion(
    question: "'শব্দ' আলোচিত হয় ব্যাকরণের কোন অংশে?",
    options: <String>[
      "ধ্বনিতত্ত্বে",
      "বাক্যতত্ত্বে",
      "রূপতত্ত্বে",
      "অর্থতত্ত্বে",
    ],
    answerIndex: 2,
    explanation: "শব্দের গঠন, শ্রেণিবিভাগ ও রূপান্তর ব্যাকরণের রূপতত্ত্ব (শব্দতত্ত্ব) অংশে আলোচিত হয়।",
  ),
  BanglaGrammarStudyTopicQuestion(
    question: "'লেক্সিকোগ্রাফি' কোন বিষয় নিয়ে আলোচনা করে?",
    options: <String>[
      "ধ্বনিতত্ত্ব",
      "অর্থতত্ত্ব",
      "শব্দতত্ত্ব",
      "অভিধানতত্ত্ব",
    ],
    answerIndex: 3,
    explanation: "ইংরেজি 'Lexicography' শব্দের অর্থ অভিধানতত্ত্ব বা অভিধান সংকলন বিদ্যা।",
  ),
  BanglaGrammarStudyTopicQuestion(
    question: "রূপতত্ত্বের অন্তর্ভুক্ত কোনটি?",
    options: <String>["প্রতিশব্দ", "বাগধারা", "ক্রিয়াবিশেষণ", "উক্তি"],
    answerIndex: 2,
    explanation: "ক্রিয়াবিশেষণ একটি পদ বা শব্দের শ্রেণি, তাই এটি রূপতত্ত্বের অন্তর্ভুক্ত। অন্যদিকে প্রতিশব্দ ও বাগধারা অর্থতত্ত্বে এবং উক্তি বাক্যতত্ত্বে আলোচিত হয়।",
  ),
];
