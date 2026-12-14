class QuizQuestion {
  final String id;
  final String culture;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final String image;

  const QuizQuestion({
    required this.id,
    required this.culture,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    required this.image,
  });

  bool isCorrect(int selectedIndex) {
    return selectedIndex == correctIndex;
  }
}
