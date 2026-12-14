import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'ar_3d_math.dart';
import '../models/ar_object.dart';

class _MuseumFace {
  const _MuseumFace(this.vertices, this.color);

  final List<Vec3> vertices;
  final Color color;
}

class MuseumMeshes {
  // Materiales de las piezas culturales.
  static const Color ceramic = Color(0xFFB88A65);
  static const Color terracotta = Color(0xFFAD6946);
  static const Color stone = Color(0xFF928B7F);
  static const Color gold = Color(0xFFD4AF37);
  static const Color darkGold = Color(0xFF96701E);
  static const Color darkClay = Color(0xFF795038);
  static const Color lightClay = Color(0xFFD3A47C);
  static const Color blackClay = Color(0xFF625D54);
  static const Color dark = Color(0xFF352820);

  // Geometrías almacenadas para evitar reconstruirlas
  // en cada fotograma.
  static final _venus = _buildVenus();
  static final _vessel = _buildVessel();
  static final _seat = _buildSeat();
  static final _mask = _buildMask();
  static final _jama = _buildJamaFigure();
  static final _bowl = _buildBowl();
  static final _whistle = _buildWhistle();
  static final _animal = _buildAnimal();
  static final _ornament = _buildOrnament();
  static final _mantenaVessel = _buildMantenaVessel();

  // RENDERIZADO TRIDIMENSIONAL

  static void paint(
    Canvas canvas,
    double size,
    ArObjectType type,
    ArOrientation orientation,
    double phase,
    double alpha,
  ) {
    final List<_MuseumFace> faces;

    switch (type) {
      case ArObjectType.valdiviaVenus:
        faces = _venus;
      case ArObjectType.chorreraVessel:
        faces = _vessel;
      case ArObjectType.mantenaSeat:
        faces = _seat;
      case ArObjectType.tolitaMask:
        faces = _mask;
      case ArObjectType.jamaFigure:
        faces = _jama;
      case ArObjectType.valdiviaBowl:
        faces = _bowl;
      case ArObjectType.chorreraWhistle:
        faces = _whistle;
      case ArObjectType.chorreraAnimal:
        faces = _animal;
      case ArObjectType.tolitaOrnament:
        faces = _ornament;
      case ArObjectType.mantenaVessel:
        faces = _mantenaVessel;
      default:
        return;
    }

    final pitch = 0.15 + orientation.pitch * 0.8;
    final yaw = phase * math.pi * 2 + orientation.yaw;
    final roll = orientation.roll * 0.5;

    final rotated = faces.map((face) {
      return _MuseumFace(
        face.vertices.map((vertex) {
          return Ar3dMath.rotateEuler(
            vertex,
            pitch: pitch,
            yaw: yaw,
            roll: roll,
          );
        }).toList(),
        face.color,
      );
    }).toList();

    double depth(_MuseumFace face) {
      return face.vertices.map((v) => v.z).reduce((a, b) => a + b) /
          face.vertices.length;
    }

    rotated.sort((a, b) => depth(a).compareTo(depth(b)));

    final light = const Vec3(-0.4, -0.7, 1).normalized();

    for (final face in rotated) {
      if (face.vertices.length < 3) continue;

      final cross = (face.vertices[1] - face.vertices[0]).cross(
        face.vertices[2] - face.vertices[0],
      );

      if (cross.length < 0.000001) continue;

      final normal = cross.normalized();

      final shade = (normal.dot(light).abs() * 0.72 + 0.28)
          .clamp(0.0, 1.0)
          .toDouble();

      final points = face.vertices.map((vertex) {
        return Ar3dMath.projectPerspective(
          vertex,
          origin: Offset.zero,
          scale: size * 0.43,
        );
      }).toList();

      final path = Path()..moveTo(points.first.dx, points.first.dy);

      for (final point in points.skip(1)) {
        path.lineTo(point.dx, point.dy);
      }

      path.close();

      final color = Color.lerp(const Color(0xFF30241C), face.color, shade)!;

      final opacity = alpha.clamp(0.0, 1.0).toDouble();

      canvas.drawPath(
        path,
        Paint()
          ..style = PaintingStyle.fill
          ..isAntiAlias = true
          ..color = color.withValues(alpha: opacity),
      );

      canvas.drawPath(
        path,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.35
          ..color = color.withValues(alpha: opacity),
      );
    }
  }

