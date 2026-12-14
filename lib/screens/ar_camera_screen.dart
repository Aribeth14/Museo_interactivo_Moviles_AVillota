import 'dart:async';

import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../models/ar_object.dart';
import '../models/gps_metadata.dart';
import '../models/saved_photo.dart';
import '../services/ar_overlay_renderer.dart';
import '../services/ar_sensor_service.dart';
import '../services/location_service.dart';
import '../services/photo_processor_service.dart';
import '../services/photo_storage_service.dart';
import '../widgets/ar_catalog_bar.dart';
import '../widgets/ar_interactive_stage.dart';
import '../widgets/ar_object_controls_bar.dart';
import '../widgets/gps_status_pill.dart';
import 'ar_photo_editor_screen.dart';
import '../services/museum_catalog_service.dart';
import 'museum_detail_screen.dart';

/// Live AR Camera viewfinder with 3D sensor-driven objects, interactive touch/mouse
/// placement, perspective AR plane grid, live GPS HUD, and gallery import fallback.
class ArCameraScreen extends StatefulWidget {
  const ArCameraScreen({
    super.key,
    this.initialObjectType,
    required this.locationService,
    required this.sensorService,
    required this.overlayRenderer,
    required this.processorService,
    required this.storageService,
    required this.latestPhoto,
    required this.onPhotoSaved,
    required this.onOpenGallery,
  });

  final ArObjectType? initialObjectType;
  final LocationService locationService;
  final ArSensorService sensorService;
  final ArOverlayRenderer overlayRenderer;
  final PhotoProcessorService processorService;
  final PhotoStorageService storageService;
  final SavedPhoto? latestPhoto;
  final ValueChanged<SavedPhoto> onPhotoSaved;
  final VoidCallback onOpenGallery;

  @override
  State<ArCameraScreen> createState() => _ArCameraScreenState();
}

