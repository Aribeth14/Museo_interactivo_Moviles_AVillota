import 'package:material_ui/material_ui.dart';

import '../museum_theme.dart';
import '../services/museum_catalog_service.dart';
import 'museum_catalog_screen.dart';

class MuseumMapScreen extends StatelessWidget {
  const MuseumMapScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final cultures = MuseumCatalogService().getCultures();
    void open(int i) => Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MuseumCatalogScreen(initialCulture: cultures[i]),
      ),
    );
    Widget room(int i) => Material(
      color: i == 0 ? Museum.gold : Museum.mist,
      shape: const BeveledRectangleBorder(side: BorderSide(color: Museum.aqua)),
      child: InkWell(
        onTap: () => open(i),
        child: Center(
          child: FittedBox(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '0${i + 1}',
                  style: Museum.title.copyWith(
                    fontSize: 23,
                    color: i == 0 ? Museum.ink : Museum.gold,
                  ),
                ),
                Text(
                  cultures[i],
                  style: TextStyle(
                    fontFamily: Museum.titleFont,
                    color: i == 0 ? Museum.ink : Museum.paper,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    return Scaffold(
      appBar: AppBar(title: const Text('Mapa del museo')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text(
                  'PLANTA PRINCIPAL',
                  style: Museum.caption,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Toca una sala para ver su colección.',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 18),
                AspectRatio(
                  aspectRatio: .93,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      CustomPaint(painter: _Floor()),
                      for (final (i, x, y, w, h) in [
                        (0, .11, .55, .26, .25),
                        (1, .11, .26, .26, .25),
                        (2, .25, .035, .50, .19),
                        (3, .63, .26, .26, .25),
                        (4, .63, .55, .26, .25),
                      ])
                        Align(
                          alignment: Alignment(
                            2 * x / (1 - w) - 1,
                            2 * y / (1 - h) - 1,
                          ),
                          child: FractionallySizedBox(
                            widthFactor: w,
                            heightFactor: h,
                            child: room(i),
                          ),
                        ),
                      const Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.local_florist_outlined,
                              color: Museum.aqua,
                            ),
                            Text('Patio', style: Museum.caption),
                          ],
                        ),
                      ),
                      const Align(
                        alignment: Alignment(0, .91),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.arrow_upward, color: Museum.gold),
                            Text('ENTRADA', style: Museum.caption),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  'Salas del museo',
                  style: Museum.title.copyWith(fontSize: 24),
                ),
                for (final (i, name) in cultures.indexed)
                  ListTile(
                    onTap: () => open(i),
                    leading: Text('0${i + 1}', style: Museum.caption),
                    title: Text(name),
                    trailing: const Icon(
                      Icons.arrow_forward,
                      color: Museum.gold,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Floor extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 300, size.height / 300);
    final wall = Paint()
      ..color = Museum.gold
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    final outline = Path()
      ..moveTo(119, 294)
      ..lineTo(119, 285)
      ..lineTo(3, 285)
      ..lineTo(3, 244)
      ..lineTo(25, 244)
      ..lineTo(25, 24)
      ..lineTo(66, 24)
      ..lineTo(66, 3)
      ..lineTo(234, 3)
      ..lineTo(234, 24)
      ..lineTo(275, 24)
      ..lineTo(275, 244)
      ..lineTo(297, 244)
      ..lineTo(297, 285)
      ..lineTo(181, 285)
      ..lineTo(181, 294);
    canvas.drawPath(outline, wall);
    canvas.drawRect(const Rect.fromLTWH(119, 86, 62, 140), wall);
    wall
      ..color = Museum.aqua
      ..strokeWidth = .8;
    for (final x in [33.0, 242.0]) {
      for (final y in [32.0, 253.0]) {
        for (int j = 0; j <= 7; j++) {
          canvas.drawRect(Rect.fromLTWH(x, y + j * 3, 25, 3), wall);
        }
      }
    }
    for (final x in [75.0, 225.0]) {
      canvas.drawCircle(Offset(x, 265), 10, wall);
      canvas.drawCircle(Offset(x, 265), 6, wall);
    }
  }

  @override
  bool shouldRepaint(_Floor oldDelegate) => false;
}
