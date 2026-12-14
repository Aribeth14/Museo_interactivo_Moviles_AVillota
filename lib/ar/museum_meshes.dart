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
  static const Color ceramic = Color(0xFFB88A65);
  static const Color terracotta = Color(0xFFAD6946);
  static const Color stone = Color(0xFF928B7F);

  static final _venus = _buildVenus();
  static final _vessel = _buildVessel();
  static final _seat = _buildSeat();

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
      final normal = (face.vertices[1] - face.vertices[0])
          .cross(face.vertices[2] - face.vertices[0])
          .normalized();

      final shade = (normal.dot(light).abs() * 0.65 + 0.35)
          .clamp(0.0, 1.0)
          .toDouble();

      final points = face.vertices.map((vertex) {
        return Ar3dMath.projectPerspective(
          vertex,
          origin: Offset.zero,
          scale: size * 0.48,
        );
      }).toList();

      final path = Path()..moveTo(points.first.dx, points.first.dy);

      for (final point in points.skip(1)) {
        path.lineTo(point.dx, point.dy);
      }

      path.close();

      final color = Color.lerp(const Color(0xFF30241C), face.color, shade)!;

      canvas.drawPath(
        path,
        Paint()
          ..style = PaintingStyle.fill
          ..color = color.withValues(alpha: alpha),
      );

      canvas.drawPath(
        path,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.4
          ..color = color.withValues(alpha: alpha),
      );
    }
  }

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

  // Modelo de la Venus de Valdivia.
  static List<_MuseumFace> _buildVenus() {
    return [
      // Cabeza.
      ..._lathe(
        [
          [-1.25, 0.0],
          [-1.20, 0.24],
          [-1.05, 0.34],
          [-0.80, 0.32],
          [-0.65, 0.22],
          [-0.60, 0.13],
        ],
        ceramic,
        depthScale: 0.72,
      ),

      // Torso.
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

      // Pierna izquierda.
      ..._lathe(
        [
          [0.38, 0.15],
          [0.72, 0.14],
          [1.10, 0.11],
          [1.16, 0.0],
        ],
        ceramic,
        offset: const Vec3(-0.17, 0, 0),
      ),

      // Pierna derecha.
      ..._lathe(
        [
          [0.38, 0.15],
          [0.72, 0.14],
          [1.10, 0.11],
          [1.16, 0.0],
        ],
        ceramic,
        offset: const Vec3(0.17, 0, 0),
      ),

      // Brazo izquierdo.
      ..._lathe(
        [
          [-0.45, 0.10],
          [-0.15, 0.09],
          [0.20, 0.07],
          [0.30, 0.0],
        ],
        ceramic,
        offset: const Vec3(-0.35, 0, 0),
      ),

      // Brazo derecho.
      ..._lathe(
        [
          [-0.45, 0.10],
          [-0.15, 0.09],
          [0.20, 0.07],
          [0.30, 0.0],
        ],
        ceramic,
        offset: const Vec3(0.35, 0, 0),
      ),
    ];
  }

  // Modelo de la vasija Chorrera.
  static List<_MuseumFace> _buildVessel() {
    return _lathe(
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
      segments: 32,
    );
  }

  // Modelo de la silla ceremonial manteña.
  static List<_MuseumFace> _buildSeat() {
    final faces = <_MuseumFace>[];

    const segments = 20;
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
        segments: 12,
        depthScale: 0.75,
      ),
    );

    return faces;
  }
}
