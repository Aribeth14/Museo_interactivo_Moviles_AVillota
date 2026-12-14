import '../museum_theme.dart';

import 'package:material_ui/material_ui.dart';

import '../models/ar_object.dart';

class ArCatalogBar extends StatelessWidget {
  const ArCatalogBar({
    super.key,
    required this.onAddObject,
    this.activeTypes = const {},
  });

  final ValueChanged<ArObjectType> onAddObject;
  final Set<ArObjectType> activeTypes;

  static const Color gold = Museum.aqua;
  static const Color ivory = Museum.paper;
  static const Color background = Museum.ink;
  static const Color surface = Museum.ocean;
  static const Color muted = Museum.mist;

  // Fotografías asociadas a los modelos culturales.
  static const Map<ArObjectType, String> _images = {
    ArObjectType.valdiviaVenus: 'assets/museum/valdivia.jpg',

    ArObjectType.chorreraVessel: 'assets/museum/chorrera.png',

    ArObjectType.mantenaSeat: 'assets/museum/mantena.jpg',

    ArObjectType.tolitaMask: 'assets/museum/tolita.jpg',

    ArObjectType.jamaFigure: 'assets/museum/jama.jpg',

    ArObjectType.valdiviaBowl: 'assets/museum/valdivia_cuenco.jpg',

    ArObjectType.chorreraWhistle: 'assets/museum/chorrera_silbato.jpg',

    ArObjectType.chorreraAnimal: 'assets/museum/chorrera_animal.jpg',

    ArObjectType.tolitaOrnament: 'assets/museum/tolita_oro.jpg',

    ArObjectType.mantenaVessel: 'assets/museum/mantena_vasija.jpg',
  };

  // Cultura correspondiente a cada modelo.
  static const Map<ArObjectType, String> _cultures = {
    ArObjectType.valdiviaVenus: 'Valdivia',
    ArObjectType.chorreraVessel: 'Chorrera',
    ArObjectType.mantenaSeat: 'Manteña',
    ArObjectType.tolitaMask: 'La Tolita',
    ArObjectType.jamaFigure: 'Jama-Coaque',
    ArObjectType.valdiviaBowl: 'Valdivia',
    ArObjectType.chorreraWhistle: 'Chorrera',
    ArObjectType.chorreraAnimal: 'Chorrera',
    ArObjectType.tolitaOrnament: 'La Tolita',
    ArObjectType.mantenaVessel: 'Manteña',
  };

  @override
  Widget build(BuildContext context) {
    final objects = [...ArObjectType.museumObjects];
    if (activeTypes.any((type) => !type.isMuseumPiece)) {
      objects.insertAll(
        0,
        ArObjectType.values.where((type) => !type.isMuseumPiece),
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Encabezado de la colección.
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              const Expanded(
                child: Text(
                  'COLECCIÓN INTERACTIVA',
                  style: TextStyle(
                    fontFamily: Museum.titleFont,
                    color: gold,
                    fontSize: 10,
                    letterSpacing: 1.8,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              Text(
                '${objects.length} modelos',
                style: const TextStyle(color: muted, fontSize: 10),
              ),
            ],
          ),
        ),

        const SizedBox(height: 10),

        // Catálogo horizontal.
        SizedBox(
          height: 108,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: objects.length,
            separatorBuilder: (_, index) {
              return const SizedBox(width: 9);
            },
            itemBuilder: (context, index) {
              return _buildCard(context, objects[index]);
            },
          ),
        ),

        const SizedBox(height: 4),
      ],
    );
  }

  // ==========================================
  // TARJETA DE CADA MODELO CULTURAL
  // ==========================================

  Widget _buildCard(BuildContext context, ArObjectType type) {
    final isActive = activeTypes.contains(type);
    final image = _images[type];
    final culture = _cultures[type] ?? (type.isMuseumPiece ? 'Ecuador' : 'AR');

    return Semantics(
      button: true,
      selected: isActive,
      label: '${type.label}, cultura $culture',
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => onAddObject(type),
          borderRadius: BorderRadius.circular(8),
          child: AnimatedContainer(
            duration: Museum.motion(context, 180),
            width: 112,
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: isActive
                  ? Museum.emerald
                  : background.withValues(alpha: 0.95),

              borderRadius: BorderRadius.circular(8),

              border: Border.all(
                color: isActive ? gold : gold.withValues(alpha: 0.30),
                width: isActive ? 1.8 : 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Fotografía de la pieza.
                Expanded(
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(5),
                        child: Container(
                          color: surface,
                          child: image != null
                              ? Image.asset(
                                  image,
                                  fit: BoxFit.contain,
                                  errorBuilder: (context, error, stackTrace) {
                                    return _buildFallback(type);
                                  },
                                )
                              : _buildFallback(type),
                        ),
                      ),

                      // Indicador de selección.
                      if (isActive)
                        Positioned(
                          top: 4,
                          right: 4,
                          child: Container(
                            padding: const EdgeInsets.all(3),
                            decoration: const BoxDecoration(
                              color: gold,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.check,
                              color: background,
                              size: 12,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

                const SizedBox(height: 6),

                // Nombre de la pieza.
                SizedBox(
                  height: 25,
                  child: Text(
                    type.label,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: isActive ? gold : ivory,
                      fontSize: 10,
                      height: 1.2,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                const SizedBox(height: 3),

                // Cultura de origen.
                Text(
                  culture,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: muted, fontSize: 9),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Imagen alternativa cuando el recurso no está disponible.
  Widget _buildFallback(ArObjectType type) {
    return Center(child: Icon(type.icon, color: type.accentColor, size: 32));
  }
}