  // GENERADORES DE GEOMETRÍA

  // Construye superficies de revolución.
  static List<_MuseumFace> _lathe(
    List<List<double>> profile,
    Color color, {
    int segments = 24,
    double depthScale = 1.0,
    Vec3 offset = const Vec3(0, 0, 0),
  }) {
    final faces = <_MuseumFace>[];

    Vec3 vertex(int row, int segment) {
      final angle = segment * 2 * math.pi / segments;
      final y = profile[row][0];
      final radius = profile[row][1];

      return Vec3(
            radius * math.cos(angle),
            y,
            radius * math.sin(angle) * depthScale,
          ) +
          offset;
    }

    for (var row = 0; row < profile.length - 1; row++) {
      for (var i = 0; i < segments; i++) {
        final next = (i + 1) % segments;

        faces.add(
          _MuseumFace([
            vertex(row, i),
            vertex(row, next),
            vertex(row + 1, next),
            vertex(row + 1, i),
          ], color),
        );
      }
    }

    return faces;
  }

  // Construye formas ovaladas tridimensionales.
  static List<_MuseumFace> _ellipsoid(
    Vec3 center,
    double rx,
    double ry,
    double rz,
    Color color, {
    int rings = 10,
    int segments = 20,
  }) {
    final faces = <_MuseumFace>[];

    Vec3 vertex(int ring, int segment) {
      final phi = math.pi * ring / rings;
      final theta = 2 * math.pi * segment / segments;

      return Vec3(
        center.x + rx * math.sin(phi) * math.cos(theta),
        center.y - ry * math.cos(phi),
        center.z + rz * math.sin(phi) * math.sin(theta),
      );
    }

    for (var r = 0; r < rings; r++) {
      for (var s = 0; s < segments; s++) {
        final next = (s + 1) % segments;

        if (r == 0) {
          faces.add(
            _MuseumFace([
              vertex(r, s),
              vertex(r + 1, next),
              vertex(r + 1, s),
            ], color),
          );
        } else if (r == rings - 1) {
          faces.add(
            _MuseumFace([
              vertex(r, s),
              vertex(r, next),
              vertex(r + 1, s),
            ], color),
          );
        } else {
          faces.add(
            _MuseumFace([
              vertex(r, s),
              vertex(r, next),
              vertex(r + 1, next),
              vertex(r + 1, s),
            ], color),
          );
        }
      }
    }

    return faces;
  }

  // Construye anillos y adornos circulares.
  static List<_MuseumFace> _torus(
    Vec3 center,
    double radius,
    double thickness,
    Color color, {
    bool vertical = false,
    int segments = 32,
    int sides = 8,
    double arc = 2 * math.pi,
  }) {
    final faces = <_MuseumFace>[];

    Vec3 vertex(int i, int j) {
      final a = arc * i / segments;
      final b = 2 * math.pi * j / sides;

      final radial = radius + thickness * math.cos(b);

      if (vertical) {
        return Vec3(
          center.x + radial * math.cos(a),
          center.y + radial * math.sin(a),
          center.z + thickness * math.sin(b),
        );
      }

      return Vec3(
        center.x + radial * math.cos(a),
        center.y + thickness * math.sin(b),
        center.z + radial * math.sin(a),
      );
    }

    for (var i = 0; i < segments; i++) {
      for (var j = 0; j < sides; j++) {
        final next = (j + 1) % sides;

        faces.add(
          _MuseumFace([
            vertex(i, j),
            vertex(i + 1, j),
            vertex(i + 1, next),
            vertex(i, next),
          ], color),
        );
      }
    }

    return faces;
  }

