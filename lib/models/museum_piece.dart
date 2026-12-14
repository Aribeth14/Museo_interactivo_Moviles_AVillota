class MuseumPiece {
  final String id;
  final String name;
  final String culture;
  final String period;
  final String description;
  final String image;

  final String material;
  final String region;
  final String historicalDate;
  final String characteristics;
  final String culturalMeaning;
  final String culturalImportance;
  final String funFact;

  final String? sourceUrl;
  final String? modelId;

  const MuseumPiece({
    required this.id,
    required this.name,
    required this.culture,
    required this.period,
    required this.description,
    required this.image,
    this.material = 'Por documentar',
    this.region = 'Ecuador',
    this.historicalDate = 'Por documentar',
    this.characteristics = '',
    this.culturalMeaning = '',
    this.culturalImportance = '',
    this.funFact = '',
    this.sourceUrl,
    this.modelId,
  });

  bool get hasInteractiveModel => modelId != null;
}
