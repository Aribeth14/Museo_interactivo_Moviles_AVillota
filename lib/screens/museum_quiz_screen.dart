import 'package:material_ui/material_ui.dart';

import '../models/quiz_question.dart';
import '../services/museum_quiz_service.dart';
import 'museum_catalog_screen.dart';

class MuseumQuizScreen extends StatefulWidget {
  const MuseumQuizScreen({super.key});

  @override
  State<MuseumQuizScreen> createState() => _MuseumQuizScreenState();
}

class _MuseumQuizScreenState extends State<MuseumQuizScreen> {
  static const gold = Color(0xFFB49A70);
  static const ivory = Color(0xFFEDE7DC);
  static const background = Color(0xFF141412);
  static const surface = Color(0xFF242420);
  static const muted = Color(0xFFAAA397);
  static const green = Color(0xFF80B89A);
  static const red = Color(0xFFD18A80);

  final _service = const MuseumQuizService();

  late List<QuizQuestion> _questions;

  final Map<String, int> _answers = {};

  int _currentIndex = 0;
  int? _selectedAnswer;

  bool _finished = false;

  @override
  void initState() {
    super.initState();
    _questions = _service.getQuestions();
  }

  QuizQuestion get _currentQuestion => _questions[_currentIndex];

  void _selectAnswer(int index) {
    if (_selectedAnswer != null) return;

    setState(() {
      _selectedAnswer = index;
      _answers[_currentQuestion.id] = index;
    });
  }

  void _nextQuestion() {
    if (_selectedAnswer == null) return;

    setState(() {
      if (_currentIndex == _questions.length - 1) {
        _finished = true;
      } else {
        _currentIndex++;
        _selectedAnswer = null;
      }
    });
  }