class _ArCameraScreenState extends State<ArCameraScreen>
    with WidgetsBindingObserver, SingleTickerProviderStateMixin {
  List<CameraDescription> _cameras = const [];
  CameraController? _controller;
  int _selectedCameraIndex = 0;

  bool _isInitializingCamera = false;
  bool _exhibitionMode = true;
  bool _autoRotate = true;
  int _resetVersion = 0;
  final _catalog = MuseumCatalogService();
  bool _isCapturing = false;
  String? _cameraError;

  List<PlacedArObject> _arObjects = const [];
  String? _selectedObjectId;
  int _objectCounter = 1;

  bool _sensorsEnabled = true;
  bool _showPlaneGrid = false;
  ArOrientation _orientation = const ArOrientation();
  StreamSubscription<ArOrientation>? _sensorSubscription;

  GpsMetadata? _latestGps;
  LocationAccessStatus? _gpsStatus;
  bool _isAcquiringGps = true;
  StreamSubscription<GpsMetadata>? _gpsSubscription;

  late final AnimationController _animController;
  final ImagePicker _imagePicker = ImagePicker();

  @override
  void initState() {
    super.initState();
    final initial = widget.initialObjectType;
    if (initial != null && initial.isMuseumPiece) {
      _arObjects = [
        PlacedArObject(
          instanceId: 'museum_initial',
          type: initial,
          normalizedX: 0.5,
          normalizedY: 0.5,
          scale: initial.defaultScale,
        ),
      ];
      _selectedObjectId = 'museum_initial';
    }
    WidgetsBinding.instance.addObserver(this);
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 7),
    )..repeat();
    if (initial == null) {
      _addInitialMuseumPiece();
    }
    _initSensors();
    _initGpsTracking();
  }

  void _toggleAutoRotate() {
    setState(() => _autoRotate = !_autoRotate);
  }

  void _resetSelectedModel() {
    final selected = _selectedObject;
    if (selected == null) return;
    setState(() {
      _resetVersion++;
      _arObjects = _arObjects
          .map(
            (obj) => obj.instanceId == selected.instanceId
                ? obj.copyWith(
                    normalizedX: 0.5,
                    normalizedY: 0.5,
                    scale: obj.type.defaultScale,
                    rotationZ: 0.0,
                  )
                : obj,
          )
          .toList();
    });
  }

  Future<void> _showSelectedInfo() async {
    final piece = _catalog.getPieceByModelId(_selectedObject?.type.id);
    if (piece == null) return;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF242420),
      builder: (sheetContext) => SafeArea(
        child: FractionallySizedBox(
          heightFactor: 0.72,
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Text(
                piece.culture.toUpperCase(),
                style: const TextStyle(
                  color: Color(0xFFB49A70),
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                piece.name,
                style: const TextStyle(fontSize: 26, color: Color(0xFFEDE7DC)),
              ),
              const SizedBox(height: 12),
              Text('${piece.period} · ${piece.material}'),
              const SizedBox(height: 16),
              Text(piece.description),
              const SizedBox(height: 16),
              const Text(
                'Características',
                style: TextStyle(
                  color: Color(0xFFB49A70),
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(piece.characteristics),
              const SizedBox(height: 16),
              const Text(
                '¿Sabías que?',
                style: TextStyle(
                  color: Color(0xFFB49A70),
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(piece.funFact),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: () {
                  Navigator.pop(sheetContext);
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => MuseumDetailScreen(piece: piece),
                    ),
                  );
                },
                child: const Text('Ver ficha histórica completa'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _addInitialMuseumPiece() {
    const type = ArObjectType.valdiviaVenus;
    _arObjects = [
      PlacedArObject(
        instanceId: 'museum_initial',
        type: type,
        normalizedX: 0.5,
        normalizedY: 0.5,
        scale: type.defaultScale,
      ),
    ];
    _selectedObjectId = 'museum_initial';
  }

  Future<void> _toggleExperience() async {
    if (_isInitializingCamera || _isCapturing) return;
    if (_exhibitionMode) {
      setState(() => _exhibitionMode = false);
      await _initCamera();
    } else {
      final previous = _controller;
      setState(() {
        _exhibitionMode = true;
        final selected = _selectedObject;
        if (selected != null) {
          _arObjects = [selected.copyWith(normalizedX: 0.5, normalizedY: 0.5)];
        } else {
          _addInitialMuseumPiece();
        }
        _resetVersion++;
        _controller = null;
        _cameraError = null;
      });
      await previous?.dispose();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _animController.dispose();
    _sensorSubscription?.cancel();
    _gpsSubscription?.cancel();
    _controller?.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (_exhibitionMode) return;
    if (state == AppLifecycleState.inactive ||
        state == AppLifecycleState.paused) {
      final controller = _controller;
      _controller = null;
      controller?.dispose();
    } else if (state == AppLifecycleState.resumed &&
        !_isInitializingCamera &&
        _controller == null) {
      _initCamera();
      _initGpsTracking();
    }
  }

  PlacedArObject? get _selectedObject {
    if (_selectedObjectId == null) return null;
    for (final obj in _arObjects) {
      if (obj.instanceId == _selectedObjectId) return obj;
    }
    return null;
  }

  void _initSensors() {
    _sensorSubscription?.cancel();
    if (!_sensorsEnabled) {
      setState(() => _orientation = const ArOrientation());
      return;
    }

    _sensorSubscription = widget.sensorService.orientationStream().listen(
      (orientation) {
        if (!mounted || !_sensorsEnabled) return;
        setState(() => _orientation = orientation);
      },
      onError: (_) {
        if (!mounted) return;
        setState(() {
          _sensorsEnabled = false;
          _orientation = const ArOrientation();
        });
      },
    );
  }

  String _cameraMessage(Object error) {
    if (error is CameraException &&
        error.code.toLowerCase().contains('accessdenied')) {
      return 'Permite el acceso a la cámara o elige una foto para explorar.';
    }
    return 'No se pudo abrir la cámara. Reintenta o elige una foto.';
  }

  Future<void> _initCamera() async {
    setState(() {
      _isInitializingCamera = true;
      _cameraError = null;
    });

    try {
      final cameras = await availableCameras();
      if (!mounted) return;

      if (cameras.isEmpty) {
        setState(() {
          _cameras = const [];
          _isInitializingCamera = false;
          _cameraError =
              'Sin cámara detectada. Puedes importar una foto para aplicar AR.';
        });
        return;
      }

      final backIndex = cameras.indexWhere(
        (c) => c.lensDirection == CameraLensDirection.back,
      );
      _cameras = cameras;
      _selectedCameraIndex = backIndex >= 0 ? backIndex : 0;
      await _startCameraController(_cameras[_selectedCameraIndex]);
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isInitializingCamera = false;
        _cameraError = _cameraMessage(error);
      });
    }
  }

  Future<void> _startCameraController(CameraDescription description) async {
    final previous = _controller;
    _controller = null;
    await previous?.dispose();

    final controller = CameraController(
      description,
      ResolutionPreset.high,
      enableAudio: false,
      imageFormatGroup: ImageFormatGroup.jpeg,
    );

    try {
      await controller.initialize();
      if (!mounted) {
        await controller.dispose();
        return;
      }
      setState(() {
        _controller = controller;
        _isInitializingCamera = false;
        _cameraError = null;
      });
    } catch (error) {
      await controller.dispose();
      if (!mounted) return;
      setState(() {
        _isInitializingCamera = false;
        _cameraError = _cameraMessage(error);
      });
    }
  }

  Future<void> _initGpsTracking() async {
    setState(() => _isAcquiringGps = true);
    final status = await widget.locationService.ensurePermission();
    if (!mounted) return;

    setState(() => _gpsStatus = status);

    if (status != LocationAccessStatus.granted) {
      setState(() => _isAcquiringGps = false);
      return;
    }

    await _gpsSubscription?.cancel();
    _gpsSubscription = widget.locationService.positionStream().listen(
      (gps) {
        if (!mounted) return;
        setState(() {
          _latestGps = gps;
          _isAcquiringGps = false;
        });
      },
      onError: (_) {
        if (!mounted) return;
        setState(() => _isAcquiringGps = false);
      },
    );

    final initial = await widget.locationService.getCurrentLocation();
    if (!mounted) return;
    setState(() {
      if (initial.hasLocation) _latestGps = initial.gps;
      _gpsStatus = initial.status;
      _isAcquiringGps = false;
    });
  }

  Future<void> _handleGpsPillTap() async {
    if (kIsWeb &&
        (_gpsStatus == LocationAccessStatus.serviceDisabled ||
            _gpsStatus == LocationAccessStatus.deniedForever)) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Habilita el permiso de ubicación en la barra de direcciones del navegador y toca de nuevo.',
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );
      await _initGpsTracking();
      return;
    }

    if (_gpsStatus == LocationAccessStatus.serviceDisabled) {
      await widget.locationService.openLocationSettings();
      return;
    }
    if (_gpsStatus == LocationAccessStatus.deniedForever) {
      await widget.locationService.openAppSettings();
      return;
    }
    await _initGpsTracking();
  }

  void _addArObject(ArObjectType type) {
    final offset = _exhibitionMode ? 0.05 : (_arObjects.length % 4) * 0.05;
    final id = 'ar_${_objectCounter++}';
    final placed = PlacedArObject(
      instanceId: id,
      type: type,
      normalizedX: (0.5 + offset - 0.05).clamp(0.2, 0.8),
      normalizedY: (0.5 + offset - 0.05).clamp(0.2, 0.8),
      scale: type.defaultScale,
    );
    setState(() {
      _arObjects = _exhibitionMode ? [placed] : [..._arObjects, placed];
      _selectedObjectId = id;
    });
  }

  void _updateArObject(PlacedArObject updated) {
    setState(() {
      _arObjects = _arObjects
          .map((item) => item.instanceId == updated.instanceId ? updated : item)
          .toList();
    });
  }

  void _removeSelectedObject() {
    if (_selectedObjectId == null) return;
    setState(() {
      _arObjects = _arObjects
          .where((o) => o.instanceId != _selectedObjectId)
          .toList();
      _selectedObjectId = _arObjects.isNotEmpty
          ? _arObjects.last.instanceId
          : null;
    });
  }

  Future<void> _editSelectedLabel() async {
    final target = _selectedObject;
    if (target == null) return;
    final ctrl = TextEditingController(text: target.customLabel ?? '');
    final result = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('Etiqueta para ${target.type.label}'),
        content: TextField(
          controller: ctrl,
          maxLength: 28,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Ej. Mirador / Proyecto AR',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(ctrl.text.trim()),
            child: const Text('Aplicar'),
          ),
        ],
      ),
    );
    ctrl.dispose();

    if (result != null && mounted) {
      _updateArObject(target.copyWith(customLabel: result));
    }
  }

  Future<void> _switchCamera() async {
    if (_cameras.length < 2 || _isCapturing) return;
    setState(() {
      _selectedCameraIndex = (_selectedCameraIndex + 1) % _cameras.length;
      _isInitializingCamera = true;
    });
    await _startCameraController(_cameras[_selectedCameraIndex]);
  }

  Future<void> _capturePhoto() async {
    final controller = _controller;
    if (controller == null || !controller.value.isInitialized || _isCapturing) {
      return;
    }

    setState(() => _isCapturing = true);
    try {
      final capturedAt = DateTime.now();
      final phaseSnapshot = _animController.value;
      final orientationSnapshot = _orientation;
      final objectsSnapshot = List<PlacedArObject>.from(_arObjects);

      final xFile = await controller.takePicture();
      final bytes = await xFile.readAsBytes();

      var gps = _latestGps;
      if (gps == null && _gpsStatus == LocationAccessStatus.granted) {
        final quickFix = await widget.locationService.getCurrentLocation();
        gps = quickFix.gps;
      }

      if (!mounted) return;
      await _openEditor(
        bytes: bytes,
        objects: objectsSnapshot,
        orientation: orientationSnapshot,
        phase: phaseSnapshot,
        gps: gps,
        capturedAt: capturedAt,
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('No se pudo tomar la foto: $error'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    } finally {
      if (mounted) setState(() => _isCapturing = false);
    }
  }

  Future<void> _pickFromGallery() async {
    try {
      final picked = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 96,
      );
      if (picked == null) return;

      final bytes = await picked.readAsBytes();
      var gps = _latestGps;
      if (gps == null) {
        final fix = await widget.locationService.getCurrentLocation();
        gps = fix.gps;
      }

      if (!mounted) return;
      await _openEditor(
        bytes: bytes,
        objects: List<PlacedArObject>.from(_arObjects),
        orientation: _orientation,
        phase: _animController.value,
        gps: gps,
        capturedAt: DateTime.now(),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('No se pudo importar la imagen: $error'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Future<void> _openEditor({
    required Uint8List bytes,
    required List<PlacedArObject> objects,
    required ArOrientation orientation,
    required double phase,
    required GpsMetadata? gps,
    required DateTime capturedAt,
  }) async {
    final saved = await Navigator.of(context).push<SavedPhoto>(
      MaterialPageRoute(
        builder: (_) => ArPhotoEditorScreen(
          sourceBytes: bytes,
          initialObjects: objects,
          initialOrientation: orientation,
          initialAnimationPhase: phase,
          initialGps: gps,
          capturedAt: capturedAt,
          locationService: widget.locationService,
          overlayRenderer: widget.overlayRenderer,
          processorService: widget.processorService,
          storageService: widget.storageService,
        ),
      ),
    );

    if (saved != null && mounted) {
      widget.onPhotoSaved(saved);
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;
    final hasCamera =
        !_exhibitionMode &&
        controller != null &&
        controller.value.isInitialized;
    final selected = _selectedObject;

    return Scaffold(
      backgroundColor: const Color(0xFF141412),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: SizedBox(
                height: constraints.maxHeight < 620
                    ? 620
                    : constraints.maxHeight,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      child: Row(
                        children: [
                          _HudToggleButton(
                            icon: Icons.screen_rotation_outlined,
                            tooltip: 'Activar o pausar sensores',
                            active: _sensorsEnabled,
                            onPressed: () {
                              setState(
                                () => _sensorsEnabled = !_sensorsEnabled,
                              );
                              _initSensors();
                            },
                          ),
                          if (!_exhibitionMode) ...[
                            _HudToggleButton(
                              icon: Icons.grid_4x4,
                              tooltip: 'Cuadrícula AR',
                              active: _showPlaneGrid,
                              onPressed: () => setState(
                                () => _showPlaneGrid = !_showPlaneGrid,
                              ),
                            ),
                            _HudToggleButton(
                              icon: Icons.cameraswitch_outlined,
                              tooltip: 'Cambiar cámara',
                              active: false,
                              onPressed:
                                  hasCamera &&
                                      !_isInitializingCamera &&
                                      _cameras.length > 1
                                  ? _switchCamera
                                  : null,
                            ),
                          ],
                          Expanded(
                            child: Center(
                              child: GpsStatusPill(
                                gps: _latestGps,
                                isLoading: _isAcquiringGps,
                                status: _gpsStatus,
                                onTap: _handleGpsPillTap,
                              ),
                            ),
                          ),
                          if (!_exhibitionMode)
                            _HudToggleButton(
                              icon: Icons.museum_outlined,
                              tooltip: 'Volver a exposición',
                              active: false,
                              onPressed: _isInitializingCamera || _isCapturing
                                  ? null
                                  : _toggleExperience,
                            ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: ClipRect(
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            if (_exhibitionMode)
                              Container(
                                decoration: const BoxDecoration(
                                  gradient: RadialGradient(
                                    center: Alignment(0, -0.3),
                                    radius: 0.85,
                                    colors: [
                                      Color(0xFF393226),
                                      Color(0xFF141412),
                                    ],
                                  ),
                                ),
                              )
                            else if (hasCamera)
                              Center(child: CameraPreview(controller))
                            else if (_isInitializingCamera)
                              const Center(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    CircularProgressIndicator(),
                                    SizedBox(height: 12),
                                    Text(
                                      'Iniciando cámara AR...',
                                      style: TextStyle(color: Colors.white70),
                                    ),
                                  ],
                                ),
                              )
                            else
                              const ColoredBox(color: Color(0xFF141412)),

                            Positioned.fill(
                              child: AnimatedBuilder(
                                animation: _animController,
                                builder: (context, _) {
                                  return ArInteractiveStage(
                                    objects: _arObjects,
                                    orientation: _orientation,
                                    animationPhase: _animController.value,
                                    selectedInstanceId: _selectedObjectId,
                                    onSelect: (id) =>
                                        setState(() => _selectedObjectId = id),
                                    onUpdateObject: _updateArObject,
                                    gps: _latestGps,
                                    showPlaneGrid: _showPlaneGrid,
                                    applyParallax: _sensorsEnabled,
                                    exhibitionMode: _exhibitionMode,
                                    autoRotate: _autoRotate,
                                    resetVersion: _resetVersion,
                                  );
                                },
                              ),
                            ),

                            if (!_exhibitionMode &&
                                !hasCamera &&
                                !_isInitializingCamera)
                              Align(
                                alignment: Alignment.topCenter,
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      _cameraError ?? 'Cámara no disponible',
                                      textAlign: TextAlign.center,
                                    ),
                                    TextButton(
                                      onPressed: _initCamera,
                                      child: const Text('Reintentar cámara'),
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                    if (_exhibitionMode)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 3),
                        child: Text(
                          'Desliza para girar · Pellizca para ampliar',
                          style: TextStyle(
                            fontSize: 10,
                            color: Color(0xFFAAA397),
                          ),
                        ),
                      ),
                    if (selected != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: ArObjectControlsBar(
                          selected: selected,
                          exhibitionMode: _exhibitionMode,
                          autoRotate: _autoRotate,
                          onToggleAutoRotate: _toggleAutoRotate,
                          onReset: _resetSelectedModel,
                          onShowInfo:
                              _catalog.getPieceByModelId(selected.type.id) !=
                                  null
                              ? _showSelectedInfo
                              : null,
                          onScaleDown: () => _updateArObject(
                            selected.copyWith(
                              scale: (selected.scale - 0.15).clamp(0.35, 2.8),
                            ),
                          ),
                          onScaleUp: () => _updateArObject(
                            selected.copyWith(
                              scale: (selected.scale + 0.15).clamp(0.35, 2.8),
                            ),
                          ),
                          onRotateLeft: () => _updateArObject(
                            selected.copyWith(
                              rotationZ: selected.rotationZ - 0.2,
                            ),
                          ),
                          onRotateRight: () => _updateArObject(
                            selected.copyWith(
                              rotationZ: selected.rotationZ + 0.2,
                            ),
                          ),
                          onEditLabel:
                              (selected.type == ArObjectType.gpsPin ||
                                  selected.type == ArObjectType.hudCard)
                              ? _editSelectedLabel
                              : null,
                          onRemoveSelected: _removeSelectedObject,
                          onClearAll: () => setState(() {
                            _arObjects = [];
                            _selectedObjectId = null;
                          }),
                        ),
                      ),
                    ArCatalogBar(
                      onAddObject: _addArObject,
                      activeTypes: _arObjects.map((o) => o.type).toSet(),
                    ),
                    const SizedBox(height: 4),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 28),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _HudToggleButton(
                            icon: Icons.add_photo_alternate_outlined,
                            tooltip: 'Importar foto y sobreponer AR',
                            active: false,
                            size: 40,
                            onPressed: _pickFromGallery,
                          ),
                          if (_exhibitionMode)
                            TextButton.icon(
                              onPressed: _toggleExperience,
                              icon: const Icon(Icons.camera_alt_outlined),
                              label: const Text('Abrir cámara'),
                            )
                          else
                            GestureDetector(
                              onTap: hasCamera && !_isCapturing
                                  ? _capturePhoto
                                  : null,
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 140),
                                width: 52,
                                height: 52,
                                padding: const EdgeInsets.all(5),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: hasCamera
                                        ? const Color(0xFFB49A70)
                                        : Colors.white30,
                                    width: 4,
                                  ),
                                ),
                                child: Container(
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: _isCapturing
                                        ? Colors.white54
                                        : (hasCamera
                                              ? Colors.white
                                              : Colors.white24),
                                  ),
                                  child: _isCapturing
                                      ? const Padding(
                                          padding: EdgeInsets.all(18),
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2.5,
                                            color: Colors.black,
                                          ),
                                        )
                                      : null,
                                ),
                              ),
                            ),
                          GestureDetector(
                            onTap: widget.onOpenGallery,
                            child: Container(
                              width: 40,
                              height: 40,
                              clipBehavior: Clip.antiAlias,
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.6),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: const Color(0xFFB49A70)
                                      .withValues(alpha: 0.5),
                                  width: 1.5,
                                ),
                              ),
                              child: widget.latestPhoto != null
                                  ? widget.storageService.buildPhotoImage(
                                      widget.latestPhoto!,
                                      fit: BoxFit.cover,
                                    )
                                  : const Icon(
                                      Icons.photo_library_outlined,
                                      color: Colors.white,
                                      size: 22,
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _HudToggleButton extends StatelessWidget {
  const _HudToggleButton({
    required this.icon,
    required this.tooltip,
    required this.active,
    required this.onPressed,
    this.size = 40,
  });

  final IconData icon;
  final String tooltip;
  final bool active;
  final VoidCallback? onPressed;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: active
            ? const Color(0xFFB49A70).withValues(alpha: 0.24)
            : Colors.black.withValues(alpha: 0.58),
        shape: CircleBorder(
          side: BorderSide(
            color: active
                ? const Color(0xFFB49A70)
                : Colors.white.withValues(alpha: 0.18),
          ),
        ),
        child: InkWell(
          onTap: onPressed,
          customBorder: const CircleBorder(),
          child: SizedBox(
            width: size,
            height: size,
            child: Icon(
              icon,
              size: 20,
              color: onPressed == null
                  ? Colors.white30
                  : (active ? const Color(0xFFB49A70) : Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}
