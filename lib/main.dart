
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
      themeMode: ThemeMode.dark,
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF141412),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB49A70),
          brightness: Brightness.dark,
          surface: const Color(0xFF141412),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF141412),
          foregroundColor: Color(0xFFEDE7DC),
          elevation: 0,
          centerTitle: true,
        ),
      ),
      home: const MuseumHomeScreen(),
    );
  }
}