  // 01. VENUS DE VALDIVIA

  static List<_MuseumFace> _buildVenus() {
    return [
      // Cabeza.
      ..._ellipsoid(const Vec3(0, -0.93, 0), 0.32, 0.35, 0.23, ceramic),

      // Peinado.
      ..._ellipsoid(const Vec3(0, -1.12, -0.04), 0.35, 0.22, 0.25, darkClay),

      // Torso y caderas.
      ..._lathe(
        [
          [-0.65, 0.13],
          [-0.48, 0.30],
          [-0.20, 0.34],
          [0.05, 0.23],
          [0.32, 0.38],
          [0.55, 0.32],
          [0.68, 0.0],
        ],
        ceramic,
        depthScale: 0.65,
      ),

      // Piernas y brazos.
      for (final side in [-1.0, 1.0]) ...[
        ..._ellipsoid(Vec3(side * 0.17, 0.77, 0), 0.15, 0.40, 0.14, ceramic),
        ..._ellipsoid(Vec3(side * 0.32, -0.12, 0), 0.10, 0.37, 0.11, ceramic),

        // Ojos.
        ..._ellipsoid(
          Vec3(side * 0.11, -0.96, 0.21),
          0.045,
          0.025,
          0.025,
          darkClay,
          rings: 5,
          segments: 10,
        ),

        // Relieve del torso.
        ..._ellipsoid(
          Vec3(side * 0.13, -0.30, 0.17),
          0.13,
          0.13,
          0.10,
          ceramic,
        ),
      ],

      // Nariz.
      ..._ellipsoid(const Vec3(0, -0.86, 0.23), 0.05, 0.08, 0.06, lightClay),

      // Boca.
      ..._ellipsoid(
        const Vec3(0, -0.75, 0.20),
        0.08,
        0.025,
        0.02,
        darkClay,
        rings: 5,
        segments: 12,
      ),
    ];
  }

  // 02. VASIJA CEREMONIAL CHORRERA

  static List<_MuseumFace> _buildVessel() {
    return [
      ..._lathe(
        [
          [0.90, 0.0],
          [0.90, 0.30],
          [0.75, 0.48],
          [0.45, 0.70],
          [0.10, 0.76],
          [-0.20, 0.65],
          [-0.42, 0.38],
          [-0.60, 0.22],
          [-0.95, 0.22],
          [-1.00, 0.30],
          [-1.08, 0.30],
          [-1.08, 0.19],
          [-0.95, 0.15],
          [-0.55, 0.15],
          [-0.42, 0.30],
          [-0.15, 0.55],
          [0.20, 0.64],
          [0.55, 0.45],
          [0.75, 0.0],
        ],
        terracotta,
        segments: 36,
      ),

      // Decoración alrededor del cuerpo.
      ..._torus(const Vec3(0, 0.10, 0), 0.75, 0.025, darkClay),

      ..._torus(const Vec3(0, -0.18, 0), 0.65, 0.025, lightClay),

      // Borde de la abertura.
      ..._torus(const Vec3(0, -1.06, 0), 0.25, 0.05, terracotta),
    ];
  }

  // 03. SILLA CEREMONIAL MANTEÑA

