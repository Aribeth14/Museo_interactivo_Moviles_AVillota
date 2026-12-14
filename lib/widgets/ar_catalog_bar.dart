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

  @override
  Widget build(BuildContext context) {
    final objects = ArObjectType.museumObjects;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'COLECCIÓN INTERACTIVA',
          style: TextStyle(color: gold, fontSize: 10, letterSpacing: 2),
        ),
        const SizedBox(height: 8),
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 390),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  for (final type in objects)
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: _buildCard(type),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCard(ArObjectType type) {
    final isActive = activeTypes.contains(type);

    return InkWell(
      onTap: () => onAddObject(type),
      borderRadius: BorderRadius.circular(10),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        height: 76,
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: isActive
              ? gold.withValues(alpha: 0.25)
              : const Color(0xFF141412).withValues(alpha: 0.90),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isActive ? gold : gold.withValues(alpha: 0.35),
            width: isActive ? 2 : 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(type.icon, size: 24, color: isActive ? gold : ivory),
            const SizedBox(height: 5),
            Text(
              type.label,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 10,
                height: 1.2,
                color: isActive ? gold : ivory,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
