import 'package:material_ui/material_ui.dart';

abstract final class Museum {
  static const gold = Color(0xffFFD043),
      emerald = gold,
      jade = Color(0xffFFB321),
      aqua = Color(0xffFFA269),
      clay = Color(0xffECA337),
      paper = Color(0xffFFF6DF),
      ocean = Color(0xff1B1512),
      ink = Color(0xff080808),
      muted = Color(0xffC6BFAF),
      mist = Color(0xff422314);
  static const titleFont = 'Yeseva';
  static const title = TextStyle(
    fontFamily: titleFont,
    height: 1.08,
    fontSize: 34,
    color: paper,
  );
  static const caption = TextStyle(
    fontFamily: titleFont,
    fontSize: 11,
    letterSpacing: 1.6,
    fontWeight: FontWeight.w700,
    color: emerald,
  );
  static const room = BoxDecoration(
    gradient: RadialGradient(
      center: Alignment(0, -.25),
      radius: .88,
      colors: [Color(0xff703818), ocean, ink],
    ),
  );

  static final theme = ThemeData(
    textTheme: const TextTheme(
      titleLarge: TextStyle(fontFamily: titleFont),
      titleMedium: TextStyle(fontFamily: titleFont),
      titleSmall: TextStyle(fontFamily: titleFont),
      headlineLarge: TextStyle(fontFamily: titleFont),
      headlineMedium: TextStyle(fontFamily: titleFont),
      headlineSmall: TextStyle(fontFamily: titleFont),
    ),
    colorScheme: ColorScheme.fromSeed(
      seedColor: gold,
      brightness: Brightness.dark,
      onPrimary: ink,
      primary: emerald,
      surface: ocean,
    ),
    scaffoldBackgroundColor: ink,
    appBarTheme: const AppBarTheme(
      centerTitle: true,
      backgroundColor: ink,
      foregroundColor: paper,
      scrolledUnderElevation: 0,
    ),
  );
  static final dark = theme;
  static Duration motion(BuildContext context, [int ms = 240]) =>
      MediaQuery.disableAnimationsOf(context)
      ? Duration.zero
      : Duration(milliseconds: ms);
  static Color culture(String? name) => switch (name) {
    'Valdivia' => const Color(0xffFFB950),
    'La Tolita' => const Color(0xffFFDC60),
    'Chorrera' => aqua,
    'Jama-Coaque' => const Color(0xffFFE6AA),
    'Manteña' => const Color(0xffF4BD64),
    _ => emerald,
  };
}

