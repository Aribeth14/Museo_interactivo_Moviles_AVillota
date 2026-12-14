import 'package:material_ui/material_ui.dart';

import 'museum_catalog_screen.dart';
import 'home_screen.dart';
import 'museum_quiz_screen.dart';
import '../services/museum_catalog_service.dart';

class MuseumHomeScreen extends StatelessWidget {
  const MuseumHomeScreen({super.key});

  static const Color background = Color(0xFF141412);
  static const Color gold = Color(0xFFB49A70);
  static const Color ivory = Color(0xFFEDE7DC);
  static const Color muted = Color(0xFF928B7F);

  @override
  Widget build(BuildContext context) {
    final catalog = MuseumCatalogService();
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 700),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 24, 24, 18),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'MUSEO / EC',
                          style: TextStyle(
                            color: ivory,
                            fontSize: 23,
                            fontFamily: 'serif',
                            letterSpacing: 2,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(9),
                          decoration: BoxDecoration(
                            border: Border.all(color: gold),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.account_balance_outlined,
                            color: gold,
                            size: 22,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24),
                    child: Divider(color: gold),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'PATRIMONIO ANCESTRAL',
                          style: TextStyle(
                            color: gold,
                            fontSize: 10,
                            letterSpacing: 3,
                          ),
                        ),
                        const SizedBox(height: 16),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: AspectRatio(
                            aspectRatio: 1.15,
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                Container(
                                  color: const Color(0xFF242420),
                                  child: Image.asset(
                                    'assets/museum/valdivia.jpg',
                                    fit: BoxFit.contain,
                                    errorBuilder: (context, error, stack) {
                                      return const Center(
                                        child: Icon(
                                          Icons.account_balance,
                                          size: 80,
                                          color: gold,
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                Positioned(
                                  left: 0,
                                  right: 0,
                                  bottom: 0,
                                  child: Container(
                                    padding: const EdgeInsets.all(16),
                                    decoration: const BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                        colors: [
                                          Colors.transparent,
                                          Colors.black87,
                                        ],
                                      ),
                                    ),
                                    child: const Text(
                                      '01 / CULTURA VALDIVIA',
                                      style: TextStyle(
                                        color: ivory,
                                        fontSize: 10,
                                        letterSpacing: 2,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        const Text(
                          'Historia que\ncobra vida.',
                          style: TextStyle(
                            fontFamily: 'serif',
                            color: ivory,
                            fontSize: 42,
                            height: 1.05,
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Descubre el legado de las culturas '
                          'ancestrales del Ecuador mediante '
                          'una experiencia interactiva.',
                          style: TextStyle(
                            color: muted,
                            fontSize: 15,
                            height: 1.6,
                          ),
                        ),
                        const SizedBox(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _MuseumStat(
                              value: catalog
                                  .getPieces()
                                  .length
                                  .toString()
                                  .padLeft(2, '0'),
                              label: 'PIEZAS',
                            ),
                            _MuseumStat(
                              value: catalog
                                  .getCultures()
                                  .length
                                  .toString()
                                  .padLeft(2, '0'),
                              label: 'CULTURAS',
                            ),
                            _MuseumStat(
                              value: catalog
                                  .getInteractivePieces()
                                  .length
                                  .toString()
                                  .padLeft(2, '0'),
                              label: 'MODELOS 3D',
                            ),
                          ],
                        ),
                        const SizedBox(height: 26),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: gold,
                              foregroundColor: background,
                              padding: const EdgeInsets.all(18),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const MuseumCatalogScreen(),
                                ),
                              );
                            },
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Explorar colección'),
                                Icon(Icons.arrow_forward),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton.icon(
                            style: OutlinedButton.styleFrom(
                              foregroundColor: gold,
                              side: const BorderSide(color: gold),
                              padding: const EdgeInsets.all(18),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                            icon: const Icon(Icons.view_in_ar),
                            label: const Text('Experiencia interactiva AR'),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const HomeScreen(),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton.icon(
                            style: OutlinedButton.styleFrom(
                              foregroundColor: gold,
                              side: const BorderSide(color: gold),
                              padding: const EdgeInsets.all(18),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                            icon: const Icon(Icons.quiz_outlined),
                            label: const Text('Desafío cultural'),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const MuseumQuizScreen(),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 28),
                        const Center(
                          child: Text(
                            'ECUADOR · MEMORIA Y PATRIMONIO',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: muted,
                              fontSize: 9,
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
          ),
        ),
      ),
    );
  }
}

class _MuseumStat extends StatelessWidget {
  const _MuseumStat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              color: Color(0xFFB49A70),
              fontSize: 28,
              fontFamily: 'serif',
            ),
          ),
          const SizedBox(height: 5),
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF928B7F),
              fontSize: 9,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
    );
  }
}
