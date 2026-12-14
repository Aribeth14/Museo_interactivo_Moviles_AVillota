import '../museum_theme.dart';

import 'package:material_ui/material_ui.dart';

import 'museum_catalog_screen.dart';
import 'home_screen.dart';
import 'museum_quiz_screen.dart';
import '../services/museum_catalog_service.dart';

class MuseumHomeScreen extends StatelessWidget {
  const MuseumHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final catalog = MuseumCatalogService();
    final pieces = catalog.getPieces();
    final stats = [
      (pieces.length, 'Piezas'),
      (catalog.getCultures().length, 'Culturas'),
      (catalog.getInteractivePieces().length, 'Modelos 3D'),
    ];
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 14, 18, 28),
              children: [
                const Row(
                  children: [
                    Icon(Icons.account_balance_outlined, color: Museum.emerald),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text('MUSEO  /  EC', style: Museum.caption),
                    ),
                    ExcludeSemantics(
                      child: Text(
                        '◇ ◆ ◇',
                        style: TextStyle(color: Museum.clay, fontSize: 20),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Material(
                  clipBehavior: Clip.antiAlias,
                  borderRadius: BorderRadius.circular(16),
                  color: Museum.emerald,
                  child: InkWell(
                    onTap: () => _open(context, const MuseumCatalogScreen()),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(
                          height: (MediaQuery.sizeOf(context).height * .31)
                              .clamp(180.0, 310.0),
                          child: Row(
                            children: [
                              for (final index in [2, 3])
                                Expanded(
                                  flex: index == 2 ? 3 : 2,
                                  child: Container(
                                    decoration: Museum.room,
                                    child: Image.asset(
                                      pieces[index].image,
                                      height: double.infinity,
                                      fit: BoxFit.contain,
                                      errorBuilder: (_, _, _) => const Icon(
                                        Icons.museum,
                                        color: Museum.gold,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'ECUADOR  /  COLECCIÓN',
                                style: Museum.caption.copyWith(
                                  color: Museum.gold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Historia que cobra vida',
                                style: Museum.title.copyWith(
                                  color: Museum.paper,
                                  fontSize: 38,
                                ),
                              ),
                              const SizedBox(height: 20),
                              const Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      'Explorar colección',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ),
                                  Icon(Icons.arrow_forward, color: Museum.aqua),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: Row(
                    children: [
                      for (final (count, label) in stats)
                        Expanded(
                          child: Column(
                            children: [
                              Text(
                                count.toString().padLeft(2, '0'),
                                style: Museum.title.copyWith(
                                  color: Museum.emerald,
                                  fontSize: 28,
                                ),
                              ),
                              Text(
                                label,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: Museum.muted,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
                _entry(
                  context,
                  Icons.view_in_ar,
                  'Sala interactiva',
                  'Modelos 3D y realidad aumentada',
                  Museum.ocean,
                  const HomeScreen(),
                ),
                const SizedBox(height: 12),
                _entry(
                  context,
                  Icons.quiz_outlined,
                  'Desafío cultural',
                  '10 preguntas sobre el Ecuador',
                  const Color(0xff943F28),
                  const MuseumQuizScreen(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _open(BuildContext context, Widget page) =>
      Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  Widget _entry(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
    Color color,
    Widget page,
  ) => Material(
    color: Colors.white,
    borderRadius: BorderRadius.circular(12),
    clipBehavior: Clip.antiAlias,
    child: ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      leading: CircleAvatar(
        backgroundColor: color,
        foregroundColor: Colors.white,
        child: Icon(icon),
      ),
      title: Text(
        title,
        style: Museum.title.copyWith(fontSize: 21, color: color),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(color: Museum.muted, fontSize: 13),
      ),
      trailing: Icon(Icons.north_east, color: color, size: 19),
      onTap: () => _open(context, page),
    ),
  );
}