  static List<_MuseumFace> _buildSeat() {
    final faces = <_MuseumFace>[];

    const segments = 24;
    const halfWidth = 0.90;
    const halfDepth = 0.40;
    const thickness = 0.18;

    Vec3 point(int i, double z, bool lower) {
      final x = -halfWidth + (2 * halfWidth * i / segments);

      final y = -0.78 * math.pow(x / halfWidth, 2);

      return Vec3(x, y.toDouble() + (lower ? thickness : 0), z);
    }

    for (var i = 0; i < segments; i++) {
      faces.add(
        _MuseumFace([
          point(i, -halfDepth, false),
          point(i + 1, -halfDepth, false),
          point(i + 1, halfDepth, false),
          point(i, halfDepth, false),
        ], stone),
      );

      faces.add(
        _MuseumFace([
          point(i, -halfDepth, true),
          point(i + 1, -halfDepth, true),
          point(i + 1, halfDepth, true),
          point(i, halfDepth, true),
        ], stone),
      );

      for (final z in [-halfDepth, halfDepth]) {
        faces.add(
          _MuseumFace([
            point(i, z, false),
            point(i + 1, z, false),
            point(i + 1, z, true),
            point(i, z, true),
          ], stone),
        );
      }
    }

    for (final i in [0, segments]) {
      faces.add(
        _MuseumFace([
          point(i, -halfDepth, false),
          point(i, halfDepth, false),
          point(i, halfDepth, true),
          point(i, -halfDepth, true),
        ], stone),
      );
    }

    faces.addAll(
      _lathe(
        [
          [0.10, 0.30],
          [0.35, 0.25],
          [0.65, 0.28],
          [0.85, 0.48],
          [1.00, 0.48],
          [1.00, 0.0],
        ],
        stone,
        segments: 16,
        depthScale: 0.75,
      ),
    );

    // Relieve antropomorfo en el soporte.
    faces.addAll(
      _ellipsoid(const Vec3(0, 0.36, 0.24), 0.20, 0.23, 0.13, stone),
    );

    for (final side in [-1.0, 1.0]) {
      faces.addAll(
        _ellipsoid(
          Vec3(side * 0.08, 0.32, 0.36),
          0.035,
          0.025,
          0.02,
          dark,
          rings: 5,
          segments: 10,
        ),
      );
    }

    return faces;
  }

  // 04. MÁSCARA DE ORO LA TOLITA

  static List<_MuseumFace> _buildMask() {
    return [
      // Superficie principal.
      ..._ellipsoid(
        const Vec3(0, 0, 0),
        0.72,
        0.92,
        0.18,
        gold,
        rings: 16,
        segments: 32,
      ),

      // Relieves faciales.
      for (final side in [-1.0, 1.0]) ...[
        // Ojos oscuros.
        ..._ellipsoid(Vec3(side * 0.28, -0.22, 0.17), 0.17, 0.075, 0.04, dark),

        // Cejas.
        ..._ellipsoid(Vec3(side * 0.28, -0.37, 0.16), 0.22, 0.06, 0.08, gold),

        // Mejillas.
        ..._ellipsoid(Vec3(side * 0.42, 0.13, 0.12), 0.17, 0.20, 0.10, gold),

        // Orejeras.
        ..._ellipsoid(Vec3(side * 0.76, -0.02, 0), 0.17, 0.26, 0.09, darkGold),

        ..._torus(
          Vec3(side * 0.76, 0.05, 0.10),
          0.13,
          0.035,
          gold,
          vertical: true,
        ),
      ],

      // Nariz prominente.
      ..._ellipsoid(const Vec3(0, -0.02, 0.23), 0.13, 0.25, 0.16, gold),

      // Boca.
      ..._ellipsoid(const Vec3(0, 0.43, 0.15), 0.23, 0.065, 0.045, darkGold),

      // Labio inferior.
      ..._ellipsoid(const Vec3(0, 0.50, 0.16), 0.22, 0.05, 0.05, gold),

      // Nariguera.
      ..._torus(
        const Vec3(0, 0.20, 0.30),
        0.18,
        0.035,
        gold,
        vertical: true,
        arc: math.pi,
      ),

      // Decoración de la frente.
      for (var i = 0; i < 7; i++)
        ..._ellipsoid(
          Vec3(-0.42 + i * 0.14, -0.64, 0.13),
          0.05,
          0.06,
          0.04,
          darkGold,
          rings: 6,
          segments: 10,
        ),
    ];
  }

  // ==========================================
  // 05. FIGURA CEREMONIAL JAMA-COAQUE
  // ==========================================

