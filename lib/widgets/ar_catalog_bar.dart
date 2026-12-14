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
        const Padding(
          padding: EdgeInsets.only(bottom: 10),
          child: Text(
            'COLECCIÓN INTERACTIVA',
            style: TextStyle(
              color: gold,
              fontSize: 11,
              letterSpacing: 2,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        SizedBox(
          height: 94,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            itemCount: objects.length,
            separatorBuilder: (_, _) => const SizedBox(width: 10),
            itemBuilder: (context, index) {
              final type = objects[index];
              final isActive = activeTypes.contains(type);

              return InkWell(
                onTap: () => onAddObject(type),
                borderRadius: BorderRadius.circular(12),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: 108,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: isActive
                        ? gold.withValues(alpha: 0.24)
                        : const Color(0xFF141412).withValues(alpha: 0.85),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isActive ? gold : gold.withValues(alpha: 0.35),
                      width: isActive ? 2 : 1,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(type.icon, size: 27, color: isActive ? gold : ivory),
                      const SizedBox(height: 7),
                      Text(
                        type.label,
                        maxLines: 2,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: isActive
                              ? FontWeight.w700
                              : FontWeight.w500,
                          color: isActive ? gold : ivory,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
