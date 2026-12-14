import '../museum_theme.dart';

import 'package:material_ui/material_ui.dart';

import '../models/museum_piece.dart';
import '../services/museum_catalog_service.dart';
import '../services/museum_experience_service.dart';
import 'museum_detail_screen.dart';

class MuseumCatalogScreen extends StatefulWidget {
  const MuseumCatalogScreen({super.key, this.initialCulture});
  final String? initialCulture;

  @override
  State<MuseumCatalogScreen> createState() => _MuseumCatalogScreenState();
}

class _MuseumCatalogScreenState extends State<MuseumCatalogScreen> {
  final MuseumCatalogService _service = MuseumCatalogService();

  final MuseumExperienceService _experience = MuseumExperienceService();

  final TextEditingController _searchController = TextEditingController();

  String _query = '';
  late String? _selectedCulture = widget.initialCulture;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pieces = _service.searchPieces(_query, culture: _selectedCulture);

    return Scaffold(
      backgroundColor: Museum.ink,
      appBar: AppBar(
        backgroundColor: Museum.ink,
        foregroundColor: Museum.paper,
        centerTitle: true,
        title: const Text(
          'COLECCIONES',
          style: TextStyle(
            fontFamily: Museum.titleFont,
            fontSize: 13,
            letterSpacing: 4,
            color: Museum.emerald,
          ),
        ),
      ),
      body: SafeArea(
        child: CustomScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.fromLTRB(24, 8, 24, 16),
                    child: Text('Nuestro legado', style: Museum.title),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: TextField(
                      controller: _searchController,
                      style: const TextStyle(color: Museum.paper),
                      onChanged: (value) {
                        setState(() => _query = value);
                      },
                      decoration: InputDecoration(
                        hintText: 'Buscar en la colección',
                        hintStyle: const TextStyle(
                          color: Museum.muted,
                          fontSize: 14,
                        ),
                        prefixIcon: const Icon(
                          Icons.search,
                          color: Museum.emerald,
                        ),
                        suffixIcon: _query.isNotEmpty
                            ? IconButton(
                                icon: const Icon(
                                  Icons.close,
                                  color: Museum.emerald,
                                ),
                                onPressed: () {
                                  _searchController.clear();
                                  setState(() => _query = '');
                                },
                              )
                            : null,
                        filled: true,
                        fillColor: Museum.ocean,
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                            color: Color(0xFF51452B),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: Museum.emerald),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Filtros culturales.
                  SizedBox(
                    height: 56,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      children: [
                        _cultureChip('Todas', null),
                        ..._service.getCultures().map(
                          (culture) => _cultureChip(culture, culture),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Wrap(
                      spacing: 12,
                      alignment: WrapAlignment.spaceBetween,
                      children: [
                        Text(
                          '${pieces.length} piezas culturales',
                          style: const TextStyle(
                            fontFamily: Museum.titleFont,
                            color: Museum.emerald,
                            fontSize: 12,
                          ),
                        ),
                        const Text(
                          'PATRIMONIO ECUATORIANO',
                          style: TextStyle(
                            fontFamily: Museum.titleFont,
                            color: Museum.muted,
                            fontSize: 8,
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),
                ],
              ),
            ),
            if (pieces.isEmpty)
              SliverToBoxAdapter(child: _buildEmptyState())
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                sliver: SliverGrid.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount:
                        (MediaQuery.sizeOf(context).width /
                                (155 *
                                    MediaQuery.textScalerOf(context).scale(1)))
                            .floor()
                            .clamp(1, 5),
                    mainAxisExtent:
                        190 + MediaQuery.textScalerOf(context).scale(120),
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 16,
                  ),
                  itemCount: pieces.length,
                  itemBuilder: (context, i) => TweenAnimationBuilder<double>(
                    key: ValueKey('$_selectedCulture/$_query/${pieces[i].id}'),
                    tween: Tween(begin: 0, end: 1),
                    duration: Museum.motion(context),
                    builder: (_, v, child) => Opacity(opacity: v, child: child),
                    child: _buildPieceCard(pieces[i]),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildPieceCard(MuseumPiece piece) {
    final hasModel = _experience.canExploreInAr(piece);

    return Material(
      color: Museum.ocean,
      borderRadius: BorderRadius.circular(8),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => MuseumDetailScreen(piece: piece)),
          );
        },
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Museum.emerald.withValues(alpha: 0.22)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: Museum.room,
                  padding: const EdgeInsets.all(6),
                  child: Hero(
                    tag: 'museum-image-${piece.id}',
                    child: Image.asset(
                      piece.image,
                      fit: BoxFit.contain,
                      errorBuilder: (_, _, _) =>
                          const Icon(Icons.museum, color: Museum.gold),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            piece.culture.toUpperCase(),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Museum.caption.copyWith(
                              letterSpacing: .6,
                              color: Museum.culture(piece.culture),
                            ),
                          ),
                        ),
                        if (hasModel)
                          const Tooltip(
                            message: 'Modelo 3D',
                            child: Icon(
                              Icons.view_in_ar,
                              size: 20,
                              color: Museum.emerald,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 7),
                    Text(
                      piece.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: Museum.titleFont,
                        color: Museum.paper,
                        fontSize: 19,
                        height: 1.15,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      piece.period,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Museum.muted, fontSize: 10),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _cultureChip(String label, String? culture) {
    final selected = _selectedCulture == culture;

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        avatar: culture == null
            ? null
            : Icon(
                Icons.circle,
                size: 10,
                color: selected ? Museum.ocean : Museum.culture(culture),
              ),
        label: Text(label),
        selected: selected,
        showCheckmark: false,
        selectedColor: Museum.culture(culture),
        backgroundColor: Museum.ocean,
        labelStyle: TextStyle(
          color: selected ? Museum.ink : Museum.paper,
          fontSize: 12,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
        onSelected: (_) {
          setState(() => _selectedCulture = culture);
        },
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.search_off, color: Museum.emerald, size: 50),
            const SizedBox(height: 16),
            const Text(
              'No se encontraron piezas',
              style: TextStyle(
                fontFamily: Museum.titleFont,
                color: Museum.paper,
                fontSize: 19,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Intenta buscar otro nombre o selecciona una cultura diferente.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Museum.muted),
            ),
            const SizedBox(height: 18),
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                foregroundColor: Museum.emerald,
                side: const BorderSide(color: Museum.emerald),
              ),
              onPressed: () {
                _searchController.clear();

                setState(() {
                  _query = '';
                  _selectedCulture = null;
                });
              },
              child: const Text('Ver toda la colección'),
            ),
          ],
        ),
      ),
    );
  }
}
