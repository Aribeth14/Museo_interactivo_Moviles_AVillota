import '../museum_theme.dart';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../models/museum_piece.dart';
import '../services/museum_experience_service.dart';
import 'home_screen.dart';

class MuseumDetailScreen extends StatelessWidget {
  const MuseumDetailScreen({super.key, required this.piece});

  final MuseumPiece piece;

  @override
  Widget build(BuildContext context) {
    final experience = MuseumExperienceService();
    final model = experience.getInteractiveModel(piece);

    return Scaffold(
      backgroundColor: Museum.ink,
      appBar: AppBar(
        backgroundColor: Museum.ink,
        foregroundColor: Museum.paper,
        centerTitle: true,
        title: const Text(
          'PATRIMONIO CULTURAL',
          style: TextStyle(
            fontFamily: Museum.titleFont,
            fontSize: 13,
            letterSpacing: 2,
            color: Museum.emerald,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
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
                          'CULTURA ${piece.culture.toUpperCase()}',
                          style: const TextStyle(
                            fontFamily: Museum.titleFont,
                            color: Museum.emerald,
                            fontSize: 11,
                            letterSpacing: 2,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        const SizedBox(height: 14),

                        Text(
                          piece.name,
                          style: const TextStyle(
                            fontFamily: Museum.titleFont,
                            fontSize: 36,
                            height: 1.15,
                            color: Museum.paper,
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
                                backgroundColor: Museum.emerald,
                                foregroundColor: Museum.ink,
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
                                'Explorar modelo 3D y AR',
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
                              color: Museum.muted,
                              fontSize: 11,
                              height: 1.5,
                            ),
                          ),

                          const SizedBox(height: 20),
                        ],

                        const Divider(color: Color(0xFF51452B)),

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
                              foregroundColor: Museum.emerald,
                              side: const BorderSide(color: Museum.emerald),
                              padding: const EdgeInsets.symmetric(vertical: 17),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6),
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

                        const SizedBox(height: 32),

                        const Center(
                          child: Text(
                            'MUSEO INTERACTIVO · ECUADOR',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: Museum.titleFont,
                              color: Museum.muted,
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
        height: (MediaQuery.sizeOf(context).height * .46).clamp(260.0, 480.0),
        decoration: Museum.room,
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
                        color: Museum.emerald,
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
                  color: Museum.ink.withValues(alpha: 0.85),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(
                    color: Museum.emerald.withValues(alpha: 0.4),
                  ),
                ),
                child: const Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,

                  children: [
                    Icon(Icons.zoom_in, color: Museum.emerald, size: 18),
                    SizedBox(width: 6),
                    Text(
                      'Ampliar',
                      style: TextStyle(color: Museum.paper, fontSize: 11),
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
          backgroundColor: Museum.ink,
          appBar: AppBar(
            backgroundColor: Museum.ink,
            foregroundColor: Museum.paper,
            title: Text(
              piece.name,
              style: const TextStyle(
                fontFamily: Museum.titleFont,
                color: Museum.paper,
                fontSize: 16,
              ),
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
                            style: TextStyle(color: Museum.paper),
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
                    style: TextStyle(color: Museum.muted, fontSize: 12),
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
        color: Museum.mist,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Museum.emerald.withValues(alpha: 0.25)),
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

          const Divider(color: Color(0xFF51452B), height: 1),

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
        Icon(icon, color: Museum.emerald, size: 21),
        const SizedBox(height: 9),
        Text(label, style: const TextStyle(color: Museum.muted, fontSize: 11)),
        const SizedBox(height: 5),
        Text(
          value,
          style: const TextStyle(
            color: Museum.paper,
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
              CircleAvatar(
                radius: 17,
                backgroundColor: Museum.emerald,
                child: Text(
                  number,
                  style: const TextStyle(color: Museum.ocean, fontSize: 13),
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: Museum.paper,
                    fontFamily: Museum.titleFont,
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
            style: const TextStyle(
              color: Museum.paper,
              fontSize: 15,
              height: 1.8,
            ),
          ),

          const SizedBox(height: 22),

          const Divider(color: Color(0xFF51452B), height: 1),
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
        color: const Color(0xff302512),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Museum.emerald.withValues(alpha: 0.45)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Icon(Icons.lightbulb_outline, color: Museum.emerald, size: 25),
              SizedBox(width: 10),
              Text(
                '¿Sabías que?',
                style: TextStyle(
                  color: Museum.emerald,
                  fontFamily: Museum.titleFont,
                  fontSize: 23,
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Text(
            piece.funFact,
            style: const TextStyle(
              color: Museum.paper,
              fontSize: 15,
              height: 1.7,
            ),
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
        color: Museum.ocean,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Icon(Icons.menu_book_outlined, color: Museum.emerald, size: 20),
              SizedBox(width: 10),
              Text(
                'Fuente de consulta',
                style: TextStyle(
                  fontFamily: Museum.titleFont,
                  color: Museum.emerald,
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
            style: TextStyle(color: Museum.muted, fontSize: 12, height: 1.5),
          ),

          const SizedBox(height: 12),

          SelectableText(
            source,
            style: const TextStyle(
              color: Museum.paper,
              fontSize: 12,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 12),

          TextButton.icon(
            style: TextButton.styleFrom(foregroundColor: Museum.emerald),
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
