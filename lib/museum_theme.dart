import 'package:material_ui/material_ui.dart';

abstract final class Museum {
  static const emerald = Color(0xff124E45),
      jade = Color(0xff239B83),
      aqua = Color(0xff39C6B4),
      clay = Color(0xffC76B49),
      gold = Color(0xffD9AA52),
      paper = Color(0xffF8F3E9),
      ocean = Color(0xff163D4A),
      ink = Color(0xff172522),
      muted = Color(0xff50635E),
      mist = Color(0xffE1EEE7);
  static const title = TextStyle(
    fontFamily: 'serif',
    height: 1.08,
    fontSize: 34,
    color: ink,
  );
  static const caption = TextStyle(
    fontSize: 11,
    letterSpacing: 1.6,
    fontWeight: FontWeight.w700,
    color: emerald,
  );
  static const room = BoxDecoration(
    gradient: RadialGradient(
      center: Alignment(0, -.25),
      radius: .88,
      colors: [Color(0xff49766D), ocean, ink],
    ),
  );

  static final theme = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: emerald,
      primary: emerald,
      surface: paper,
    ),
    scaffoldBackgroundColor: paper,
    appBarTheme: const AppBarTheme(
      centerTitle: true,
      backgroundColor: paper,
      foregroundColor: ink,
      scrolledUnderElevation: 0,
    ),
  );
  static final dark = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: jade,
      brightness: Brightness.dark,
      primary: aqua,
      surface: ink,
    ),
    scaffoldBackgroundColor: ink,
  );
  static Duration motion(BuildContext context, [int ms = 240]) =>
      MediaQuery.disableAnimationsOf(context)
      ? Duration.zero
      : Duration(milliseconds: ms);
  static Color culture(String? name) => switch (name) {
    'Valdivia' => const Color(0xff98452E),
    'La Tolita' => const Color(0xff805609),
    'Chorrera' => ocean,
    'Jama-Coaque' => const Color(0xff685078),
    'Manteña' => const Color(0xff126958),
    _ => emerald,
  };
}