  void _restartQuiz() {
    setState(() {
      _questions = _service.getQuestions();
      _answers.clear();
      _currentIndex = 0;
      _selectedAnswer = null;
      _finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        foregroundColor: ivory,
        centerTitle: true,
        title: const Text(
          'DESAFÍO CULTURAL',
          style: TextStyle(color: gold, fontSize: 14, letterSpacing: 2),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 650),
            child: _finished ? _buildResults() : _buildQuestion(),
          ),
        ),
      ),
    );
  }

  Widget _buildQuestion() {
    final question = _currentQuestion;

    final progress = (_currentIndex + 1) / _questions.length;

    return SingleChildScrollView(
      key: ValueKey(question.id),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Pregunta ${_currentIndex + 1}'
                ' de ${_questions.length}',
                style: const TextStyle(color: muted),
              ),
              Text(
                '${(progress * 100).round()}%',
                style: const TextStyle(color: gold),
              ),
            ],
          ),

          const SizedBox(height: 12),

          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 5,
              color: gold,
              backgroundColor: surface,
            ),
          ),

          const SizedBox(height: 22),

          Container(
            height: 180,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: surface,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Image.asset(
              question.image,
              fit: BoxFit.contain,
              errorBuilder: (_, error, stackTrace) {
                return const Center(
                  child: Icon(Icons.museum_outlined, color: gold, size: 64),
                );
              },
            ),
          ),

          const SizedBox(height: 22),

          const Text(
            'PATRIMONIO DEL ECUADOR',
            style: TextStyle(color: gold, fontSize: 10, letterSpacing: 2),
          ),

          const SizedBox(height: 10),

          Text(
            question.question,
            style: const TextStyle(
              color: ivory,
              fontSize: 24,
              fontFamily: 'serif',
              fontWeight: FontWeight.w500,
              height: 1.3,
            ),
          ),

          const SizedBox(height: 20),

          ...List.generate(
            question.options.length,
            (index) => _buildOption(question, index),
          ),

          if (_selectedAnswer != null) ...[
            const SizedBox(height: 10),
            _buildFeedback(question),
          ],

          const SizedBox(height: 22),

          SizedBox(
            height: 48,
            child: ElevatedButton(
              onPressed: _selectedAnswer == null ? null : _nextQuestion,
              style: ElevatedButton.styleFrom(
                backgroundColor: gold,
                foregroundColor: background,
                disabledBackgroundColor: surface,
                disabledForegroundColor: muted,
              ),
              child: Text(
                _currentIndex == _questions.length - 1
                    ? 'Ver resultados'
                    : 'Siguiente pregunta',
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOption(QuizQuestion question, int index) {
    final answered = _selectedAnswer != null;
    final selected = _selectedAnswer == index;

    final correct = answered && question.correctIndex == index;

    final incorrect = answered && selected && !correct;

    final Color borderColor = correct
        ? green
        : incorrect
        ? red
        : gold.withValues(alpha: 0.25);

    final Color tileColor = correct
        ? green.withValues(alpha: 0.12)
        : incorrect
        ? red.withValues(alpha: 0.12)
        : surface;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: tileColor,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          onTap: answered ? null : () => _selectAnswer(index),
          borderRadius: BorderRadius.circular(10),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: borderColor),
            ),
            child: Row(
              children: [
                Text(
                  '${String.fromCharCode(65 + index)}.',
                  style: const TextStyle(
                    color: gold,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Text(
                    question.options[index],
                    style: const TextStyle(color: ivory, fontSize: 14),
                  ),
                ),

                if (correct)
                  const Icon(Icons.check_circle_outline, color: green),

                if (incorrect) const Icon(Icons.cancel_outlined, color: red),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFeedback(QuizQuestion question) {
    final correct = question.isCorrect(_selectedAnswer!);

    final color = correct ? green : red;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                correct ? Icons.check_circle_outline : Icons.info_outline,
                color: color,
              ),

              const SizedBox(width: 8),

              Text(
                correct ? 'Respuesta correcta' : 'Respuesta incorrecta',
                style: TextStyle(color: color, fontWeight: FontWeight.bold),
              ),
            ],
          ),

          const SizedBox(height: 10),

          Text(
            question.explanation,
            style: const TextStyle(color: ivory, height: 1.5, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildResults() {
    final total = _questions.length;

    final score = _service.calculateScore(_questions, _answers);

    final percentage = _service.calculatePercentage(score, total);

    final cultures = _service.getCulturesToReview(_questions, _answers);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 15),

          const Icon(Icons.emoji_events_outlined, color: gold, size: 65),

          const SizedBox(height: 16),

          const Text(
            'Desafío completado',
            textAlign: TextAlign.center,
            style: TextStyle(color: ivory, fontSize: 30, fontFamily: 'serif'),
          ),

          const SizedBox(height: 25),

          Center(
            child: SizedBox(
              width: 155,
              height: 155,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox.expand(
                    child: CircularProgressIndicator(
                      value: percentage / 100,
                      strokeWidth: 7,
                      color: gold,
                      backgroundColor: surface,
                    ),
                  ),

                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '${percentage.round()}%',
                        style: const TextStyle(
                          color: gold,
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        '$score de $total',
                        style: const TextStyle(color: muted),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 25),

          Text(
            _service.getPerformanceMessage(percentage),
            textAlign: TextAlign.center,
            style: const TextStyle(color: ivory, fontSize: 18),
          ),

          const SizedBox(height: 25),

          Row(
            children: [
              Expanded(
                child: _buildStatistic('Correctas', score.toString(), green),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: _buildStatistic(
                  'Incorrectas',
                  (total - score).toString(),
                  red,
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: surface,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: gold.withValues(alpha: 0.3)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'RECOMENDACIÓN PERSONALIZADA',
                  style: TextStyle(
                    color: gold,
                    fontSize: 11,
                    letterSpacing: 1.5,
                  ),
                ),

                const SizedBox(height: 14),

                if (cultures.isEmpty)
                  const Text(
                    'Has respondido correctamente todas '
                    'las preguntas. Sigue descubriendo '
                    'el patrimonio cultural del Ecuador.',
                    style: TextStyle(color: ivory, height: 1.5),
                  )
                else ...[
                  const Text(
                    'Te recomendamos revisar las fichas '
                    'históricas de estas culturas:',
                    style: TextStyle(color: ivory, height: 1.5),
                  ),

                  const SizedBox(height: 10),

                  ...cultures.map(
                    (culture) => Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.menu_book_outlined,
                            color: gold,
                            size: 19,
                          ),

                          const SizedBox(width: 10),

                          Expanded(
                            child: Text(
                              culture,
                              style: const TextStyle(color: ivory),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),

          const SizedBox(height: 25),

          ElevatedButton.icon(
            onPressed: _restartQuiz,
            icon: const Icon(Icons.refresh),
            label: const Text('Intentar nuevamente'),
            style: ElevatedButton.styleFrom(
              backgroundColor: gold,
              foregroundColor: background,
              minimumSize: const Size(0, 48),
            ),
          ),

          const SizedBox(height: 12),

          OutlinedButton.icon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const MuseumCatalogScreen()),
              );
            },
            icon: const Icon(Icons.museum_outlined),
            label: const Text('Explorar colección'),
            style: OutlinedButton.styleFrom(
              foregroundColor: gold,
              minimumSize: const Size(0, 48),
              side: const BorderSide(color: gold),
            ),
          ),

          const SizedBox(height: 8),

          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: const Text(
              'Volver al inicio',
              style: TextStyle(color: muted),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatistic(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          Text(label, style: const TextStyle(color: muted)),
        ],
      ),
    );
  }
}
