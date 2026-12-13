import '../models/museum_piece.dart';

class MuseumCatalogService {
  static const List<MuseumPiece> _pieces = [
    // CULTURA VALDIVIA
    MuseumPiece(
      id: '1',
      name: 'Venus de Valdivia',
      culture: 'Valdivia',
      period: 'Formativo',
      description: 'Figura femenina elaborada en cerámica, representativa del arte de la cultura Valdivia.',
      image: 'assets/museum/valdivia.jpg',
    ),
    MuseumPiece(
      id: '6',
      name: 'Cuenco de cerámica',
      culture: 'Valdivia',
      period: 'Formativo',
      description: 'Recipiente que permite conocer las técnicas de elaboración de cerámica de las primeras comunidades sedentarias.',
      image: 'assets/museum/valdivia_cuenco.jpg',
    ),
    MuseumPiece(
      id: '7',
      name: 'Figurilla de piedra',
      culture: 'Valdivia',
      period: 'Formativo',
      description: 'Representación humana tallada en piedra que refleja las expresiones artísticas de esta cultura.',
      image: 'assets/museum/valdivia_piedra.jpg',
    ),

    // CULTURA CHORRERA
    MuseumPiece(
      id: '2',
      name: 'Vasija ceremonial',
      culture: 'Chorrera',
      period: 'Formativo',
      description: 'Pieza que refleja las técnicas de elaboración y decoración de la cerámica precolombina.',
      image: 'assets/museum/chorrera.png',
    ),
    MuseumPiece(
      id: '8',
      name: 'Botella silbato',
      culture: 'Chorrera',
      period: 'Formativo',
      description: 'Recipiente cerámico diseñado para producir sonidos mediante el desplazamiento del aire.',
      image: 'assets/museum/chorrera_silbato.jpg',
    ),
    MuseumPiece(
      id: '9',
      name: 'Figura zoomorfa',
      culture: 'Chorrera',
      period: 'Formativo',
      description: 'Representación de animales que evidencia la relación de las comunidades ancestrales con su entorno natural.',
      image: 'assets/museum/chorrera_animal.jpg',
    ),

    // CULTURA LA TOLITA
    MuseumPiece(
      id: '3',
      name: 'Máscara de oro',
      culture: 'La Tolita',
      period: 'Desarrollo Regional',
      description: 'Pieza representativa del conocimiento metalúrgico de la cultura La Tolita.',
      image: 'assets/museum/tolita.jpg',
    ),
    MuseumPiece(
      id: '10',
      name: 'Figura antropomorfa',
      culture: 'La Tolita',
      period: 'Desarrollo Regional',
      description: 'Representación de rasgos humanos que permite apreciar las expresiones artísticas de esta sociedad.',
      image: 'assets/museum/tolita_figura.jpg',
    ),
    MuseumPiece(
      id: '11',
      name: 'Ornamento de oro',
      culture: 'La Tolita',
      period: 'Desarrollo Regional',
      description: 'Objeto decorativo que demuestra la habilidad de los artesanos en el trabajo de los metales.',
      image: 'assets/museum/tolita_oro.jpg',
    ),

    // CULTURA JAMA-COAQUE
    MuseumPiece(
      id: '4',
      name: 'Figura ceremonial',
      culture: 'Jama-Coaque',
      period: 'Desarrollo Regional',
      description: 'Figura de cerámica que representa personajes y elementos de la vida precolombina.',
      image: 'assets/museum/jama.jpg',
    ),
    MuseumPiece(
      id: '12',
      name: 'Representación de un chamán',
      culture: 'Jama-Coaque',
      period: 'Desarrollo Regional',
      description: 'Figura asociada con las interpretaciones de las prácticas rituales y espirituales de esta cultura.',
      image: 'assets/museum/jama_chaman.jpg',
    ),
    MuseumPiece(
      id: '13',
      name: 'Vasija decorada',
      culture: 'Jama-Coaque',
      period: 'Desarrollo Regional',
      description: 'Recipiente que destaca por sus detalles ornamentales y técnicas de elaboración artesanal.',
      image: 'assets/museum/jama_vasija.jpg',
    ),

    // CULTURA MANTEÑA
    MuseumPiece(
      id: '5',
      name: 'Silla ceremonial en U',
      culture: 'Manteña',
      period: 'Integración',
      description: 'Asiento de piedra asociado con la organización social y ceremonial de la cultura Manteña.',
      image: 'assets/museum/mantena.jpg',
    ),
    MuseumPiece(
      id: '14',
      name: 'Figurilla de cerámica',
      culture: 'Manteña',
      period: 'Integración',
      description: 'Pieza que permite conocer las expresiones artísticas de las comunidades manteñas.',
      image: 'assets/museum/mantena_figura.jpg',
    ),
    MuseumPiece(
      id: '15',
      name: 'Vasija antropomorfa',
      culture: 'Manteña',
      period: 'Integración',
      description: 'Recipiente cerámico que incorpora características de la figura humana en su diseño.',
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
    final text = query.trim().toLowerCase();

    return _pieces.where((piece) {
      final matchesCulture = culture == null || piece.culture == culture;

      final matchesQuery =
          piece.name.toLowerCase().contains(text) ||
          piece.culture.toLowerCase().contains(text) ||
          piece.period.toLowerCase().contains(text);

      return matchesCulture && matchesQuery;
    }).toList();
  }
}
