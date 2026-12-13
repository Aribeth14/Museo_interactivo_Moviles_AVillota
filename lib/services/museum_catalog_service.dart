
import '../models/museum_piece.dart';

class MuseumCatalogService {
  static const List<MuseumPiece> _pieces = [
    MuseumPiece(
      id: '1',
      name: 'Venus de Valdivia',
      culture: 'Valdivia',
      period: 'Formativo',
      description:
          'Figura femenina elaborada en cerámica, '
          'representativa del arte de la cultura Valdivia.',
      image: 'assets/museum/valdivia.jpg',
    ),
    MuseumPiece(
      id: '2',
      name: 'Vasija ceremonial',
      culture: 'Chorrera',
      period: 'Formativo',
      description:
          'Pieza que refleja las técnicas de elaboración '
          'y decoración de la cerámica precolombina.',
      image: 'assets/museum/chorrera.jpg',
    ),
    MuseumPiece(
      id: '3',
      name: 'Máscara de oro',
      culture: 'La Tolita',
      period: 'Desarrollo Regional',
      description:
          'Pieza representativa del conocimiento '
          'metalúrgico de la cultura La Tolita.',
      image: 'assets/museum/tolita.jpg',
    ),
    MuseumPiece(
      id: '4',
      name: 'Figura ceremonial',
      culture: 'Jama-Coaque',
      period: 'Desarrollo Regional',
      description:
          'Figura de cerámica que representa personajes '
          'y elementos de la vida precolombina.',
      image: 'assets/museum/jama.jpg',
    ),
    MuseumPiece(
      id: '5',
      name: 'Silla ceremonial en U',
      culture: 'Manteña',
      period: 'Integración',
      description:
          'Asiento de piedra asociado con la organización '
          'social y ceremonial de la cultura Manteña.',
      image: 'assets/museum/mantena.jpg',
    ),
  ];

  List<MuseumPiece> getPieces() {
    return List.unmodifiable(_pieces);
  }

  List<String> getCultures() {
    return _pieces.map((piece) => piece.culture).toSet().toList();
  }

  List<MuseumPiece> searchPieces(
    String query, {
    String? culture,
  }) {
    final text = query.toLowerCase().trim();

    return _pieces.where((piece) {
      final matchesSearch =
          piece.name.toLowerCase().contains(text) ||
          piece.culture.toLowerCase().contains(text) ||
          piece.period.toLowerCase().contains(text);

      final matchesCulture =
          culture == null || piece.culture == culture;

      return matchesSearch && matchesCulture;
    }).toList();
  }
}
