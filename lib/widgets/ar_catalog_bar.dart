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

  static const Color gold = Color(0xFFB49A70);
  static const Color ivory = Color(0xFFEDE7DC);
  static const Color background = Color(0xFF141412);
  static const Color surface = Color(0xFF242420);
  static const Color muted = Color(0xFFAAA397);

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
    final objects = ArObjectType.museumObjects;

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
          height: 126,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: objects.length,
            separatorBuilder: (_, index) {
              return const SizedBox(width: 9);
            },
            itemBuilder: (context, index) {
              return _buildCard(objects[index]);
            },
          ),
        ),

        const SizedBox(height: 7),

        // Indicación de desplazamiento.
        const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.chevron_left, color: muted, size: 14),

            SizedBox(width: 4),

            Text(
              'Desliza para descubrir más piezas',
              style: TextStyle(color: muted, fontSize: 10),
            ),

            SizedBox(width: 4),

            Icon(Icons.chevron_right, color: muted, size: 14),
          ],
        ),
      ],
    );
  }

  // ==========================================
  // TARJETA DE CADA MODELO CULTURAL
  // ==========================================

  Widget _buildCard(ArObjectType type) {
    final isActive = activeTypes.contains(type);
    final image = _images[type];
    final culture = _cultures[type] ?? 'Ecuador';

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
            duration: const Duration(milliseconds: 180),
            width: 112,
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: isActive
                  ? const Color(0xFF393226)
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

                      // Etiqueta 3D.
                      Positioned(
                        top: 4,
                        left: 4,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 5,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: background.withValues(alpha: 0.85),
                            borderRadius: BorderRadius.circular(3),
                          ),
                          child: const Text(
                            '3D',
                            style: TextStyle(
                              color: gold,
                              fontSize: 8,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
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
