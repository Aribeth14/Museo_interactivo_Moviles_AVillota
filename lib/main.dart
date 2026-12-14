import 'museum_theme.dart';

import 'package:material_ui/material_ui.dart';

import 'screens/museum_home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const FotosArApp());
}

class FotosArApp extends StatelessWidget {
  const FotosArApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Museo Ancestral',
      debugShowCheckedModeBanner: false,
      theme: Museum.theme,
      home: const MuseumHomeScreen(),
    );
  }
}
