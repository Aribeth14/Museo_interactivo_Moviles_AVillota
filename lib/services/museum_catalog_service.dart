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
      modelId: 'valdivia_venus',
    ),

    MuseumPiece(
      id: '2',
      name: 'Vasija ceremonial',
      culture: 'Chorrera',
      period: 'Formativo',
      description:
          'Pieza que refleja las técnicas de elaboración '
          'y decoración de la cerámica precolombina.',
      image: 'assets/museum/chorrera.png',
      modelId: 'chorrera_vessel',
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
      modelId: 'mantena_seat',
    ),

    MuseumPiece(
      id: '6',
      name: 'Cuenco de cerámica',
      culture: 'Valdivia',
      period: 'Formativo',
      description:
          'Recipiente que refleja el desarrollo de las '
          'técnicas de elaboración de cerámica.',
      image: 'assets/museum/valdivia_cuenco.jpg',
    ),

    MuseumPiece(
      id: '7',
      name: 'Figurilla de piedra',
      culture: 'Valdivia',
      period: 'Formativo',
      description:
          'Representación elaborada en piedra que permite '
          'conocer las expresiones artísticas de esta cultura.',
      image: 'assets/museum/valdivia_piedra.jpg',
    ),

    MuseumPiece(
      id: '8',
      name: 'Botella silbato',
      culture: 'Chorrera',
      period: 'Formativo',
      description:
          'Recipiente de cerámica diseñado para producir '
          'sonidos mediante el movimiento del aire.',
      image: 'assets/museum/chorrera_silbato.jpg',
    ),

    MuseumPiece(
      id: '9',
      name: 'Figura zoomorfa',
      culture: 'Chorrera',
      period: 'Formativo',
      description:
          'Representación de animales que evidencia '
          'la relación entre esta cultura y la naturaleza.',
      image: 'assets/museum/chorrera_animal.jpg',
    ),

    MuseumPiece(
      id: '10',
      name: 'Figura antropomorfa',
      culture: 'La Tolita',
      period: 'Desarrollo Regional',
      description:
          'Figura con características humanas que refleja '
          'las expresiones artísticas de La Tolita.',
      image: 'assets/museum/tolita_figura.jpg',
    ),

    MuseumPiece(
      id: '11',
      name: 'Ornamento de oro',
      culture: 'La Tolita',
      period: 'Desarrollo Regional',
      description:
          'Objeto ornamental que demuestra el dominio '
          'de las técnicas de trabajo con metales.',
      image: 'assets/museum/tolita_oro.jpg',
    ),

    MuseumPiece(
      id: '12',
      name: 'Representación de un chamán',
      culture: 'Jama-Coaque',
      period: 'Desarrollo Regional',
      description:
          'Figura relacionada con las representaciones '
          'rituales y espirituales de esta cultura.',
      image: 'assets/museum/jama_chaman.jpg',
    ),

    MuseumPiece(
      id: '13',
      name: 'Vasija decorada',
      culture: 'Jama-Coaque',
      period: 'Desarrollo Regional',
      description:
          'Recipiente que destaca por sus formas '
          'y elementos decorativos.',
      image: 'assets/museum/jama_vasija.jpg',
    ),

    MuseumPiece(
      id: '14',
      name: 'Figurilla de cerámica',
      culture: 'Manteña',
      period: 'Integración',
      description:
          'Representación que permite conocer parte '
          'de las expresiones culturales manteñas.',
      image: 'assets/museum/mantena_figura.jpg',
    ),

    MuseumPiece(
      id: '15',
      name: 'Vasija antropomorfa',
      culture: 'Manteña',
      period: 'Integración',
      description:
          'Recipiente con características humanas '
          'que refleja el trabajo artesanal de esta cultura.',
      image: 'assets/museum/mantena_vasija.jpg',
    ),
  ];

  List<MuseumPiece> getPieces() {
    return List.unmodifiable(_pieces);
  }

  List<String> getCultures() {
    return _pieces.map((piece) => piece.culture).toSet().toList();
  }

  List<MuseumPiece> searchPieces(String query, {String? culture}) {
    final normalizedQuery = query.trim().toLowerCase();

    return _pieces.where((piece) {
      final matchesQuery =
          piece.name.toLowerCase().contains(normalizedQuery) ||
          piece.culture.toLowerCase().contains(normalizedQuery) ||
          piece.period.toLowerCase().contains(normalizedQuery);

      final matchesCulture =
          culture == null || culture == 'Todas' || piece.culture == culture;

      return matchesQuery && matchesCulture;
    }).toList();
  }
}
