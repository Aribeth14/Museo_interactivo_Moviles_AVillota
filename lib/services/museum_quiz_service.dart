import '../models/quiz_question.dart';

class MuseumQuizService {
  const MuseumQuizService();

  static const List<QuizQuestion> _questions = [
    QuizQuestion(
      id: '1',
      culture: 'Valdivia',
      question: '¿A qué cultura pertenecen las conocidas figuras de Venus?',
      options: ['Valdivia', 'Chorrera', 'La Tolita', 'Manteña'],
      correctIndex: 0,
      explanation:
          'Las Venus de Valdivia son figurillas que representan '
          'principalmente formas humanas femeninas y constituyen '
          'una expresión artística del Ecuador prehispánico.',
      image: 'assets/museum/valdivia.jpg',
    ),
    QuizQuestion(
      id: '2',
      culture: 'Chorrera',
      question: '¿Qué característica distingue a las botellas silbato?',
      options: [
        'Están fabricadas únicamente de oro',
        'Pueden producir sonidos',
        'Se utilizaban como monedas',
        'Son esculturas de gran tamaño',
      ],
      correctIndex: 1,
      explanation:
          'Las botellas silbato poseen mecanismos que permiten '
          'producir sonidos mediante el movimiento del aire.',
      image: 'assets/museum/chorrera_silbato.jpg',
    ),
    QuizQuestion(
      id: '3',
      culture: 'La Tolita',
      question: '¿En qué actividad artesanal destacó la cultura La Tolita?',
      options: [
        'Fabricación de papel',
        'Construcción de barcos de acero',
        'Trabajo de metales preciosos',
        'Elaboración de porcelana industrial',
      ],
      correctIndex: 2,
      explanation:
          'La Tolita destacó por sus conocimientos de metalurgia '
          'y por la elaboración de ornamentos de oro y otros metales.',
      image: 'assets/museum/tolita_oro.jpg',
    ),
    QuizQuestion(
      id: '4',
      culture: 'Jama-Coaque',
      question: '¿Qué elementos suelen destacar en las figuras Jama-Coaque?',
      options: [
        'Motores y herramientas industriales',
        'Inscripciones en latín',
        'Armaduras medievales',
        'Tocados, adornos y vestimentas elaboradas',
      ],
      correctIndex: 3,
      explanation:
          'Las representaciones Jama-Coaque muestran personajes '
          'con tocados, ornamentos y vestimentas detalladas.',
      image: 'assets/museum/jama.jpg',
    ),
    QuizQuestion(
      id: '5',
      culture: 'Manteña',
      question: '¿Qué forma caracteriza a las conocidas sillas ceremoniales manteñas?',
      options: [
        'Forma de U',
        'Forma triangular',
        'Forma de estrella',
        'Forma de pirámide',
      ],
      correctIndex: 0,
      explanation:
          'Las sillas manteñas en forma de U son piezas de piedra '
          'asociadas con contextos ceremoniales y de autoridad.',
      image: 'assets/museum/mantena.jpg',
    ),
    QuizQuestion(
      id: '6',
      culture: 'Valdivia',
      question:
          '¿Qué material se utilizó para elaborar numerosos cuencos Valdivia?',
      options: [
        'Plástico',
        'Cerámica',
        'Acero inoxidable',
        'Aluminio industrial',
      ],
      correctIndex: 1,
      explanation:
          'La cerámica fue una manifestación importante de Valdivia '
          'y permitió elaborar recipientes y figuras.',
      image: 'assets/museum/valdivia_cuenco.jpg',
    ),
    QuizQuestion(
      id: '7',
      culture: 'Chorrera',
      question: '¿Qué representa una figura zoomorfa?',
      options: [
        'Una construcción',
        'Una herramienta',
        'Un animal',
        'Una montaña',
      ],
      correctIndex: 2,
      explanation:
          'Las figuras zoomorfas representan animales y muestran '
          'la relación de las sociedades antiguas con su entorno.',
      image: 'assets/museum/chorrera_animal.jpg',
    ),
    QuizQuestion(
      id: '8',
      culture: 'La Tolita',
      question: '¿Qué material caracteriza a muchos ornamentos de La Tolita?',
      options: ['Cartón', 'Cemento', 'Plástico', 'Oro'],
      correctIndex: 3,
      explanation:
          'El oro fue utilizado por los artesanos de La Tolita '
          'para elaborar máscaras, adornos y otras piezas.',
      image: 'assets/museum/tolita.jpg',
    ),
    QuizQuestion(
      id: '9',
      culture: 'Jama-Coaque',
      question:
          '¿Qué permite estudiar la observación de las figuras Jama-Coaque?',
      options: [
        'Vestimentas y posibles roles sociales',
        'Sistemas informáticos antiguos',
        'Vehículos modernos',
        'Tecnologías espaciales',
      ],
      correctIndex: 0,
      explanation:
          'Sus figuras permiten estudiar formas de vestir, '
          'ornamentos y posibles actividades sociales y rituales.',
      image: 'assets/museum/jama_chaman.jpg',
    ),
    QuizQuestion(
      id: '10',
      culture: 'Manteña',
      question: '¿Qué significa que una vasija sea antropomorfa?',
      options: [
        'Que tiene forma de planta',
        'Que presenta rasgos humanos',
        'Que está hecha de vidrio',
        'Que no tiene decoración',
      ],
      correctIndex: 1,
      explanation:
          'Una pieza antropomorfa presenta características '
          'o formas relacionadas con el cuerpo humano.',
      image: 'assets/museum/mantena_vasija.jpg',
    ),
  ];

  List<QuizQuestion> getQuestions() {
    return List<QuizQuestion>.of(_questions)..shuffle();
  }

  int calculateScore(List<QuizQuestion> questions, Map<String, int> answers) {
    return questions.where((question) {
      final answer = answers[question.id];

      return answer != null && question.isCorrect(answer);
    }).length;
  }

  double calculatePercentage(int score, int total) {
    if (total == 0) return 0;

    return (score / total) * 100;
  }

  List<String> getCulturesToReview(
    List<QuizQuestion> questions,
    Map<String, int> answers,
  ) {
    final cultures = <String>{};

    for (final question in questions) {
      final answer = answers[question.id];

      if (answer == null || !question.isCorrect(answer)) {
        cultures.add(question.culture);
      }
    }

    return cultures.toList();
  }

  String getPerformanceMessage(double percentage) {
    if (percentage >= 90) {
      return 'Excelente conocimiento cultural';
    }

    if (percentage >= 70) {
      return 'Muy buen aprendizaje';
    }

    if (percentage >= 50) {
      return 'Continúa explorando el museo';
    }

    return 'Es momento de descubrir más sobre nuestras culturas';
  }
}
