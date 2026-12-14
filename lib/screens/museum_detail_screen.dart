import 'package:flutter/services.dart';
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
  static const Color muted = Color(0xFFAAA397);

  @override
  Widget build(BuildContext context) {
    final experience = MuseumExperienceService();
    final model = experience.getInteractiveModel(piece);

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
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Fotografía principal.
                _buildImage(context),

                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'COLECCIÓN ${piece.id.padLeft(2, '0')}'
                        ' · ${piece.culture.toUpperCase()}',
                        style: const TextStyle(
                          color: gold,
                          fontSize: 11,
                          letterSpacing: 2,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(height: 14),

                      Text(
                        piece.name,
                        style: const TextStyle(
                          fontFamily: 'serif',
                          fontSize: 36,
                          height: 1.15,
                          color: ivory,
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Información general.
                      _buildMetadata(),

                      const SizedBox(height: 24),

                      // Acceso rápido a realidad aumentada.
                      if (model != null) ...[
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: gold,
                              foregroundColor: background,
                              padding: const EdgeInsets.symmetric(
                                vertical: 18,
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

                        const SizedBox(height: 10),

                        const Text(
                          'Recreación digital con fines educativos. '
                          'No corresponde a una réplica arqueológica exacta.',
                          style: TextStyle(
                            color: muted,
                            fontSize: 11,
                            height: 1.5,
                          ),
                        ),

                        const SizedBox(height: 20),
                      ],

                      const Divider(color: Color(0xFF504B42)),

                      const SizedBox(height: 24),

                      // Contenido histórico.
                      _buildSection(
                        number: '01',
                        title: 'Historia de la pieza',
                        content: piece.description,
                      ),

                      _buildSection(
                        number: '02',
                        title: 'Características',
                        content: piece.characteristics,
                      ),

                      _buildSection(
                        number: '03',
                        title: 'Significado cultural',
                        content: piece.culturalMeaning,
                      ),

                      _buildSection(
                        number: '04',
                        title: 'Importancia histórica',
                        content: piece.culturalImportance,
                      ),

                      // Dato curioso.
                      if (piece.funFact.trim().isNotEmpty) _buildFunFact(),

                      const SizedBox(height: 24),

                      // Fuente de consulta.
                      if (piece.sourceUrl != null &&
                          piece.sourceUrl!.trim().isNotEmpty)
                        _buildSource(context),

                      const SizedBox(height: 24),

                      // Continuar explorando.
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: gold,
                            side: const BorderSide(color: gold),
                            padding: const EdgeInsets.symmetric(vertical: 17),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                          icon: const Icon(Icons.collections_bookmark_outlined),
                          label: const Text('Continuar explorando'),
                          onPressed: () {
                            Navigator.pop(context);
                          },
                        ),
                      ),

                      const SizedBox(height: 32),

                      const Center(
                        child: Text(
                          'MUSEO INTERACTIVO · ECUADOR',
                          textAlign: TextAlign.center,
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
        ),
      ),
    );
  }

  // ==========================================
  // FOTOGRAFÍA PRINCIPAL
  // ==========================================

  Widget _buildImage(BuildContext context) {
    return GestureDetector(
      onTap: () => _openImage(context),
      child: Container(
        width: double.infinity,
        height: 340,
        color: surface,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Hero(
                tag: 'museum-image-${piece.id}',
                child: Image.asset(
                  piece.image,
                  fit: BoxFit.contain,
                  errorBuilder: (_, error, stackTrace) {
                    return const Center(
                      child: Icon(
                        Icons.account_balance_outlined,
                        color: gold,
                        size: 80,
                      ),
                    );
                  },
                ),
              ),
            ),

            Positioned(
              right: 14,
              bottom: 14,
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: background.withValues(alpha: 0.85),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: gold.withValues(alpha: 0.4)),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.zoom_in, color: gold, size: 18),
                    SizedBox(width: 6),
                    Text(
                      'Ampliar',
                      style: TextStyle(color: ivory, fontSize: 11),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // VISOR DE IMAGEN A PANTALLA COMPLETA
  // ==========================================

  void _openImage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Scaffold(
          backgroundColor: background,
          appBar: AppBar(
            backgroundColor: background,
            foregroundColor: ivory,
            title: Text(
              piece.name,
              style: const TextStyle(color: ivory, fontSize: 16),
            ),
          ),
          body: Column(
            children: [
              Expanded(
                child: InteractiveViewer(
                  minScale: 1,
                  maxScale: 5,
                  child: Center(
                    child: Hero(
                      tag: 'museum-image-${piece.id}',
                      child: Image.asset(
                        piece.image,
                        fit: BoxFit.contain,
                        errorBuilder: (_, error, stackTrace) {
                          return const Text(
                            'Imagen no disponible',
                            style: TextStyle(color: ivory),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
              const SafeArea(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Text(
                    'Utiliza dos dedos para ampliar la imagen.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: muted, fontSize: 12),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ==========================================
  // DATOS HISTÓRICOS
  // ==========================================

  Widget _buildMetadata() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: gold.withValues(alpha: 0.25)),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _metadataItem(Icons.history, 'Periodo', piece.period),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: _metadataItem(
                  Icons.layers_outlined,
                  'Material',
                  piece.material,
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          const Divider(color: Color(0xFF504B42), height: 1),

          const SizedBox(height: 18),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _metadataItem(
                  Icons.location_on_outlined,
                  'Región cultural',
                  piece.region,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: _metadataItem(
                  Icons.calendar_today_outlined,
                  'Contexto temporal',
                  piece.historicalDate,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _metadataItem(IconData icon, String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: gold, size: 21),
        const SizedBox(height: 9),
        Text(label, style: const TextStyle(color: muted, fontSize: 11)),
        const SizedBox(height: 5),
        Text(
          value,
          style: const TextStyle(
            color: ivory,
            fontSize: 14,
            height: 1.4,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  // ==========================================
  // SECCIONES EDUCATIVAS
  // ==========================================

  Widget _buildSection({
    required String number,
    required String title,
    required String content,
  }) {
    if (content.trim().isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                number,
                style: const TextStyle(
                  color: gold,
                  fontSize: 12,
                  letterSpacing: 2,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: ivory,
                    fontFamily: 'serif',
                    fontSize: 24,
                    height: 1.2,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Text(
            content,
            style: const TextStyle(color: ivory, fontSize: 15, height: 1.8),
          ),

          const SizedBox(height: 22),

          const Divider(color: Color(0xFF504B42), height: 1),
        ],
      ),
    );
  }

  // ==========================================
  // DATO CURIOSO
  // ==========================================

  Widget _buildFunFact() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: gold.withValues(alpha: 0.45)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.lightbulb_outline, color: gold, size: 25),
              SizedBox(width: 10),
              Text(
                '¿Sabías que?',
                style: TextStyle(
                  color: gold,
                  fontFamily: 'serif',
                  fontSize: 23,
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Text(
            piece.funFact,
            style: const TextStyle(color: ivory, fontSize: 15, height: 1.7),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // FUENTE DE CONSULTA
  // ==========================================

  Widget _buildSource(BuildContext context) {
    final source = piece.sourceUrl!;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.menu_book_outlined, color: gold, size: 20),
              SizedBox(width: 10),
              Text(
                'Fuente de consulta',
                style: TextStyle(
                  color: gold,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          const Text(
            'Referencia educativa para ampliar el conocimiento '
            'sobre esta tradición cultural.',
            style: TextStyle(color: muted, fontSize: 12, height: 1.5),
          ),

          const SizedBox(height: 12),

          SelectableText(
            source,
            style: const TextStyle(color: ivory, fontSize: 12, height: 1.5),
          ),

          const SizedBox(height: 12),

          TextButton.icon(
            style: TextButton.styleFrom(foregroundColor: gold),
            icon: const Icon(Icons.copy, size: 16),
            label: const Text('Copiar enlace'),
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: source));

              if (!context.mounted) return;

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Enlace copiado correctamente.')),
              );
            },
          ),
        ],
      ),
    );
  }
}
