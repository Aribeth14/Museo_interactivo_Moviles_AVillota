
import 'package:material_ui/material_ui.dart';

import '../services/museum_catalog_service.dart';

class MuseumCatalogScreen extends StatefulWidget {
  const MuseumCatalogScreen({super.key});

  @override
  State<MuseumCatalogScreen> createState() =>
      _MuseumCatalogScreenState();
}

class _MuseumCatalogScreenState
    extends State<MuseumCatalogScreen> {
  final MuseumCatalogService _service =
      MuseumCatalogService();

  String _query = '';
  String? _selectedCulture;

  static const Color gold = Color(0xFFB49A70);
  static const Color ivory = Color(0xFFEDE7DC);

  @override
  Widget build(BuildContext context) {
    final pieces = _service.searchPieces(
      _query,
      culture: _selectedCulture,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'COLECCIONES',
          style: TextStyle(
            fontSize: 13,
            letterSpacing: 4,
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(24, 12, 24, 8),
            child: Text(
              'Nuestro legado',
              style: TextStyle(
                fontFamily: 'serif',
                fontSize: 36,
                color: ivory,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
            ),
            child: Text(
              '${pieces.length} piezas culturales',
              style: const TextStyle(color: gold),
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
            ),
            child: TextField(
              onChanged: (value) {
                setState(() => _query = value);
              },
              decoration: const InputDecoration(
                hintText: 'Buscar en la colección',
                prefixIcon: Icon(Icons.search, color: gold),
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: Color(0xFF504B42),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
              ),
              children: [
                _cultureChip('Todas', null),
                ..._service.getCultures().map(
                  (culture) => _cultureChip(
                    culture,
                    culture,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: pieces.isEmpty
                ? const Center(
                    child: Text(
                      'No se encontraron piezas.',
                      style: TextStyle(color: ivory),
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.all(24),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 24,
                      childAspectRatio: 0.58,
                    ),
                    itemCount: pieces.length,
                    itemBuilder: (context, index) {
                      final piece = pieces[index];

                      return Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: SizedBox(
                              width: double.infinity,
                              child: Image.asset(
                                piece.image,
                                fit: BoxFit.cover,
                                errorBuilder:
                                    (_, error, stack) {
                                  return const ColoredBox(
                                    color: Color(0xFF292721),
                                    child: Center(
                                      child: Icon(
                                        Icons.account_balance,
                                        color: gold,
                                        size: 48,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            piece.culture.toUpperCase(),
                            style: const TextStyle(
                              color: gold,
                              fontSize: 10,
                              letterSpacing: 2,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            piece.name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontFamily: 'serif',
                              color: ivory,
                              fontSize: 20,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            piece.period,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Color(0xFFAAA397),
                              fontSize: 11,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
          ),
        ],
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
        backgroundColor: const Color(0xFF242420),
        labelStyle: TextStyle(
          color: selected ? Colors.black : ivory,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
        ),
        onSelected: (_) {
          setState(() => _selectedCulture = culture);
        },
      ),
    );
  }
}
