import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../ar/ar_object_painter.dart';
import '../models/ar_object.dart';
import '../models/gps_metadata.dart';

class ArInteractiveStage extends StatefulWidget {
  const ArInteractiveStage({
    super.key,
    required this.objects,
    required this.orientation,
    required this.animationPhase,
    required this.selectedInstanceId,
    required this.onSelect,
    required this.onUpdateObject,
    this.gps,
    this.showPlaneGrid = false,
    this.applyParallax = true,
    this.exhibitionMode = false,
    this.autoRotate = true,
    this.resetVersion = 0,
  });

  final List<PlacedArObject> objects;
  final ArOrientation orientation;
  final double animationPhase;
  final String? selectedInstanceId;
  final ValueChanged<String?> onSelect;
  final ValueChanged<PlacedArObject> onUpdateObject;
  final GpsMetadata? gps;

  final bool showPlaneGrid;
  final bool applyParallax;

  // Configuración del modo exposición.
  final bool exhibitionMode;
  final bool autoRotate;
  final int resetVersion;

  @override
  State<ArInteractiveStage> createState() => _ArInteractiveStageState();
}

class _ArInteractiveStageState extends State<ArInteractiveStage> {
  PlacedArObject? _gestureTarget;
  Offset? _startFocal;

  double _startNormX = 0.5;
  double _startNormY = 0.5;
  double _startScale = 1.0;
  double _startRotation = 0.0;

  // Rotación tridimensional manual.
  double _manualYaw = 0.0;
  double _manualPitch = 0.0;

  double _startYaw = 0.0;
  double _startPitch = 0.0;

  double _pausedPhase = 0.0;
  bool _isInteracting = false;

  @override
  void didUpdateWidget(covariant ArInteractiveStage oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Reiniciar la orientación al cambiar de pieza.
    if (oldWidget.selectedInstanceId != widget.selectedInstanceId ||
        oldWidget.resetVersion != widget.resetVersion ||
        oldWidget.exhibitionMode != widget.exhibitionMode) {
      _manualYaw = 0.0;
      _manualPitch = 0.0;
      _pausedPhase = 0.0;
    }

    // Conservar el ángulo cuando se pausa la rotación.
    if (oldWidget.autoRotate && !widget.autoRotate) {
      _pausedPhase = widget.animationPhase;
    }
  }

  double get _effectivePhase {
    if (!widget.exhibitionMode) {
      return widget.animationPhase;
    }

    if (!widget.autoRotate || _isInteracting) {
      return _pausedPhase;
    }

    return widget.animationPhase;
  }

  ArOrientation get _effectiveOrientation {
    if (!widget.exhibitionMode) {
      return widget.orientation;
    }

    return ArOrientation(
      pitch: widget.orientation.pitch + _manualPitch,
      yaw: widget.orientation.yaw + _manualYaw,
      roll: widget.orientation.roll,
    );
  }

  PlacedArObject? _getSelectedObject() {
    for (final obj in widget.objects) {
      if (obj.instanceId == widget.selectedInstanceId) {
        return obj;
      }
    }

    return null;
  }

  PlacedArObject? _hitTest(Offset localPos, Size size) {
    final baseUnit = size.shortestSide * 0.27;

    for (var i = widget.objects.length - 1; i >= 0; i--) {
      final obj = widget.objects[i];

      final useParallax = widget.applyParallax && !widget.exhibitionMode;

      final parallaxX = useParallax
          ? widget.orientation.yaw * size.width * 0.035
          : 0.0;

      final parallaxY = useParallax
          ? widget.orientation.pitch * size.height * 0.035
          : 0.0;

      final center = Offset(
        obj.normalizedX * size.width + parallaxX,
        obj.normalizedY * size.height + parallaxY,
      );

      final hitRadius = (baseUnit * obj.scale * 0.65).clamp(44.0, 220.0);

      if ((localPos - center).distance <= hitRadius) {
        return obj;
      }
    }

    return null;
  }

  // ==========================================
  // INICIO DEL GESTO
  // ==========================================

