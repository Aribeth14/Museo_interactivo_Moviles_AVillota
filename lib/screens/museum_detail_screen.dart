
import 'package:material_ui/material_ui.dart';
import '../models/museum_piece.dart';

class MuseumDetailScreen extends StatelessWidget {
  const MuseumDetailScreen({
    super.key,
    required this.piece,
  });

  final MuseumPiece piece;

  static const Color background = Color(0xFF141412);
  static const Color gold = Color(0xFFB49A70);
  static const Color ivory = Color(0xFFEDE7DC);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        foregroundColor: ivory,
        title: const Text(
          'PATRIMONIO CULTURAL',
          style: TextStyle(
            fontSize: 12,
            letterSpacing: 3,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 320,
              width: double.infinity,
              child: Image.asset(
                piece.image,
                fit: BoxFit.contain,
                errorBuilder: (_, error, stack) {
                  return const Center(
                    child: Icon(
                      Icons.image_not_supported_outlined,
                      size: 70,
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
                      letterSpacing: 4,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    piece.name,
                    style: const TextStyle(
                      fontFamily: 'serif',
                      fontSize: 36,
                      height: 1.1,
                      color: ivory,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Divider(
                    color: Color(0xFF504B42),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'PERIODO HISTÓRICO',
                    style: TextStyle(
                      color: gold,
                      fontSize: 11,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    piece.period,
                    style: const TextStyle(
                      color: ivory,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 28),
                  const Text(
                    'Acerca de la pieza',
                    style: TextStyle(
                      fontFamily: 'serif',
                      fontSize: 26,
                      color: ivory,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    piece.description,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.7,
                      color: Color(0xFFAAA397),
                    ),
                  ),
                  const SizedBox(height: 30),
                  const Divider(
                    color: Color(0xFF504B42),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'PATRIMONIO ANCESTRAL DEL ECUADOR',
                    style: TextStyle(
                      color: gold,
                      fontSize: 10,
                      letterSpacing: 2,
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

