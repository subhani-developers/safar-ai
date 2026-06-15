class TravelPhraseCategory {
  const TravelPhraseCategory({required this.title, required this.phrases});

  final String title;
  final List<TravelPhrase> phrases;
}

class TravelPhrase {
  const TravelPhrase(this.source, this.translation);

  final String source;
  final String translation;
}
