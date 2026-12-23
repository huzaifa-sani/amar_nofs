import 'package:cubit_template/features/seerah/models/seerah_chapter.dart';

class SeerahCatalog {
  SeerahCatalog._();

  static const List<SeerahChapter> chapters = [
    SeerahChapter(
      id: 'birth',
      orderLabel: '১. জন্ম ও শৈশব',
      title: 'মক্কায় নূরের আগমন',
      summary:
          'রাসূলুল্লাহ ﷺ ৫৭০ খ্রিস্টাব্দে মক্কায় জন্মগ্রহণ করেন। শৈশবেই তিনি সত্যবাদিতা ও আমানতদারির জন্য পরিচিত হন।',
      quiz: SeerahQuiz(
        question: 'রাসূলুল্লাহ ﷺ কোন শহরে জন্মগ্রহণ করেন?',
        options: ['মদিনা', 'মক্কা', 'তায়েফ'],
        correctIndex: 1,
      ),
    ),
    SeerahChapter(
      id: 'youth',
      orderLabel: '২. যৌবন ও নবুয়তের প্রস্তুতি',
      title: 'আল-আমিন থেকে হেরা গুহা',
      summary:
          'ব্যবসা, খাদিজা (রা.)-এর সঙ্গে বিবাহ এবং হেরা গুহায় ধ্যান—এ সময় তাঁর চরিত্র পুরো সমাজে আস্থার প্রতীক হয়ে ওঠে।',
      quiz: SeerahQuiz(
        question: 'নবুয়তের আগে মানুষ তাঁকে কোন নামে ডাকত?',
        options: ['আল-আমিন', 'আল-ফারুক', 'সাইফুল্লাহ'],
        correctIndex: 0,
      ),
    ),
    SeerahChapter(
      id: 'revelation',
      orderLabel: '৩. প্রথম ওহি',
      title: 'হেরায় প্রথম আয়াত',
      summary:
          'রমজানের এক রাতে জিবরাইল (আ.) এসে বলেন, “পড়ো।” এখান থেকেই শেষ নবুয়তের যাত্রা শুরু হয়।',
      quiz: SeerahQuiz(
        question: 'প্রথম ওহি কোন গুহায় নাজিল হয়?',
        options: ['সাওর', 'হেরা', 'উহুদ'],
        correctIndex: 1,
      ),
    ),
    SeerahChapter(
      id: 'dawah',
      orderLabel: '৪. গোপন ও প্রকাশ্য দাওয়াহ',
      title: 'সত্যের প্রথম ডাক',
      summary:
          'প্রথমে নিকটজনদের, তারপর সাফা পাহাড় থেকে প্রকাশ্যে তাওহিদের দাওয়াত দেওয়া হয়। ধৈর্যই ছিল এই অধ্যায়ের মূল শক্তি।',
      quiz: SeerahQuiz(
        question: 'প্রকাশ্য দাওয়াতের সময় তিনি কোন পাহাড়ে উঠেছিলেন?',
        options: ['সাওর', 'সাফা', 'আরাফাত'],
        correctIndex: 1,
      ),
    ),
    SeerahChapter(
      id: 'trial',
      orderLabel: '৫. নির্যাতন ও হিজরতের প্রস্তুতি',
      title: 'ধৈর্যের কঠিন বছরগুলো',
      summary:
          'মুসলমানদের ওপর নির্যাতন বাড়ে। কিছু সাহাবি হাবশায় হিজরত করেন। শিয়াবে আবি তালিবের অবরোধও এই সময়ের ঘটনা।',
      quiz: SeerahQuiz(
        question: 'প্রথম হিজরত কোন দেশের দিকে হয়েছিল?',
        options: ['হাবশা', 'সিরিয়া', 'ইয়েমেন'],
        correctIndex: 0,
      ),
    ),
    SeerahChapter(
      id: 'sorrow',
      orderLabel: '৬. দুঃখের বছর ও তায়েফ',
      title: 'সবরের চূড়ান্ত পরীক্ষা',
      summary:
          'খাদিজা (রা.) ও আবু তালিবের ইন্তেকালের পর তায়েফের কষ্ট আসে। তবু তিনি উম্মতের জন্য দোয়া ছাড়েননি।',
      quiz: SeerahQuiz(
        question: 'দুঃখের বছরে কোন দুজন প্রিয়জন ইন্তেকাল করেন?',
        options: [
          'খাদিজা (রা.) ও আবু তালিব',
          'হামজা (রা.) ও জাফর (রা.)',
          'আবু বকর (রা.) ও উমর (রা.)',
        ],
        correctIndex: 0,
      ),
    ),
    SeerahChapter(
      id: 'isra',
      orderLabel: '৭. ইসরা ও মিরাজ',
      title: 'আসমানের সফর',
      summary:
          'এক রাতে মসজিদুল হারাম থেকে মসজিদুল আকসা, তারপর ঊর্ধ্বলোকে ভ্রমণ। এই সফরেই পাঁচ ওয়াক্ত নামাজ ফরজ হয়।',
      quiz: SeerahQuiz(
        question: 'মিরাজে কয় ওয়াক্ত নামাজ ফরজ হয়?',
        options: ['তিন', 'পাঁচ', 'সাত'],
        correctIndex: 1,
      ),
    ),
    SeerahChapter(
      id: 'hijrah',
      orderLabel: '৮. মদিনায় হিজরত',
      title: 'নতুন সমাজের সূচনা',
      summary:
          'মক্কা ছেড়ে মদিনায় হিজরত ইসলামি ইতিহাসের মোড় ঘুরিয়ে দেয়। এখান থেকেই হিজরি সনের গণনা শুরু।',
      quiz: SeerahQuiz(
        question: 'হিজরতের সময় তিনি কোন গুহায় আশ্রয় নেন?',
        options: ['হেরা', 'সাওর', 'সিনাই'],
        correctIndex: 1,
      ),
    ),
    SeerahChapter(
      id: 'madinah',
      orderLabel: '৯. মদিনার সমাজ',
      title: 'মসজিদ, ভ্রাতৃত্ব ও অঙ্গীকার',
      summary:
          'মসজিদে নববী নির্মাণ, মুহাজির-আনসার ভ্রাতৃত্ব এবং মদিনা সনদ—ন্যায়ভিত্তিক সমাজের ভিত্তি এখানেই গড়ে ওঠে।',
      quiz: SeerahQuiz(
        question: 'মদিনায় প্রথম নির্মিত মসজিদ কোনটি?',
        options: ['মসজিদে কুবা', 'মসজিদে নববী', 'মসজিদুল আকসা'],
        correctIndex: 0,
      ),
    ),
    SeerahChapter(
      id: 'badr',
      orderLabel: '১০. বদর যুদ্ধ',
      title: 'সত্যের প্রথম বড় বিজয়',
      summary:
          'হিজরি ২ সালে বদর প্রান্তরে অল্পসংখ্যক মুসলমান আল্লাহর সাহায্যে বিজয় লাভ করেন।',
      quiz: SeerahQuiz(
        question: 'বদর যুদ্ধ কোন হিজরি সালে হয়?',
        options: ['১ম', '২য়', '৩য়'],
        correctIndex: 1,
      ),
    ),
    SeerahChapter(
      id: 'uhud',
      orderLabel: '১১. উহুদ যুদ্ধ',
      title: 'আনুগত্যের শিক্ষা',
      summary:
          'উহুদে সাময়িক বিপর্যয় আসে তীরন্দাজদের স্থান ত্যাগের কারণে। এখান থেকে আনুগত্যের গভীর শিক্ষা মেলে।',
      quiz: SeerahQuiz(
        question: 'উহুদ যুদ্ধে কোন পাহাড় গুরুত্বপূর্ণ ছিল?',
        options: ['উহুদ', 'সাফা', 'আবু কুবাইস'],
        correctIndex: 0,
      ),
    ),
    SeerahChapter(
      id: 'khandaq',
      orderLabel: '১২. খন্দক যুদ্ধ',
      title: 'পরিখা ও ঐক্য',
      summary:
          'মদিনা রক্ষায় পরিখা খনন করা হয়। ধৈর্য, পরামর্শ ও ঐক্য এই যুদ্ধের মূল শিক্ষা।',
      quiz: SeerahQuiz(
        question: 'খন্দক অর্থ কী?',
        options: ['পরিখা', 'তলোয়ার', 'দুর্গ'],
        correctIndex: 0,
      ),
    ),
    SeerahChapter(
      id: 'hudaybiyah',
      orderLabel: '১৩. হুদায়বিয়ার সন্ধি',
      title: 'প্রকাশ্য বিজয়ের পথ',
      summary:
          'বাহ্যত কঠিন শর্তের সন্ধি পরে ইসলামের দ্রুত বিস্তারের দরজা খুলে দেয়। কুরআন একে “ফাতহুম মুবিন” বলেছে।',
      quiz: SeerahQuiz(
        question: 'হুদায়বিয়ার সন্ধি কাদের সঙ্গে হয়?',
        options: ['কুরাইশ', 'রোমান', 'পারস্য'],
        correctIndex: 0,
      ),
    ),
    SeerahChapter(
      id: 'fath',
      orderLabel: '১৪. মক্কা বিজয়',
      title: 'ক্ষমার মহান দৃষ্টান্ত',
      summary:
          'হিজরি ৮ সালে মক্কা বিজিত হয়। তিনি প্রতিশোধ নেননি, বরং সাধারণ ক্ষমা ঘোষণা করেন।',
      quiz: SeerahQuiz(
        question: 'মক্কা বিজয়ের পর তিনি কী ঘোষণা করেন?',
        options: ['প্রতিশোধ', 'সাধারণ ক্ষমা', 'নির্বাসন'],
        correctIndex: 1,
      ),
    ),
    SeerahChapter(
      id: 'farewell',
      orderLabel: '১৫. বিদায় হজ ও ওফাত',
      title: 'শেষ ভাষণ থেকে চিরবিদায়',
      summary:
          'বিদায় হজে মানবতার অধিকার, নারীর মর্যাদা ও ভ্রাতৃত্বের ঘোষণা দেন। এরপর ১১ হিজরিতে তিনি মদিনায় ইন্তেকাল করেন।',
      quiz: SeerahQuiz(
        question: 'রাসূলুল্লাহ ﷺ কোথায় ইন্তেকাল করেন?',
        options: ['মক্কা', 'মদিনা', 'তায়েফ'],
        correctIndex: 1,
      ),
    ),
  ];
}