  static List<_MuseumFace> _buildJamaFigure() {
    return [
      // Cabeza.
      ..._ellipsoid(const Vec3(0, -0.75, 0), 0.32, 0.31, 0.25, ceramic),

      // Tocado ceremonial.
      ..._lathe(
        [
          [-1.32, 0.12],
          [-1.23, 0.42],
          [-1.08, 0.52],
          [-0.95, 0.40],
          [-0.92, 0.25],
        ],
        terracotta,
        depthScale: 0.65,
      ),

      ..._ellipsoid(const Vec3(0, -0.05, 0), 0.40, 0.48, 0.23, terracotta),

      // Vestimenta.
      ..._lathe(
        [
          [0.20, 0.27],
          [0.48, 0.40],
          [0.65, 0.48],
          [0.68, 0.0],
        ],
        darkClay,
        depthScale: 0.65,
      ),

      // Brazos, piernas y adornos.
      for (final side in [-1.0, 1.0]) ...[
        ..._ellipsoid(Vec3(side * 0.47, -0.05, 0), 0.12, 0.36, 0.13, ceramic),

        ..._ellipsoid(Vec3(side * 0.20, 0.85, 0), 0.14, 0.30, 0.14, ceramic),

        ..._ellipsoid(Vec3(side * 0.20, 1.08, 0.09), 0.17, 0.10, 0.22, ceramic),

        // Orejeras.
        ..._ellipsoid(Vec3(side * 0.37, -0.68, 0.03), 0.13, 0.15, 0.08, gold),

        // Ojos.
        ..._ellipsoid(
          Vec3(side * 0.12, -0.79, 0.23),
          0.06,
          0.03,
          0.025,
          dark,
          rings: 6,
          segments: 12,
        ),

        // Brazaletes.
        ..._torus(Vec3(side * 0.47, 0.15, 0), 0.12, 0.035, gold),
      ],

      // Collar ceremonial.
      ..._torus(const Vec3(0, -0.35, 0), 0.29, 0.05, gold),

      // Pectoral.
      ..._ellipsoid(const Vec3(0, -0.13, 0.24), 0.17, 0.18, 0.06, gold),

      // Nariz.
      ..._ellipsoid(const Vec3(0, -0.68, 0.25), 0.06, 0.09, 0.07, ceramic),

      // Decoración del tocado.
      for (var i = 0; i < 7; i++)
        ..._ellipsoid(
          Vec3(-0.36 + i * 0.12, -1.09, 0.28),
          0.045,
          0.07,
          0.04,
          lightClay,
          rings: 5,
          segments: 10,
        ),
    ];
  }

  // ==========================================
  // 06. CUENCO DE CERÁMICA VALDIVIA
  // ==========================================

  static List<_MuseumFace> _buildBowl() {
    return [
      // Superficie exterior e interior.
      ..._lathe(
        [
          [0.65, 0.0],
          [0.65, 0.35],
          [0.52, 0.58],
          [0.30, 0.76],
          [0.05, 0.91],
          [-0.22, 1.00],
          [-0.38, 1.02],
          [-0.40, 0.94],
          [-0.22, 0.92],
          [0.05, 0.83],
          [0.30, 0.65],
          [0.48, 0.44],
          [0.53, 0.0],
        ],
        darkClay,
        segments: 40,
      ),

      // Borde superior.
      ..._torus(const Vec3(0, -0.38, 0), 0.98, 0.045, ceramic),

      // Líneas decorativas.
      ..._torus(const Vec3(0, -0.12, 0), 0.97, 0.022, lightClay),

      ..._torus(const Vec3(0, 0.10, 0), 0.88, 0.025, terracotta),

      // Relieves alrededor del cuenco.
      for (var i = 0; i < 18; i++)
        ..._ellipsoid(
          Vec3(
            0.91 * math.cos(i * 2 * math.pi / 18),
            0.02,
            0.91 * math.sin(i * 2 * math.pi / 18),
          ),
          0.045,
          0.07,
          0.045,
          ceramic,
          rings: 5,
          segments: 8,
        ),
    ];
  }

  // ==========================================
  // 07. BOTELLA SILBATO CHORRERA
  // ==========================================

