import '../museum_theme.dart';

import 'package:material_ui/material_ui.dart';

import '../models/ar_object.dart';
import '../models/saved_photo.dart';
import '../services/ar_overlay_renderer.dart';
import '../services/ar_sensor_service.dart';
import '../services/location_service.dart';
import '../services/photo_processor_service.dart';
import '../services/photo_storage_service.dart';
import 'ar_camera_screen.dart';
import 'gallery_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    this.initialObjectType,
    this.locationService = const LocationService(),
    this.sensorService = const ArSensorService(),
    this.overlayRenderer = const ArOverlayRenderer(),
    this.processorService = const PhotoProcessorService(),
    this.storageService = const PhotoStorageService(),
  });

  final ArObjectType? initialObjectType;
  final LocationService locationService;
  final ArSensorService sensorService;
  final ArOverlayRenderer overlayRenderer;
  final PhotoProcessorService processorService;
  final PhotoStorageService storageService;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  List<SavedPhoto> _photos = const [];
  bool _isLoadingGallery = true;

  static const Color gold = Museum.aqua;
  static const Color ivory = Museum.paper;
  static const Color background = Museum.ink;

  @override
  void initState() {
    super.initState();
    _loadPhotos();
  }

  Future<void> _loadPhotos() async {
    setState(() => _isLoadingGallery = true);

    try {
      final loaded = await widget.storageService.loadSavedPhotos();

      if (!mounted) return;

      setState(() {
        _photos = loaded;
        _isLoadingGallery = false;
      });
    } catch (_) {
      if (!mounted) return;

      setState(() => _isLoadingGallery = false);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudo cargar la galería.')),
      );
    }
  }

  void _handlePhotoSaved(SavedPhoto saved) {
    setState(() {
      _photos = [saved, ..._photos];
    });
  }

  Future<void> _handleDeletePhoto(SavedPhoto photo) async {
    try {
      await widget.storageService.deletePhoto(photo);

      if (!mounted) return;

      setState(() {
        _photos = _photos.where((item) => item.id != photo.id).toList();
      });
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudo eliminar la fotografía.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Museum.dark,
      child: Scaffold(
        backgroundColor: background,
        appBar: AppBar(
          toolbarHeight: 42,
          backgroundColor: background,
          foregroundColor: ivory,
          title: Text(
            _selectedIndex == 0 ? 'SALA INTERACTIVA' : 'MI COLECCIÓN',
            style: const TextStyle(
              fontFamily: Museum.titleFont,
              fontSize: 14,
              letterSpacing: 2,
              color: gold,
            ),
          ),
          centerTitle: true,
        ),
        body: IndexedStack(
          index: _selectedIndex,
          children: [
            ArCameraScreen(
              initialObjectType: widget.initialObjectType,
              locationService: widget.locationService,
              sensorService: widget.sensorService,
              overlayRenderer: widget.overlayRenderer,
              processorService: widget.processorService,
              storageService: widget.storageService,
              latestPhoto: _photos.isNotEmpty ? _photos.first : null,
              onPhotoSaved: _handlePhotoSaved,
              onOpenGallery: () => setState(() => _selectedIndex = 1),
            ),
            GalleryScreen(
              photos: _photos,
              isLoading: _isLoadingGallery,
              storageService: widget.storageService,
              onRefresh: _loadPhotos,
              onDeletePhoto: _handleDeletePhoto,
              onGoToCamera: () => setState(() => _selectedIndex = 0),
            ),
          ],
        ),
        bottomNavigationBar: NavigationBar(
          height: 64,
          backgroundColor: background,
          indicatorColor: gold.withValues(alpha: 0.25),
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) {
            setState(() => _selectedIndex = index);

            if (index == 1) {
              _loadPhotos();
            }
          },
          destinations: [
            const NavigationDestination(
              icon: Icon(Icons.view_in_ar_outlined, color: ivory),
              selectedIcon: Icon(Icons.view_in_ar, color: gold),
              label: 'Explorar AR',
            ),
            NavigationDestination(
              icon: Badge(
                isLabelVisible: _photos.isNotEmpty,
                label: Text('${_photos.length}'),
                child: const Icon(Icons.photo_library_outlined, color: ivory),
              ),
              selectedIcon: Badge(
                isLabelVisible: _photos.isNotEmpty,
                label: Text('${_photos.length}'),
                child: const Icon(Icons.photo_library, color: gold),
              ),
              label: 'Mi colección',
            ),
          ],
        ),
      ),
    );
  }
}
