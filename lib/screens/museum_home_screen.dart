
import 'package:material_ui/material_ui.dart';

import 'home_screen.dart';
import 'museum_catalog_screen.dart';

class MuseumHomeScreen extends StatelessWidget {
  const MuseumHomeScreen({super.key});

  static const Color gold = Color(0xFFB49A70);
  static const Color ivory = Color(0xFFEDE7DC);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'MUSEO / EC',
                      style: TextStyle(
                        color: gold,
                        fontSize: 15,
                        letterSpacing: 4,
                      ),
                    ),
                    Icon(
                      Icons.account_balance_outlined,
                      color: gold,
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: SizedBox(
                    height: 330,
                    width: double.infinity,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(
                          'assets/museum/valdivia.jpg',
                          fit: BoxFit.cover,
                          errorBuilder: (_, error, stack) {
                            return const ColoredBox(
                              color: Color(0xFF292721),
                              child: Center(
                                child: Icon(
                                  Icons.account_balance,
                                  size: 100,
                                  color: gold,
                                ),
                              ),
                            );
                          },
                        ),
                        const DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Color(0xDD141412),
                              ],
                            ),
                          ),
                        ),
                        const Positioned(
                          bottom: 22,
                          left: 20,
                          child: Text(
                            '01 / PATRIMONIO',
                            style: TextStyle(
                              color: ivory,
                              letterSpacing: 3,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                const Text(
                  'MEMORIA Y CULTURA',
                  style: TextStyle(
                    color: gold,
                    letterSpacing: 3,
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Historia que\ncobra vida.',
                  style: TextStyle(
                    fontFamily: 'serif',
                    fontSize: 43,
                    height: 1.05,
                    color: ivory,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Descubre el legado de las culturas ancestrales '
                  'del Ecuador a través de una experiencia interactiva.',
                  style: TextStyle(
                    color: Color(0xFFAAA397),
                    fontSize: 14,
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: 28),
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: gold,
                      foregroundColor: const Color(0xFF141412),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              const MuseumCatalogScreen(),
                        ),
                      );
                    },
                    child: const Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Explorar colección'),
                        Icon(Icons.arrow_forward),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: ivory,
                      side: const BorderSide(color: gold),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const HomeScreen(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.view_in_ar),
                    label: const Text('Experiencia interactiva'),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