  static List<_MuseumFace> _buildWhistle() {
    return [
      // Cámara principal.
      ..._ellipsoid(
        const Vec3(-0.43, 0.35, 0),
        0.49,
        0.58,
        0.44,
        ceramic,
        rings: 14,
        segments: 28,
      ),

      // Cámara secundaria.
      ..._ellipsoid(const Vec3(0.45, 0.35, 0), 0.45, 0.52, 0.40, terracotta),

      // Unión entre las cámaras.
      ..._ellipsoid(const Vec3(0, 0.36, 0), 0.38, 0.16, 0.18, ceramic),

      // Cuello de la botella.
      ..._lathe(
        [
          [0.05, 0.22],
          [-0.25, 0.16],
          [-0.78, 0.13],
          [-0.90, 0.20],
          [-0.97, 0.20],
          [-0.97, 0.12],
          [-0.78, 0.10],
          [-0.25, 0.10],
        ],
        ceramic,
        offset: const Vec3(-0.43, 0, 0),
      ),

      // Asa arqueada.
      ..._torus(
        const Vec3(0, -0.12, 0),
        0.43,
        0.09,
        terracotta,
        vertical: true,
        arc: -math.pi,
      ),

      // Figura de ave.
      ..._ellipsoid(const Vec3(0.46, -0.24, 0), 0.23, 0.27, 0.22, terracotta),

      // Pico.
      ..._ellipsoid(const Vec3(0.47, -0.24, 0.25), 0.09, 0.07, 0.17, lightClay),

      for (final side in [-1.0, 1.0])
        ..._ellipsoid(
          Vec3(0.46 + side * 0.14, -0.30, 0.15),
          0.035,
          0.035,
          0.035,
          dark,
          rings: 5,
          segments: 10,
        ),
    ];
  }

  // 08. FIGURA ZOOMORFA CHORRERA

  static List<_MuseumFace> _buildAnimal() {
    return [
      // Cuerpo.
      ..._ellipsoid(
        const Vec3(0, 0.15, 0),
        0.72,
        0.40,
        0.38,
        ceramic,
        rings: 14,
        segments: 28,
      ),

      // Cabeza.
      ..._ellipsoid(const Vec3(0.65, -0.18, 0), 0.35, 0.33, 0.30, terracotta),

      // Hocico.
      ..._ellipsoid(const Vec3(0.91, -0.05, 0), 0.23, 0.16, 0.22, lightClay),

      // Orejas.
      for (final z in [-0.20, 0.20])
        ..._ellipsoid(Vec3(0.56, -0.49, z), 0.12, 0.20, 0.09, terracotta),

      // Cuatro patas.
      for (final x in [-0.45, 0.45])
        for (final z in [-0.24, 0.24])
          ..._ellipsoid(Vec3(x, 0.55, z), 0.14, 0.33, 0.14, ceramic),

      // Cola curva.
      ..._torus(
        const Vec3(-0.78, -0.13, 0),
        0.27,
        0.07,
        terracotta,
        vertical: true,
        arc: -math.pi,
      ),

      // Ojos.
      for (final z in [-0.26, 0.26])
        ..._ellipsoid(
          Vec3(0.76, -0.24, z),
          0.05,
          0.05,
          0.035,
          dark,
          rings: 6,
          segments: 10,
        ),

      // Nariz.
      ..._ellipsoid(const Vec3(1.10, -0.08, 0), 0.055, 0.08, 0.12, darkClay),

      // Decoraciones laterales.
      for (final z in [-0.34, 0.34])
        for (var i = 0; i < 5; i++)
          ..._ellipsoid(
            Vec3(-0.42 + i * 0.19, 0.10, z),
            0.06,
            0.08,
            0.035,
            darkClay,
            rings: 5,
            segments: 10,
          ),
    ];
  }

  // 09. ORNAMENTO DE ORO LA TOLITA

