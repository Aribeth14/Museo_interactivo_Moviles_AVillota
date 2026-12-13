
class MuseumPiece {
  final String id;
  final String name;
  final String culture;
  final String period;
  final String description;
  final String image;
  final String? modelId;

  const MuseumPiece({
    required this.id,
    required this.name,
    required this.culture,
    required this.period,
    required this.description,
    required this.image,
    this.modelId,
  });

  bool get hasInteractiveModel => modelId != null;
}

