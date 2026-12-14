import 'package:material_ui/material_ui.dart';

import '../models/museum_piece.dart';
import '../services/museum_catalog_service.dart';
import '../services/museum_experience_service.dart';
import 'museum_detail_screen.dart';

class MuseumCatalogScreen extends StatefulWidget {
  const MuseumCatalogScreen({super.key});

  @override
  State<MuseumCatalogScreen> createState() => _MuseumCatalogScreenState();
}

class _MuseumCatalogScreenState extends State<MuseumCatalogScreen> {
  final MuseumCatalogService _service = MuseumCatalogService();

  final MuseumExperienceService _experience = MuseumExperienceService();

  final TextEditingController _searchController = TextEditingController();

  String _query = '';
  String? _selectedCulture;

  static const Color background = Color(0xFF141412);
  static const Color surface = Color(0xFF242420);
  static const Color gold = Color(0xFFB49A70);
  static const Color ivory = Color(0xFFEDE7DC);
  static const Color muted = Color(0xFFAAA397);

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pieces = _service.searchPieces(_query, culture: _selectedCulture);

    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        foregroundColor: ivory,
        centerTitle: true,
        title: const Text(
          'COLECCIONES',
          style: TextStyle(fontSize: 13, letterSpacing: 4, color: gold),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(24, 16, 24, 8),
            child: Text(
              'Nuestro legado',
              style: TextStyle(fontFamily: 'serif', fontSize: 36, color: ivory),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              'Explora la memoria de nuestras culturas ancestrales.',
              style: TextStyle(color: muted, fontSize: 13, height: 1.5),
            ),
          ),
          const SizedBox(height: 20),

          // Buscador.
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: TextField(
              controller: _searchController,
              style: const TextStyle(color: ivory),
              onChanged: (value) {
                setState(() => _query = value);
              },
              decoration: InputDecoration(
                hintText: 'Buscar en la colección',
                hintStyle: const TextStyle(color: muted, fontSize: 14),
                prefixIcon: const Icon(Icons.search, color: gold),
                suffixIcon: _query.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.close, color: gold),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _query = '');
                        },
                      )
                    : null,
                filled: true,
                fillColor: surface,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Color(0xFF504B42)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: gold),
                ),
              ),
            ),
          ),

          const SizedBox(height: 18),

          // Filtros culturales.
          SizedBox(
            height: 46,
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
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${pieces.length} piezas culturales',
                  style: const TextStyle(color: gold, fontSize: 12),
                ),
                const Text(
                  'PATRIMONIO ECUATORIANO',
                  style: TextStyle(color: muted, fontSize: 8, letterSpacing: 1),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // Colección.
          Expanded(
            child: pieces.isEmpty
                ? _buildEmptyState()
                : GridView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                    gridDelegate:
                        const SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 260,
                          crossAxisSpacing: 14,
                          mainAxisSpacing: 18,
                          childAspectRatio: 0.65,
                        ),
                    itemCount: pieces.length,
                    itemBuilder: (context, index) {
                      return _buildPieceCard(pieces[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildPieceCard(MuseumPiece piece) {
    final hasModel = _experience.canExploreInAr(piece);

    return Material(
      color: surface,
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
            border: Border.all(color: gold.withValues(alpha: 0.22)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      color: const Color(0xFF1B1B18),
                      child: Image.asset(
                        piece.image,
                        fit: BoxFit.contain,
                        errorBuilder: (_, error, stack) {
                          return const Center(
                            child: Icon(
                              Icons.account_balance,
                              color: gold,
                              size: 48,
                            ),
                          );
                        },
                      ),
                    ),

                    if (hasModel)
                      Positioned(
                        top: 8,
                        right: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: gold,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.view_in_ar,
                                size: 13,
                                color: background,
                              ),
                              SizedBox(width: 4),
                              Text(
                                '3D',
                                style: TextStyle(
                                  color: background,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      piece.culture.toUpperCase(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: gold,
                        fontSize: 9,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Text(
                      piece.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: 'serif',
                        color: ivory,
                        fontSize: 19,
                        height: 1.15,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      piece.period,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: muted, fontSize: 10),
                    ),
                    const SizedBox(height: 10),
                    Divider(height: 1, color: gold.withValues(alpha: 0.25)),
                    const SizedBox(height: 10),
                    const Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Conocer pieza',
                            style: TextStyle(color: gold, fontSize: 11),
                          ),
                        ),
                        Icon(Icons.arrow_forward, color: gold, size: 15),
                      ],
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
        label: Text(label),
        selected: selected,
        showCheckmark: false,
        selectedColor: gold,
        backgroundColor: surface,
        labelStyle: TextStyle(
          color: selected ? background : ivory,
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
            const Icon(Icons.search_off, color: gold, size: 50),
            const SizedBox(height: 16),
            const Text(
              'No se encontraron piezas',
              style: TextStyle(color: ivory, fontSize: 19),
            ),
            const SizedBox(height: 10),
            const Text(
              'Intenta buscar otro nombre o selecciona una cultura diferente.',
              textAlign: TextAlign.center,
              style: TextStyle(color: muted),
            ),
            const SizedBox(height: 18),
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                foregroundColor: gold,
                side: const BorderSide(color: gold),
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