  void _handleScaleStart(ScaleStartDetails details, Size size) {
    final target =
        _hitTest(details.localFocalPoint, size) ?? _getSelectedObject();

    if (target == null) {
      _gestureTarget = null;
      return;
    }

    widget.onSelect(target.instanceId);

    _gestureTarget = target;
    _startFocal = details.localFocalPoint;

    _startNormX = target.normalizedX;
    _startNormY = target.normalizedY;
    _startScale = target.scale;
    _startRotation = target.rotationZ;

    _startYaw = _manualYaw;
    _startPitch = _manualPitch;

    setState(() {
      _pausedPhase = _effectivePhase;
      _isInteracting = true;
    });
  }

  // ==========================================
  // ACTUALIZACIÓN DEL GESTO
  // ==========================================

  void _handleScaleUpdate(ScaleUpdateDetails details, Size size) {
    final target = _gestureTarget;
    final startFocal = _startFocal;

    if (target == null || startFocal == null) {
      return;
    }

    if (size.width <= 0 || size.height <= 0) {
      return;
    }

    final delta = details.localFocalPoint - startFocal;

    final nextScale = (_startScale * details.scale).clamp(0.35, 2.8);

    // MODO EXPOSICIÓN:
    // Deslizar para observar diferentes ángulos.
    if (widget.exhibitionMode && target.type.isMuseumPiece) {
      setState(() {
        _manualYaw = (_startYaw + delta.dx * 0.012) % (2 * math.pi);

        _manualPitch = (_startPitch + delta.dy * 0.008).clamp(
          -math.pi / 2,
          math.pi / 2,
        );
      });

      final updated = target.copyWith(
        scale: nextScale,
        rotationZ: _startRotation + details.rotation,
      );

      _gestureTarget = updated;
      widget.onUpdateObject(updated);

      return;
    }

    // MODO CÁMARA Y EDITOR:
    // Mantener desplazamiento y gestos originales.
    final nextX = (_startNormX + delta.dx / size.width).clamp(0.05, 0.95);

    final nextY = (_startNormY + delta.dy / size.height).clamp(0.05, 0.95);

    final updated = target.copyWith(
      normalizedX: nextX,
      normalizedY: nextY,
      scale: nextScale,
      rotationZ: _startRotation + details.rotation,
    );

    _gestureTarget = updated;
    widget.onUpdateObject(updated);
  }

  void _handleScaleEnd(ScaleEndDetails details) {
    setState(() {
      _gestureTarget = null;
      _startFocal = null;
      _isInteracting = false;
    });
  }

  // ==========================================
  // REINICIAR POSICIÓN DEL MODELO
  // ==========================================

  void _resetModel() {
    final selected = _getSelectedObject();

    if (selected == null) return;

    setState(() {
      _manualYaw = 0.0;
      _manualPitch = 0.0;
      _pausedPhase = 0.0;
    });

    widget.onUpdateObject(
      selected.copyWith(
        normalizedX: 0.5,
        normalizedY: 0.32,
        scale: selected.type.defaultScale,
        rotationZ: 0.0,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = Size(constraints.maxWidth, constraints.maxHeight);

        return GestureDetector(
          behavior: HitTestBehavior.translucent,

          onTapUp: (details) {
            final hit = _hitTest(details.localPosition, size);

            if (hit != null) {
              widget.onSelect(hit.instanceId);
            } else if (!widget.exhibitionMode) {
              widget.onSelect(null);
            }
          },

          // Doble toque para restaurar la figura.
          onDoubleTap: widget.exhibitionMode ? _resetModel : null,

          onScaleStart: (details) {
            _handleScaleStart(details, size);
          },

          onScaleUpdate: (details) {
            _handleScaleUpdate(details, size);
          },

          onScaleEnd: _handleScaleEnd,

          child: Stack(
            fit: StackFit.expand,
            children: [
              // Cuadrícula disponible en cámara AR.
              if (widget.showPlaneGrid && !widget.exhibitionMode)
                IgnorePointer(
                  child: CustomPaint(
                    painter: ArPlaneGridPainter(
                      orientation: widget.orientation,
                    ),
                  ),
                ),

              // Renderizado de los modelos.
              IgnorePointer(
                child: CustomPaint(
                  painter: ArScenePainter(
                    objects: widget.objects,
                    orientation: _effectiveOrientation,
                    animationPhase: _effectivePhase,
                    gps: widget.gps,
                    selectedInstanceId: widget.selectedInstanceId,
                    showSelectionReticle: !widget.exhibitionMode,
                    applyParallax:
                        widget.applyParallax && !widget.exhibitionMode,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
