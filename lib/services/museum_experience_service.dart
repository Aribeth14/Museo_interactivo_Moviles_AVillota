import '../models/museum_piece.dart';
import '../models/ar_object.dart';

enum MuseumExperienceMode { augmentedReality, educational }

class MuseumExperienceService {
  ArObjectType? getInteractiveModel(MuseumPiece piece) {
    final model = ArObjectType.fromId(piece.modelId);

    if (model == null || !model.isMuseumPiece) {
      return null;
    }

    return model;
  }

  MuseumExperienceMode resolveExperience(MuseumPiece piece) {
    if (getInteractiveModel(piece) != null) {
      return MuseumExperienceMode.augmentedReality;
    }

    return MuseumExperienceMode.educational;
  }

  bool canExploreInAr(MuseumPiece piece) {
    return resolveExperience(piece) == MuseumExperienceMode.augmentedReality;
  }

  String getExperienceMessage(MuseumPiece piece) {
    if (canExploreInAr(piece)) {
      return 'Explora una recreación tridimensional de esta pieza cultural.';
    }

    return 'Esta pieza está disponible mediante su ficha educativa.';
  }
}