  static List<_MuseumFace> _buildOrnament() {
    return [
      // Anillo principal.
      ..._torus(
        const Vec3(0, 0, 0),
        0.65,
        0.14,
        gold,
        vertical: true,
        segments: 40,
        sides: 12,
      ),

      // Anillo decorativo interior.
      ..._torus(const Vec3(0, 0, 0.10), 0.46, 0.045, darkGold, vertical: true),

      // Adornos radiales.
      for (var i = 0; i < 16; i++)
        ..._ellipsoid(
          Vec3(
            0.82 * math.cos(i * 2 * math.pi / 16),
            0.82 * math.sin(i * 2 * math.pi / 16),
            0,
          ),
          0.12,
          0.12,
          0.08,
          gold,
          rings: 7,
          segments: 12,
        ),

      // Elemento central.
      ..._ellipsoid(const Vec3(0, 0, 0), 0.22, 0.22, 0.10, gold),

      // Uniones decorativas.
      for (final side in [-1.0, 1.0]) ...[
        ..._ellipsoid(Vec3(side * 0.35, 0, 0), 0.30, 0.055, 0.05, darkGold),
        ..._ellipsoid(Vec3(0, side * 0.35, 0), 0.055, 0.30, 0.05, darkGold),
      ],

      // Colgantes inferiores.
      for (var i = 0; i < 3; i++) ...[
        ..._torus(
          Vec3(-0.25 + i * 0.25, 0.86, 0),
          0.08,
          0.025,
          gold,
          vertical: true,
          segments: 16,
        ),
        ..._ellipsoid(Vec3(-0.25 + i * 0.25, 1.05, 0), 0.09, 0.16, 0.05, gold),
      ],
    ];
  }

  // 10. VASIJA ANTROPOMORFA MANTEÑA

  static List<_MuseumFace> _buildMantenaVessel() {
    return [
      // Cuerpo y abertura de la vasija.
      ..._lathe(
        [
          [1.00, 0.0],
          [1.00, 0.35],
          [0.78, 0.48],
          [0.45, 0.63],
          [0.10, 0.68],
          [-0.25, 0.55],
          [-0.45, 0.37],
          [-0.65, 0.30],
          [-0.95, 0.32],
          [-1.05, 0.37],
          [-1.05, 0.25],
          [-0.90, 0.22],
          [-0.60, 0.22],
          [-0.25, 0.44],
          [0.10, 0.56],
          [0.45, 0.50],
          [0.80, 0.30],
          [0.85, 0.0],
        ],
        blackClay,
        segments: 36,
      ),

      // Rostro en relieve.
      ..._ellipsoid(const Vec3(0, -0.40, 0.35), 0.31, 0.35, 0.14, blackClay),

      for (final side in [-1.0, 1.0]) ...[
        // Ojos.
        ..._ellipsoid(
          Vec3(side * 0.13, -0.47, 0.48),
          0.065,
          0.035,
          0.025,
          dark,
          rings: 6,
          segments: 12,
        ),

        // Cejas.
        ..._ellipsoid(Vec3(side * 0.13, -0.57, 0.46), 0.10, 0.035, 0.04, stone),

        // Orejas.
        ..._ellipsoid(
          Vec3(side * 0.36, -0.40, 0.25),
          0.10,
          0.15,
          0.08,
          blackClay,
        ),

        // Brazos en relieve.
        ..._ellipsoid(Vec3(side * 0.43, 0.25, 0.30), 0.11, 0.32, 0.11, stone),
      ],

      // Nariz.
      ..._ellipsoid(const Vec3(0, -0.35, 0.49), 0.07, 0.12, 0.09, stone),

      // Boca.
      ..._ellipsoid(const Vec3(0, -0.18, 0.46), 0.12, 0.035, 0.03, dark),

      // Borde superior.
      ..._torus(const Vec3(0, -1.03, 0), 0.31, 0.06, blackClay),

      // Decoración inferior.
      ..._torus(const Vec3(0, 0.48, 0), 0.61, 0.025, stone),
    ];
  }
}
