import 'package:flutter_test/flutter_test.dart';

import 'package:fotos_ar_flutter/services/museum_catalog_service.dart';
import 'package:fotos_ar_flutter/services/museum_quiz_service.dart';
import 'package:fotos_ar_flutter/models/ar_object.dart';

void main() {
  final catalogService = MuseumCatalogService();
  const quizService = MuseumQuizService();

  group('Pruebas normales del museo', () {
    test('P01 - Verificar catálogo cultural', () {
      final pieces = catalogService.getPieces();
      final cultures = catalogService.getCultures();
      final interactive = catalogService.getInteractivePieces();

      expect(pieces.length, 15);
      expect(cultures.length, 5);
      expect(interactive.length, 10);

      for (final piece in interactive) {
        final model = ArObjectType.fromId(piece.modelId);

        expect(model, isNotNull);
        expect(model!.isMuseumPiece, isTrue);
      }
    });

    test('P02 - Calcular puntuación del quiz', () {
      final questions = quizService.getQuestions();

      final answers = <String, int>{
        for (final question in questions) question.id: question.correctIndex,
      };

      final score = quizService.calculateScore(questions, answers);

      final percentage = quizService.calculatePercentage(
        score,
        questions.length,
      );

      expect(questions.length, 10);
      expect(score, 10);
      expect(percentage, 100.0);
    });

    test('P03 - Generar recomendaciones culturales', () {
      final questions = quizService.getQuestions();

      final answers = <String, int>{
        for (final question in questions) question.id: question.correctIndex,
      };

      final valdivia = questions.firstWhere(
        (question) => question.culture == 'Valdivia',
      );

      final chorrera = questions.firstWhere(
        (question) => question.culture == 'Chorrera',
      );

      answers[valdivia.id] =
          (valdivia.correctIndex + 1) % valdivia.options.length;

      answers[chorrera.id] =
          (chorrera.correctIndex + 1) % chorrera.options.length;

      final score = quizService.calculateScore(questions, answers);

      final recommendations = quizService.getCulturesToReview(
        questions,
        answers,
      );

      expect(score, 8);
      expect(recommendations.length, 2);
      expect(recommendations, contains('Valdivia'));
      expect(recommendations, contains('Chorrera'));
    });
  });

  group('Pruebas de casos de error', () {
    test('P04 - Identificador de modelo inexistente', () {
      final model = ArObjectType.fromId('modelo_inexistente');

      final piece = catalogService.getPieceByModelId('modelo_inexistente');

      expect(model, isNull);
      expect(piece, isNull);
      expect(ArObjectType.fromId(null), isNull);
      expect(ArObjectType.fromId(''), isNull);
    });

    test('P05 - Cuestionario vacío', () {
      final score = quizService.calculateScore([], {});

      final percentage = quizService.calculatePercentage(score, 0);

      final recommendations = quizService.getCulturesToReview([], {});

      expect(score, 0);
      expect(percentage, 0.0);
      expect(percentage.isFinite, isTrue);
      expect(recommendations, isEmpty);
    });
  });
}
