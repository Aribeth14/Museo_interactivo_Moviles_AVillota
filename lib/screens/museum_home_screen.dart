import '../museum_theme.dart';

import 'package:material_ui/material_ui.dart';

import 'museum_catalog_screen.dart';
import 'museum_map_screen.dart';
import 'home_screen.dart';
import 'museum_quiz_screen.dart';
import '../services/museum_catalog_service.dart';

class MuseumHomeScreen extends StatelessWidget {
  const MuseumHomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final catalog = MuseumCatalogService();
    final stats = [
      (Icons.museum_outlined, catalog.getPieces().length, 'Piezas'),
      (
        Icons.account_balance_outlined,
        catalog.getCultures().length,
        'Culturas',
      ),
      (Icons.view_in_ar, catalog.getInteractivePieces().length, 'Modelos 3D'),
    ];
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  AspectRatio(
                    aspectRatio: 1,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(
                          'assets/museum/portada.png',
                          fit: BoxFit.contain,
                          excludeFromSemantics: true,
                        ),
                        Align(
                          alignment: const Alignment(0, -.94),
                          child: FractionallySizedBox(
                            widthFactor: .68,
                            child: FittedBox(
                              child: Column(
                                children: [
                                  Text(
                                    'MUSEO / EC',
                                    style: Museum.title.copyWith(
                                      letterSpacing: 5,
                                    ),
                                  ),
                                  const Text(
                                    'PATRIMONIO ANCESTRAL DEL ECUADOR',
                                    style: Museum.caption,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Align(
                          alignment: const Alignment(.72, .43),
                          child: FractionallySizedBox(
                            widthFactor: .55,
                            child: FittedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Culturas que',
                                    style: Museum.title,
                                  ),
                                  Text.rich(
                                    TextSpan(
                                      text: 'siguen ',
                                      children: [
                                        TextSpan(
                                          text: 'vivas',
                                          style: Museum.title.copyWith(
                                            color: Museum.gold,
                                            fontStyle: FontStyle.italic,
                                          ),
                                        ),
                                      ],
                                    ),
                                    style: Museum.title,
                                  ),
                                  Container(
                                    width: 55,
                                    height: 2,
                                    color: Museum.gold,
                                    margin: const EdgeInsets.symmetric(
                                      vertical: 12,
                                    ),
                                  ),
                                  const Text(
                                    'Explora el legado ancestral\ndel Ecuador en 3D.',
                                    style: TextStyle(
                                      color: Museum.paper,
                                      fontSize: 16,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        for (final (icon, count, label) in stats)
                          Expanded(
                            child: Container(
                              margin: const EdgeInsets.symmetric(horizontal: 3),
                              padding: const EdgeInsets.symmetric(vertical: 9),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: const Color(0xffA47231),
                                ),
                                borderRadius: BorderRadius.circular(16),
                                gradient: const LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [Museum.mist, Colors.black],
                                ),
                              ),
                              child: Column(
                                children: [
                                  Icon(icon, color: Museum.gold, size: 21),
                                  Text(
                                    '$count',
                                    style: Museum.title.copyWith(fontSize: 23),
                                  ),
                                  Text(
                                    label,
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: Museum.paper,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  for (final (icon, label, page, colors) in [
                    (
                      Icons.account_balance_outlined,
                      'Explorar colección',
                      const MuseumCatalogScreen(),
                      const [Color(0xffDD9228), Color(0xffFFE399), Museum.gold],
                    ),
                    (
                      Icons.map_outlined,
                      'Mapa del museo',
                      const MuseumMapScreen(),
                      const [Museum.mist, Color(0xff773B1D), Museum.mist],
                    ),
                    (
                      Icons.view_in_ar,
                      'Experiencia interactiva AR',
                      const HomeScreen(),
                      const [Museum.ocean, Museum.mist, Museum.ocean],
                    ),
                    (
                      Icons.quiz_outlined,
                      'Desafío cultural',
                      const MuseumQuizScreen(),
                      const [Museum.ocean, Museum.mist, Museum.ocean],
                    ),
                  ])
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 6, 20, 4),
                      child: Material(
                        shape: const StadiumBorder(
                          side: BorderSide(color: Color(0xffBF853C)),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Ink(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(colors: colors),
                          ),
                          child: InkWell(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => page),
                            ),
                            child: Builder(
                              builder: (context) {
                                final color = page is MuseumCatalogScreen
                                    ? Museum.ink
                                    : Museum.paper;
                                return Container(
                                  constraints: const BoxConstraints(
                                    minHeight: 48,
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 18,
                                    vertical: 6,
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(icon, color: color),
                                      Expanded(
                                        child: Text(
                                          label,
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            color: color,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                      Icon(
                                        Icons.arrow_forward,
                                        color: color,
                                        size: 18,
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                    ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
