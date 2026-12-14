import '../museum_theme.dart';

import 'package:material_ui/material_ui.dart';

import '../models/ar_object.dart';

class ArObjectControlsBar extends StatelessWidget {
  const ArObjectControlsBar({
    super.key,
    required this.selected,
    required this.onScaleDown,
    required this.onScaleUp,
    required this.onRotateLeft,
    required this.onRotateRight,
    required this.onEditLabel,
    required this.onRemoveSelected,
    required this.onClearAll,
    this.exhibitionMode = false,
    this.autoRotate = true,
    this.isNarrating = false,
    this.onToggleAutoRotate,
    this.onReset,
    this.onShowInfo,
    this.onNarrate,
    this.onCompare,
  });

  final PlacedArObject selected;
  final VoidCallback onScaleDown, onScaleUp, onRotateLeft, onRotateRight;
  final VoidCallback? onEditLabel;
  final VoidCallback onRemoveSelected, onClearAll;
  final bool exhibitionMode, autoRotate, isNarrating;
  final VoidCallback? onToggleAutoRotate,
      onReset,
      onShowInfo,
      onNarrate,
      onCompare;
  static const gold = Museum.aqua;
  static const ivory = Museum.paper;

  @override
  Widget build(BuildContext context) {
    final actions = <Widget>[
      _action(Icons.remove, 'Reducir', onScaleDown),
      _action(Icons.add, 'Ampliar', onScaleUp),
      if (exhibitionMode) ...[
        if (onToggleAutoRotate != null)
          _action(
            autoRotate ? Icons.pause : Icons.play_arrow,
            autoRotate ? 'Pausar' : 'Girar',
            onToggleAutoRotate!,
          ),
        if (onReset != null) _action(Icons.restart_alt, 'Reiniciar', onReset!),
      ] else ...[
        _action(Icons.rotate_left, 'Izquierda', onRotateLeft),
        _action(Icons.rotate_right, 'Derecha', onRotateRight),
        if (onEditLabel != null)
          _action(Icons.text_fields, 'Etiqueta', onEditLabel!),
        _action(Icons.delete_outline, 'Quitar', onRemoveSelected),
        _action(Icons.layers_clear_outlined, 'Limpiar', onClearAll),
      ],
      if (onShowInfo != null)
        _action(Icons.info_outline, 'Historia', onShowInfo!),
      if (onNarrate != null)
        _action(
          isNarrating ? Icons.stop : Icons.volume_up_outlined,
          isNarrating ? 'Detener' : 'Escuchar',
          onNarrate!,
        ),
      if (onCompare != null)
        _action(Icons.compare_arrows, 'Comparar', onCompare!),
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Container(
        padding: const EdgeInsets.fromLTRB(8, 5, 8, 3),
        decoration: BoxDecoration(
          color: Museum.ocean,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: gold.withValues(alpha: 0.35)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    selected.type.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: ivory,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Text(
                  '${(selected.scale * 100).round()}%',
                  style: const TextStyle(color: gold, fontSize: 10),
                ),
              ],
            ),
            LayoutBuilder(
              builder: (context, constraints) {
                final width = (constraints.maxWidth / actions.length)
                    .clamp(54.0, 100.0)
                    .toDouble();
                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (final action in actions)
                        SizedBox(width: width, child: action),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _action(IconData icon, String label, VoidCallback callback) {
    return Tooltip(
      message: label,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: callback,
          borderRadius: BorderRadius.circular(6),
          child: SizedBox(
            height: 48,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 22, color: gold),
                const SizedBox(height: 2),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: ivory, fontSize: 10),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
