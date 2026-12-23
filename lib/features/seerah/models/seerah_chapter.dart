class SeerahQuiz {
  const SeerahQuiz({
    required this.question,
    required this.options,
    required this.correctIndex,
  });

  final String question;
  final List<String> options;
  final int correctIndex;
}

class SeerahChapter {
  const SeerahChapter({
    required this.id,
    required this.orderLabel,
    required this.title,
    required this.summary,
    required this.quiz,
  });

  final String id;
  final String orderLabel;
  final String title;
  final String summary;
  final SeerahQuiz quiz;
}
