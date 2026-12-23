class TasbihPhrase {
  const TasbihPhrase({
    required this.arabic,
    required this.bangla,
    required this.meaning,
  });

  final String arabic;
  final String bangla;
  final String meaning;
}

class TasbihCatalog {
  TasbihCatalog._();

  static const List<TasbihPhrase> phrases = [
    TasbihPhrase(
      arabic: 'سُبْحَانَ اللّٰهِ',
      bangla: 'সুবহানাল্লাহ',
      meaning: 'আল্লাহ পবিত্র',
    ),
    TasbihPhrase(
      arabic: 'الْحَمْدُ لِلّٰهِ',
      bangla: 'আলহামদুলিল্লাহ',
      meaning: 'সমস্ত প্রশংসা আল্লাহর',
    ),
    TasbihPhrase(
      arabic: 'اللّٰهُ أَكْبَرُ',
      bangla: 'আল্লাহু আকবার',
      meaning: 'আল্লাহ সবচেয়ে মহান',
    ),
    TasbihPhrase(
      arabic: 'لَا إِلٰهَ إِلَّا اللّٰهُ',
      bangla: 'লা ইলাহা ইল্লাল্লাহ',
      meaning: 'আল্লাহ ছাড়া কোনো উপাস্য নেই',
    ),
    TasbihPhrase(
      arabic: 'أَسْتَغْفِرُ اللّٰهَ',
      bangla: 'আস্তাগফিরুল্লাহ',
      meaning: 'আমি আল্লাহর কাছে ক্ষমা চাই',
    ),
  ];
}
