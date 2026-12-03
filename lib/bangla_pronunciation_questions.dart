class BanglaPronunciationQuestion {
  final String question;
  final List<String> options;
  final int answerIndex;
  final String explanation;

  const BanglaPronunciationQuestion({
    required this.question,
    required this.options,
    required this.answerIndex,
    required this.explanation,
  });
}

const banglaPronunciationQuestions = <BanglaPronunciationQuestion>[
  BanglaPronunciationQuestion(
    question: '\'আহ্বান\' শব্দেরপ্রমিতউচ্চারণ—',
    options: <String>['আহোব্বান', 'আহোভান', 'আউভান্', 'আওভান্'],
    answerIndex: 3,
    explanation: '\'হ্‌ব\' যুক্তবর্ণটিবাংলায় \'ওভ\' হিসেবেউচ্চারিতহয়, তাই \'আহ্বান\'-এরপ্রমিতউচ্চারণ \'আওভান্\'।',
  ),
  BanglaPronunciationQuestion(
    question: '\'অভিনব\' শব্দেরশুদ্ধউচ্চারণকোনটি?',
    options: <String>['ওভিনবো', 'অভিনবো', 'ওভিনব', 'অভিনব'],
    answerIndex: 0,
    explanation: 'শব্দেরআদিতে \'অ\'-এরপরে ই-কারথাকায় \'অ\' সংবৃতহয়ে \'ও\'-কারেরমতোএবংশব্দেরঅন্ত্য \'অ\' ও-কারান্ত (বো) উচ্চারিতহয়।',
  ),
  BanglaPronunciationQuestion(
    question: '\'অধ্যাপক\' শব্দেরপ্রমিতউচ্চারণ—',
    options: <String>['অদ্ধাপক', 'অদ্ধঅপোক', 'ওদ্ধাপোক্', 'ওধধাপোক্'],
    answerIndex: 2,
    explanation: 'য-ফলারকারণেপ্রথম \'অ\' সংবৃতহয়ে \'ও\' এবং \'ধ\' দ্বিত্বহয়ে \'দ্ধ\' উচ্চারিতহয়; শেষের \'ক\' হসন্তযুক্তহয়।',
  ),
  BanglaPronunciationQuestion(
    question: '\'অক্ষর\' শব্দেরকোনউচ্চারণটিশুদ্ধ?',
    options: <String>['ওক্‌খোর', 'অক্‌খোর', 'ওক্‌খর', 'অক্‌খর'],
    answerIndex: 0,
    explanation: '\'ক্ষ\' যুক্তবর্ণেরপূর্বেথাকাআদ্য \'অ\' সংবৃতহয়ে \'ও\' এবং \'ক্ষ\' (ক্+খ) এরপ্রভাবে \'খ\' ও-কারান্ত (খো) উচ্চারিতহয়।',
  ),
  BanglaPronunciationQuestion(
    question: 'বাংলাশব্দ \'অধ্যাপক\' এরঠিকউচ্চারণকোনটি?',
    options: <String>['ওদ্ধাপোক্', 'অধ্যাপোক', 'অধ্যাওক', 'ওদ্ধাপক'],
    answerIndex: 0,
    explanation: 'য-ফলারপূর্বেথাকাআদ্য \'অ\' সংবৃতহয়ে \'ও\' উচ্চারিতহয়এবংব্যঞ্জনেরদ্বিত্বঘটে (ওদ্ধাপোক্)।',
  ),
  BanglaPronunciationQuestion(
    question: '\'অজ্ঞাত\' শব্দটিরপ্রকৃতউচ্চারণকোনটি?',
    options: <String>['আগ্‌গাত', 'ওগগাত', 'অগ্‌গ্যাঁতো', 'ওগ্‌গ্যাত'],
    answerIndex: 2,
    explanation: 'শব্দেরআদিতে \'জ্ঞ\' থাকলেতা \'গ্যাঁ\' রূপেনাসিক্যউচ্চারিতহয়এবংঅন্ত্য \'ত\' ও-কারান্ত (তো) হয়।',
  ),
  BanglaPronunciationQuestion(
    question: '\'অনুশাসন\' শব্দেরশুদ্ধউচ্চারণ—',
    options: <String>['ওনুশাশোন্', 'অনুশাশন', 'ওনুশাশন', 'অনুশাশোন্'],
    answerIndex: 0,
    explanation: 'আদ্য \'অ\'-এরপরে উ-কারথাকায় \'অ\' সংবৃতহয়ে \'ও\' এবং \'স\' তালব্য \'শ\' রূপেউচ্চারিতহয়।',
  ),
  BanglaPronunciationQuestion(
    question: '\'অধ্যবসায়\' এরসঠিকউচ্চারণ—',
    options: <String>['ওধধোবশায়', 'অদ্ধোবশায়', 'ওদ্ধোবশায়্', 'ওধবসায়'],
    answerIndex: 2,
    explanation: 'য-ফলারপ্রভাবেআদ্য \'অ\' সংবৃত \'ও\' হয়এবং \'ধ\' দ্বিত্বহয়ে \'দ্ধো\' রূপেউচ্চারিতহয়।',
  ),
  BanglaPronunciationQuestion(
    question: 'নিচেরকোনটি \'অধিকতর\' এরসঠিকউচ্চারণ?',
    options: <String>['অধিকতরো', 'অধিকোতোরো', 'অধিকতরও', 'অধিকোতোরও'],
    answerIndex: 1,
    explanation: '\'তর\' প্রত্যয়ান্তবিশেষণশব্দেরঅন্ত্য \'অ\' ও-কারান্তউচ্চারিতহয় (অধিকোতোরো)। (উল্লেখ্য, আদ্য \'অ\' সংবৃতহয়ে \'ওধিকোতোরো\' হওয়াঅধিকপ্রমিত, তবেপ্রদত্তঅপশনগুলোরমধ্যে \'খ\' সঠিক)।',
  ),
  BanglaPronunciationQuestion(
    question: '\'অভিব্যক্তি\' শব্দটিরযথাযথউচ্চারণকোনটি?',
    options: <String>[
      'অভিব্যক্তি',
      'অভিবব্যাপ্তি',
      'অভিব্যাপ্তি',
      'ওভিব্‌ব্যাক্‌তি',
    ],
    answerIndex: 3,
    explanation: 'ই-কারেরপূর্বেথাকাআদ্য \'অ\' সংবৃত \'ও\' এবং য-ফলাযুক্ত \'ব্য\' দ্বিত্বহয়ে \'ব্‌ব্যা\' উচ্চারিতহয়।',
  ),
  BanglaPronunciationQuestion(
    question: 'নিচেরকোনটি \'অনুগ্রহ\' এরসঠিকউচ্চারণ?',
    options: <String>['অনুগ্‌গ্রোহো', 'ওনুগ্রোহো', 'ওনুগ্‌গ্রোহো', 'ওনুগ্রহ'],
    answerIndex: 2,
    explanation: 'উ-কারেরপূর্বেথাকাআদ্য \'অ\' সংবৃত \'ও\' হয়, র-ফলারকারণে \'গ\' দ্বিত্বহয়এবংঅন্ত্য \'হ\' ও-কারান্ত (হো) উচ্চারিতহয়।',
  ),
  BanglaPronunciationQuestion(
    question: '\'অপরাহ্ণ\' এরসঠিকউচ্চারণকোনটি?',
    options: <String>['অপোরান্‌হো', 'অপরান্‌হো', 'অপরানহ', 'অপরাহ্ণ'],
    answerIndex: 0,
    explanation: '\'হ্ণ\' (হ্ + ণ) যুক্তবর্ণটিবাংলাউচ্চারণে \'ন্‌হ\' রূপেউল্টেযায়এবংঅন্ত্য \'হ\' ও-কারান্ত (হো) হয়।',
  ),
  BanglaPronunciationQuestion(
    question: 'নিচেরকোনটি \'গ্রীষ্ম\' এরসঠিকউচ্চারণ?',
    options: <String>['গ্রিশ্‌শোঁ', 'গ্রিশ্‌সো', 'গ্রিসশো', 'গ্রিষশোঁ'],
    answerIndex: 0,
    explanation: 'ম-ফলারকারণে \'ষ\' দ্বিত্ব ও অনুনাসিক (চন্দ্রবিন্দুযুক্ত) হয়ে \'শ্‌শোঁ\' রূপেউচ্চারিতহয়।',
  ),
  BanglaPronunciationQuestion(
    question: '\'জয়ধ্বনি\' শব্দটিরসঠিকউচ্চারণকোনটি?',
    options: <String>['জয়দ্‌ধোনি', 'জয়োদ্‌ধোনি', 'যয়োদ্‌ধোনি', 'জয়োধ্বনি'],
    answerIndex: 1,
    explanation: 'ব-ফলারপ্রভাবে \'ধ\' দ্বিত্ব ও ও-কারান্ত (দ্‌ধো) হয়এবং \'জয়\'-এর \'য়\' ও-কারান্ত (য়ো) উচ্চারিতহয়।',
  ),
  BanglaPronunciationQuestion(
    question: '\'সুদৃষ্টি\' শব্দেরপ্রমিতউচ্চারণকোনটি?',
    options: <String>['সুদৃশটি', 'শুদৃষ্টি', 'শোদৃশটি', 'শুদৃশ্‌টি'],
    answerIndex: 3,
    explanation: 'দন্ত্য \'স\' বাংলায়তালব্য \'শ\' এবংমূর্ধন্য \'ষ\' তালব্য \'শ\' রূপেউচ্চারিতহয়।',
  ),
  BanglaPronunciationQuestion(
    question: '\'সুন্দর\' শব্দেরপ্রমিতউচ্চারণকোনটি?',
    options: <String>['শুন্‌দোর', 'শুনদর', 'সুনদর', 'শোনদর'],
    answerIndex: 0,
    explanation: 'দন্ত্য \'স\' তালব্য \'শ\' রূপেএবংযুক্তব্যঞ্জনেরপূর্বেথাকা \'দ\' ও-কারান্ত (দো) উচ্চারিতহয়।',
  ),
  BanglaPronunciationQuestion(
    question: '\'সম্মান\' শব্দেরপ্রমিতউচ্চারণ—',
    options: <String>['শম্‌মান্', 'শনমান্', 'শোনমান', 'সোনমান্'],
    answerIndex: 0,
    explanation: 'দন্ত্য \'স\' তালব্য \'শ\' রূপেউচ্চারিতহয়এবং \'ম্ম\' দ্বিত্বউচ্চারিতহয় (শম্‌মান্)।',
  ),
  BanglaPronunciationQuestion(
    question: 'কোনটিসঠিকউচ্চারণনয়?',
    options: <String>[
      'তীব্র- তিব্‌ব্রো',
      'শূন্য- শুনন',
      'দুঃসাহস- দুশ্‌শাহোশ্',
      'লক্ষ্য- লোক্‌খো',
    ],
    answerIndex: 1,
    explanation: '\'শূন্য\' শব্দেরসঠিকউচ্চারণ \'শুন্‌নো\', তাই \'শুনন\' সঠিকনয়। বাকিতিনটিসঠিক।',
  ),
  BanglaPronunciationQuestion(
    question: 'নিচেরকোনবানানটিপ্রমিত?',
    options: <String>['শিরঃচ্ছেদ', 'শিরশ্ছেদ', 'শিরোঃচ্ছেদ', 'শিরচ্ছেদ'],
    answerIndex: 1,
    explanation:
        'বিসর্গসন্ধিরনিয়মানুসারেশিরঃ + ছেদ = শিরশ্ছেদবানানটিইপ্রমিত ও শুদ্ধ।',
  ),
  BanglaPronunciationQuestion(
    question: 'কোনউচ্চারণটিপ্রমিতনয়?',
    options: <String>[
      'সমুদ্র→শোমুদ্‌দ্রো',
      'শ্রাবণ→স্রাবোন্',
      'বাগ্মী→বাগ্‌গিঁ',
      'আহ্বান→আহোবান্',
    ],
    answerIndex: 3,
    explanation: '\'আহ্বান\'-এরপ্রমিতউচ্চারণ \'আওভান্\', \'আহোবান্\' নয়।',
  ),
  BanglaPronunciationQuestion(
    question: '\'তীব্র\' শব্দটিরশুদ্ধউচ্চারণকোনটি?',
    options: <String>['তীব্‌ব্রো', 'তিব্‌ব্রো', 'তিব্রো', 'তীবরো'],
    answerIndex: 1,
    explanation: 'উচ্চারণলেখারসময়দীর্ঘস্বর (ঈ) হ্রস্বস্বরে (ই) রূপান্তরিতহয়এবং র-ফলারকারণে \'ব\' দ্বিত্বহয়।',
  ),
  BanglaPronunciationQuestion(
    question: '\'স্বজন\' শব্দেরঠিকউচ্চারণ—',
    options: <String>['সজন', 'সজোন', 'শজন', 'শজোন্'],
    answerIndex: 3,
    explanation: 'শব্দেরআদিতে \'স\'-এরসাথে ব-ফলাথাকলে ব-ফলাঅনুচ্চারিতথাকেএবং \'স\' তালব্য \'শ\' রূপেউচ্চারিতহয়।',
  ),
  BanglaPronunciationQuestion(
    question: '\'ব্রাহ্ম\' শব্দটিরউচ্চারণকোনটি?',
    options: <String>['ব্রামমো', 'ব্রামভো', 'ব্রাম্‌হো', 'ব্রাহ্ম'],
    answerIndex: 2,
    explanation: '\'হ্ম\' (হ্ + ম) যুক্তবর্ণটিউচ্চারণেউল্টেগিয়ে \'ম্‌হ\' রূপেউচ্চারিতহয়।',
  ),
  BanglaPronunciationQuestion(
    question: '\'তত্ত্বাবধান\' এরসঠিকউচ্চারণ—',
    options: <String>['তত্যাবধান', 'তত্‌তাবধান্', 'তংতাবধান', 'তহতাবধান্'],
    answerIndex: 1,
    explanation: '\'ত্ত্ব\' (ত্ + ত্ + ব) যুক্তবর্ণে ব-ফলাঅনুচ্চারিতথেকেকেবল \'ত\' দ্বিত্বউচ্চারিতহয়।',
  ),
  BanglaPronunciationQuestion(
    question: '\'কিংবদন্তী\' এরসঠিকউচ্চারণকোনটি?',
    options: <String>[
      'কিন্তুবদন্তি',
      'কিঙ্‌বদোন্‌তি',
      'কিংবদোন্‌তি',
      'কিংবদন্তি',
    ],
    answerIndex: 1,
    explanation:
        'অনুস্বার (ং) উচ্চারণে \'ঙ্\' রূপেলেখাহয়এবং \'দ\' ও-কারান্তউচ্চারিতহয়।',
  ),
  BanglaPronunciationQuestion(
    question: '\'পরিতৃপ্ত\' এরসঠিকউচ্চারণকোনটি?',
    options: <String>['পরিতৃশটো', 'পরিতৃশ্ট', 'পোরিতৃপ্‌তো', 'পরিতৃসটো'],
    answerIndex: 2,
    explanation: 'ই-কারেরপূর্বেথাকাআদ্য \'অ\' সংবৃত \'ও\' হয়এবংঅন্ত্যযুক্তবর্ণ \'প্ত\' ও-কারান্ত (প্‌তো) উচ্চারিতহয়।',
  ),
  BanglaPronunciationQuestion(
    question: '\'অর্ঘ্য\' এরসঠিকউচ্চারণকোনটি?',
    options: <String>['অরঘো', 'অরঘ্য', 'অরগো', 'ওর্‌ঘো'],
    answerIndex: 3,
    explanation: 'য-ফলাযুক্তব্যঞ্জনেরপূর্বেথাকাআদ্য \'অ\' সংবৃত \'ও\' হয়এবংঅন্ত্য \'ঘ্য\' ও-কারান্ত (ঘো) উচ্চারিতহয়।',
  ),
  BanglaPronunciationQuestion(
    question: 'নিচেরকোনটি \'প্রত্যক্ষ\' এরসঠিকউচ্চারণ?',
    options: <String>[
      'প্রোত্‌তোক্‌খো',
      'প্রত্তোক্‌খো',
      'প্রততখগ',
      'প্রাততখগোঁ',
    ],
    answerIndex: 0,
    explanation: 'য-ফলারপ্রভাবে \'প্র\'-এর \'অ\' সংবৃত \'ও\' (প্রো) এবং \'ক্ষ\' (ক্‌খ) ও-কারান্তউচ্চারিতহয়।',
  ),
  BanglaPronunciationQuestion(
    question: '\'রাষ্ট্রপতি\' এরসঠিকউচ্চারণকোনটি?',
    options: <String>[
      'রাষ্ট্রপোতি',
      'রাষ্ট্রপতি',
      'রাষ্ট্রোপতি',
      'রাশ্‌ট্রোপোতি',
    ],
    answerIndex: 3,
    explanation: 'মূর্ধন্য \'ষ\' তালব্য \'শ\' রূপেএবং র-ফলাযুক্ত \'ট্র\' ও-কারান্ত (ট্রো) উচ্চারিতহয়।',
  ),
  BanglaPronunciationQuestion(
    question: '\'ব্রহ্মাণ্ড\' এরসঠিকউচ্চারণকোনটি?',
    options: <String>['ব্রোম্‌হান্‌ডো', 'ব্রমহানডো', 'ব্রমহানড', 'ব্রমহত'],
    answerIndex: 0,
    explanation: '\'হ্ম\' উচ্চারণে \'ম্‌হ\' এবং \'ণ্ড\' (ণ্+ড) উচ্চারণে \'ন্‌ডো\' রূপেউচ্চারিতহয়।',
  ),
  BanglaPronunciationQuestion(
    question: '\'লক্ষণ\' শব্দেরপ্রমিতউচ্চারণ—',
    options: <String>['লোক্‌খন্', 'লক্‌খোন্', 'লোক্‌খোন্', 'লকখন'],
    answerIndex: 2,
    explanation: '\'ক্ষ\' যুক্তবর্ণেরপূর্বেথাকাআদ্য \'অ\' সংবৃতহয়ে \'ও\' এবং \'ক্ষ\'-এরপ্রভাবে \'খ\' ও-কারান্তউচ্চারিতহয়।',
  ),
  BanglaPronunciationQuestion(
    question: '\'ঙ\' ধ্বনিটিরসঠিকউচ্চারণ—',
    options: <String>['উমো', 'উম্যা', 'উয়ো', 'ইয়ো'],
    answerIndex: 2,
    explanation: 'বাংলাবর্ণমালারপঞ্চমব্যঞ্জনবর্ণ \'ঙ\'-এরপ্রমিত ও শুদ্ধউচ্চারণহলো \'উয়ো\' (বাউঁয়ো)।',
  ),
  BanglaPronunciationQuestion(
    question: '\'মণিমঞ্জুষা\' শব্দটিরপ্রমিতউচ্চারণহলো—',
    options: <String>[
      'মণিমোঞজুশা',
      'মণিমোনজুসা',
      'মোণিমোনজুযা',
      'মোনিমোন্‌জুশা',
    ],
    answerIndex: 3,
    explanation: 'ই-কারেরপূর্বেথাকাআদ্য \'অ\' সংবৃত \'ও\' হয়এবংমূর্ধন্য \'ষ\' তালব্য \'শ\' রূপেউচ্চারিতহয়।',
  ),
  BanglaPronunciationQuestion(
    question: '\'গ্রাহ্য\' শব্দেরসঠিকউচ্চারণগতবানানহলো—',
    options: <String>['গ্রাজ্‌হো', 'গ্রাজ্‌জো', 'গ্রাজ্‌ঝো', 'গ্রাযঝো'],
    answerIndex: 2,
    explanation:
        '\'হ্য\' (হ্ + য) যুক্তবর্ণটিবাংলায়মহাপ্রাণ \'জ্‌ঝ\' রূপেউচ্চারিতহয়।',
  ),
  BanglaPronunciationQuestion(
    question: '\'যুগ্ম\' শব্দেরউচ্চারণকোনটি?',
    options: <String>['জুগনো', 'জুগ্‌মো', 'জগমো', 'যুগমো'],
    answerIndex: 1,
    explanation: 'শব্দেরআদিতে \'য\' বর্গীয় \'জ\' রূপেএবংঅন্ত্য \'গ্ম\' ও-কারান্ত (গ্‌মো) উচ্চারিতহয়।',
  ),
  BanglaPronunciationQuestion(
    question: 'বাংলাভাষায় \'এ\' হরফটিরউচ্চারণকতপ্রকারেরহয়?',
    options: <String>['এক', 'দুই', 'তিন', 'চার'],
    answerIndex: 2,
    explanation: 'বাংলাভাষায় \'এ\' ধ্বনিরউচ্চারণতিনপ্রকার: ১. সংবৃতবাস্বাভাবিক এ (যেমন: দেশ), ২. বিবৃতবাঅ্যা (যেমন: এক, খেলা) এবং ৩. অর্ধ-সংবৃতবাহ্রস্ব এ (যেমন: যে, সে)।',
  ),
  BanglaPronunciationQuestion(
    question: '\'সন্তরণ\' শব্দেরপ্রমিতউচ্চারণহলো—',
    options: <String>['সন্‌তোরন্', 'শন্তরোন্', 'শন্‌তোরোন্', 'সন্তরোন্'],
    answerIndex: 2,
    explanation:
        'দন্ত্য \'স\' তালব্য \'শ\' রূপেএবং \'ত\' ও \'র\' ও-কারান্তউচ্চারিতহয়।',
  ),
  BanglaPronunciationQuestion(
    question: '\'বিহ্বলতা\' এরপ্রমিতউচ্চারণহলো—',
    options: <String>['বিহভলতা', 'বিউভলতা', 'বিওভলোতা', 'বিওভোলোতা'],
    answerIndex: 1,
    explanation: '\'হ্‌ব\' যুক্তবর্ণটিবাংলায় \'উভ\' বা \'ওভ\' রূপেউচ্চারিতহয়; প্রদত্তঅপশনগুলোরমধ্যে \'খ\' গ্রহণযোগ্য।',
  ),
  BanglaPronunciationQuestion(
    question: '\'রক্ষা\' শব্দেরসংযুক্তবর্ণকোনকোনবর্ণনিয়েগঠিত?',
    options: <String>['ষ+ঞ', 'ক+খ', 'ষ+ক', 'ক+ষ'],
    answerIndex: 3,
    explanation: 'যুক্তবর্ণ \'ক্ষ\' গঠিতহয়ক্ + ষ এরসমন্বয়ে।',
  ),
  BanglaPronunciationQuestion(
    question: '\'ক্ষ্ম\' এরবিশ্লিষ্টরূপ—',
    options: <String>['ক্ষ+ম', 'খ+হ+ম', 'ক+ষ+ণ', 'ক+ষ+ম'],
    answerIndex: 3,
    explanation: '\'ক্ষ্ম\' যুক্তবর্ণটিতেতিনটিব্যঞ্জনবর্ণরয়েছে: ক্ + ষ্ + ম (যেমন: লক্ষ্মী)।',
  ),
  BanglaPronunciationQuestion(
    question: '\'হ্ম\' যুক্তবর্ণটিকীভাবেগঠিতহয়েছে?',
    options: <String>['হ+ম', 'ক+ষ', 'ষ+ম', 'ম+হ'],
    answerIndex: 0,
    explanation: '\'হ্ম\' যুক্তবর্ণটিহ্ + ম এরসমন্বয়েগঠিত (যেমন: ব্রহ্মপুত্র), যদিওএরউচ্চারণ \'ম্‌হ\' হয়।',
  ),
  BanglaPronunciationQuestion(
    question: '\'ষ্ণ\' যুক্তবর্ণটিভাঙলেকোনদুটিবর্ণপাওয়াযায়?',
    options: <String>['ষ+ণ', 'ষ+ঞ', 'ষ+ন', 'ষ+ঙ'],
    answerIndex: 0,
    explanation: '\'ষ্ণ\' যুক্তবর্ণটিমূর্ধন্যষ্ + মূর্ধন্য ণ এরসমন্বয়েগঠিত (যেমন: কৃষ্ণ, উষ্ণ)।',
  ),
  BanglaPronunciationQuestion(
    question: '\'জ্ঞ\' যুক্তবর্ণটিকোনকোনবর্ণেরমিলনেগঠিতহয়?',
    options: <String>['গ+ঞ', 'ঞ+জ', 'ঞ+চ', 'জ+ঞ'],
    answerIndex: 3,
    explanation:
        '\'জ্ঞ\' যুক্তবর্ণটিবর্গীয়জ্ + ঞ এরমিলনেগঠিত (যেমন: জ্ঞান, বিজ্ঞান)।',
  ),
  BanglaPronunciationQuestion(
    question: '\'বিজ্ঞান\' শব্দেরযুক্তবর্ণেরসঠিকরূপকোনটি?',
    options: <String>['জ+ঞ', 'ঞ+গ', 'ঞ+জ', 'গ+ঞ'],
    answerIndex: 0,
    explanation:
        '\'বিজ্ঞান\' শব্দেথাকাযুক্তবর্ণটিহলো \'জ্ঞ\', যাজ্ + ঞ নিয়েগঠিত।',
  ),
  BanglaPronunciationQuestion(
    question: 'যথাক্রমেক্ষএবংহ্মএরবিশিষ্টরূপদেখান।',
    options: <String>['ষ+ঞ, হ+ণ', 'ষ+ন, হ+ণ', 'ষ+ণ, হ+ন', 'ক+ষ, হ+ম'],
    answerIndex: 3,
    explanation: 'ছবিতে \'গ\' উত্তরচিহ্নিতথাকলেওতামুদ্রণজনিতভুল; সঠিকবিশ্লিষ্টরূপহলো \'ক্ষ\' = ক্ + ষ এবং \'হ্ম\' = হ্ + ম (অপশনঘ)।',
  ),
  BanglaPronunciationQuestion(
    question: '\'থ\' সংযুক্তবর্ণটিতেকোনকোনবর্ণরয়েছে?',
    options: <String>['ল+ত', 'ল+থ', 'ত+থ', 'থ+ত'],
    answerIndex: 2,
    explanation: '\'ত্থ\' (উত্থান, অশ্বত্থ) যুক্তবর্ণটিত্ + থ এরসমন্বয়েগঠিত।',
  ),
  BanglaPronunciationQuestion(
    question: '\'তৃষ্ণা\' শব্দেকোনকোনবর্ণআছে?',
    options: <String>['ত+র+ষ+ঞ+আ', 'ত+র+ষ+ন+আ', 'ত+র+ক+ষ+আ', 'ত+ঋ+ষ+ণ+আ'],
    answerIndex: 3,
    explanation: '\'তৃষ্ণা\' শব্দেরবর্ণবিশ্লেষণ: ত্ + ঋ + ষ্ + ণ্ + আ।',
  ),
  BanglaPronunciationQuestion(
    question: '\'সুস্পষ্টরূপে\' শব্দটিরকোনবিশ্লেষণঠিক?',
    options: <String>[
      'সুস্পষ্ট+রূপে',
      'সু+স্পষ্ট+রূ+পে',
      'সু+স্পষ্ট+রূপ+এ',
      'সুষ্পষ্ট+রূপ+এ',
    ],
    answerIndex: 2,
    explanation: '\'সু\' উপসর্গ + \'স্পষ্ট\' মূলশব্দ + \'রূপ\' শব্দ + \'এ\' বিভক্তি = সুস্পষ্টরূপে।',
  ),
  BanglaPronunciationQuestion(
    question: '\'দ্ধ\' যুক্তাক্ষরেকোন ২ বর্ণরয়েছে?',
    options: <String>['দ+ব', 'দ+দ', 'দ+ত', 'দ+ধ'],
    answerIndex: 3,
    explanation:
        '\'দ্ধ\' যুক্তাক্ষরটিদ্ + ধ এরসমন্বয়েগঠিত (যেমন: বদ্ধ, যুদ্ধ)।',
  ),
  BanglaPronunciationQuestion(
    question: '\'ক্ষ\' যুক্তাক্ষরটিকোনদুটিবর্ণেরসংযোগেজাত?',
    options: <String>['খ+য', 'ম+হ', 'ক+স', 'ক+ষ'],
    answerIndex: 3,
    explanation: '\'ক্ষ\' যুক্তবর্ণটিক্ + ষ এরসংযোগেগঠিত।',
  ),
  BanglaPronunciationQuestion(
    question: '\'ঞ্জ\' যুক্তবর্ণটিকীভাবেগঠিতহয়েছে?',
    options: <String>['ঞ+ন', 'জ্+ণ', 'ঞ+জ', 'ন্+জ'],
    answerIndex: 2,
    explanation:
        '\'ঞ্জ\' যুক্তবর্ণটিঞ্ + জ এরসমন্বয়েগঠিত (যেমন: অঞ্জলি, গঞ্জ)।',
  ),
  BanglaPronunciationQuestion(
    question: '\'পক্ষী\' শব্দেরসংযুক্তবর্ণকোনকোনবর্ণনিয়েগঠিত?',
    options: <String>['ক+ষ', 'ক+খ', 'য+ন', 'ষ+ঞ'],
    answerIndex: 0,
    explanation:
        '\'পক্ষী\' শব্দেথাকাযুক্তবর্ণটিহলো \'ক্ষ\', যাক্ + ষ নিয়েগঠিত।',
  ),
  BanglaPronunciationQuestion(
    question: '\'উষ্ণ\' শব্দেরযুক্তাক্ষরটিকোনকোনবর্ণেরসমন্বয়েগঠিত?',
    options: <String>['ষ+ন', 'ষ+ণ', 'ষ+ঞ', 'ষ+ঙ'],
    answerIndex: 1,
    explanation: '\'উষ্ণ\' শব্দেথাকা \'ষ্ণ\' যুক্তবর্ণটিষ্ + ণ এরসমন্বয়েগঠিত।',
  ),
  BanglaPronunciationQuestion(
    question: '\'কুজ্ঝটিকা\' শব্দেরযুক্তবর্ণটিকোনদুটিবর্ণেরসংযোগেগঠিতহয়েছে?',
    options: <String>['জ্+ঝ', 'ঝ+ঝ', 'জ্+জ', 'ঝ+ব'],
    answerIndex: 0,
    explanation:
        '\'কুজ্ঝটিকা\' শব্দেথাকা \'জ্ঝ\' যুক্তবর্ণটিবর্গীয়জ্ + ঝ এরসংযোগেগঠিত।',
  ),
  BanglaPronunciationQuestion(
    question: '\'স্থ\' যুক্তবর্ণেকীকীযুক্তবর্ণআছে?',
    options: <String>['ষ+থ', 'হ+থ', 'স+থ', 'স+ত'],
    answerIndex: 2,
    explanation:
        '\'স্থ\' যুক্তবর্ণটিদন্ত্যস্ + থ এরসমন্বয়েগঠিত (যেমন: স্থান, স্থির)।',
  ),
  BanglaPronunciationQuestion(
    question: '\'হ্ম\' এরযুক্তবর্ণকোনটি?',
    options: <String>['হ্+ম', 'হ+ঞ', 'হ+ক্ষ', 'হ+ন'],
    answerIndex: 0,
    explanation: '\'হ্ম\' যুক্তবর্ণটিহ্ + ম এরসমন্বয়েগঠিত।',
  ),
  BanglaPronunciationQuestion(
    question: '\'তীক্ষ্ণ\' শব্দেরযুক্তব্যঞ্জনেরসঠিকবিশ্লেষণকোনটি?',
    options: <String>['ক+ষ+ম', 'ক্+ষ+ন', 'খ+হ+ম', 'ক্+ষ+ণ'],
    answerIndex: 3,
    explanation: '\'তীক্ষ্ণ\' শব্দেথাকাযুক্তবর্ণটিহলো \'ক্ষ্ণ\', যাক্ + ষ্ + ণ নিয়েগঠিত।',
  ),
];
