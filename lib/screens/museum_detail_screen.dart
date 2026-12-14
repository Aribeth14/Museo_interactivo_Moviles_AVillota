import 'package:material_ui/material_ui.dart';

import '../models/museum_piece.dart';
import '../services/museum_experience_service.dart';
import 'home_screen.dart';

class MuseumDetailScreen extends StatelessWidget {
  const MuseumDetailScreen({super.key, required this.piece});

  final MuseumPiece piece;

  static const Color gold = Color(0xFFB49A70);
  static const Color ivory = Color(0xFFEDE7DC);
  static const Color background = Color(0xFF141412);
  static const Color surface = Color(0xFF242420);
  static const Color muted = Color(0xFF928B7F);

  @override
  Widget build(BuildContext context) {
    final experience = MuseumExperienceService();
    final model = experience.getInteractiveModel(piece);
    final hasModel = experience.canExploreInAr(piece);

    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        foregroundColor: ivory,
        centerTitle: true,
        title: const Text(
          'PATRIMONIO CULTURAL',
          style: TextStyle(fontSize: 13, letterSpacing: 2, color: gold),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 320,
              color: surface,
              child: Image.asset(
                piece.image,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return const Center(
                    child: Icon(
                      Icons.account_balance_outlined,
                      size: 80,
                      color: gold,
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    piece.culture.toUpperCase(),
                    style: const TextStyle(
                      color: gold,
                      fontSize: 12,
                      letterSpacing: 3,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    piece.name,
                    style: const TextStyle(
                      fontFamily: 'serif',
                      fontSize: 34,
                      height: 1.15,
                      color: ivory,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: gold),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      'Periodo ${piece.period}',
                      style: const TextStyle(color: gold, fontSize: 12),
                    ),
                  ),
                  const SizedBox(height: 28),
                  const Divider(color: muted),
                  const SizedBox(height: 20),
                  const Text(
                    'SOBRE LA PIEZA',
                    style: TextStyle(
                      color: gold,
                      fontSize: 12,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    piece.description,
                    style: const TextStyle(
                      color: ivory,
                      fontSize: 16,
                      height: 1.7,
                    ),
                  ),
                  const SizedBox(height: 30),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: gold.withValues(alpha: 0.35)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          hasModel
                              ? Icons.view_in_ar
                              : Icons.menu_book_outlined,
                          color: gold,
                          size: 32,
                        ),
                        const SizedBox(height: 14),
                        Text(
                          hasModel
                              ? 'Una mirada tridimensional'
                              : 'Exploración educativa',
                          style: const TextStyle(
                            color: ivory,
                            fontSize: 21,
                            fontFamily: 'serif',
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          experience.getExperienceMessage(piece),
                          style: const TextStyle(
                            color: muted,
                            fontSize: 14,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 20),
                        if (model != null) ...[
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: gold,
                                foregroundColor: background,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 17,
                                  horizontal: 12,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(6),
                                ),
                              ),
                              icon: const Icon(Icons.view_in_ar),
                              label: const Text(
                                'Explorar en realidad aumentada',
                                textAlign: TextAlign.center,
                              ),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        HomeScreen(initialObjectType: model),
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Recreación digital con fines educativos. '
                            'No corresponde a una réplica arqueológica exacta.',
                            style: TextStyle(
                              color: muted,
                              fontSize: 11,
                              height: 1.5,
                            ),
                          ),
                        ] else
                          SizedBox(
                            width: double.infinity,
                            child: OutlinedButton.icon(
                              style: OutlinedButton.styleFrom(
                                foregroundColor: gold,
                                side: const BorderSide(color: gold),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 16,
                                ),
                              ),
                              icon: const Icon(
                                Icons.collections_bookmark_outlined,
                              ),
                              label: const Text('Continuar explorando'),
                              onPressed: () {
                                Navigator.pop(context);
                              },
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  const Center(
                    child: Text(
                      'MUSEO INTERACTIVO · ECUADOR',
                      style: TextStyle(
                        color: muted,
                        fontSize: 10,
                        letterSpacing: 2,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
