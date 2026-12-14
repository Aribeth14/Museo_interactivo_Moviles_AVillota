import 'package:material_ui/material_ui.dart';

/// Catálogo de objetos disponibles en realidad aumentada.
enum ArObjectType {
  // MODELOS CULTURALES DEL MUSEO

  valdiviaVenus(
    id: 'valdivia_venus',
    label: 'Venus de Valdivia',
    icon: Icons.person_outline,
    accentColor: Color(0xFFB88A65),
    is3dMesh: true,
    defaultScale: 1.2,
  ),

  chorreraVessel(
    id: 'chorrera_vessel',
    label: 'Vasija Chorrera',
    icon: Icons.account_balance_outlined,
    accentColor: Color(0xFFB47750),
    is3dMesh: true,
    defaultScale: 1.2,
  ),

  mantenaSeat(
    id: 'mantena_seat',
    label: 'Silla manteña',
    icon: Icons.event_seat,
    accentColor: Color(0xFF928B7F),
    is3dMesh: true,
    defaultScale: 1.2,
  ),

  // OBJETOS ORIGINALES DEL PROYECTO

  holoCube(
    id: 'holo_cube',
    label: 'Cubo 3D',
    icon: Icons.view_in_ar,
    accentColor: Color(0xFF00E5FF),
    is3dMesh: true,
    defaultScale: 1.0,
  ),

  crystal(
    id: 'crystal',
    label: 'Cristal 3D',
    icon: Icons.diamond_outlined,
    accentColor: Color(0xFFE040FB),
    is3dMesh: true,
    defaultScale: 1.0,
  ),

  saturn(
    id: 'saturn',
    label: 'Saturno 3D',
    icon: Icons.public,
    accentColor: Color(0xFFFFB74D),
    is3dMesh: true,
    defaultScale: 1.1,
  ),

  gpsPin(
    id: 'gps_pin',
    label: 'Pin GPS',
    icon: Icons.location_on,
    accentColor: Color(0xFF34D399),
    is3dMesh: true,
    defaultScale: 1.0,
  ),

  robotBuddy(
    id: 'robot_buddy',
    label: 'Bot AR',
    icon: Icons.smart_toy_outlined,
    accentColor: Color(0xFF38BDF8),
    is3dMesh: false,
    defaultScale: 1.05,
  ),

  crown(
    id: 'crown',
    label: 'Corona',
    icon: Icons.workspace_premium_outlined,
    accentColor: Color(0xFFFFD54F),
    is3dMesh: false,
    defaultScale: 1.0,
  ),

  cyberVisor(
    id: 'cyber_visor',
    label: 'Gafas Cyber',
    icon: Icons.visibility_outlined,
    accentColor: Color(0xFFFF2A85),
    is3dMesh: false,
    defaultScale: 1.05,
  ),

  hudCard(
    id: 'hud_card',
    label: 'Tarjeta HUD',
    icon: Icons.developer_board_outlined,
    accentColor: Color(0xFF00E5FF),
    is3dMesh: false,
    defaultScale: 1.1,
  );

  const ArObjectType({
    required this.id,
    required this.label,
    required this.icon,
    required this.accentColor,
    required this.is3dMesh,
    required this.defaultScale,
  });

  final String id;
  final String label;
  final IconData icon;
  final Color accentColor;
  final bool is3dMesh;
  final double defaultScale;

  /// Identifica los objetos que pertenecen al museo.
  bool get isMuseumPiece {
    return this == ArObjectType.valdiviaVenus ||
        this == ArObjectType.chorreraVessel ||
        this == ArObjectType.mantenaSeat;
  }

  /// Devuelve únicamente los modelos culturales.
  static List<ArObjectType> get museumObjects {
    return values.where((object) => object.isMuseumPiece).toList();
  }

  /// Busca un objeto mediante su identificador.
  static ArObjectType? fromId(String? id) {
    if (id == null) return null;

    for (final value in ArObjectType.values) {
      if (value.id == id) return value;
    }

    return null;
  }
}

/// Orientación del dispositivo obtenida mediante
/// el acelerómetro y el giroscopio.
class ArOrientation {
  const ArOrientation({this.pitch = 0.0, this.yaw = 0.0, this.roll = 0.0});

  /// Inclinación hacia adelante y atrás.
  final double pitch;

  /// Giro horizontal.
  final double yaw;

  /// Inclinación lateral.
  final double roll;

  double get pitchDegrees => pitch * 180.0 / 3.141592653589793;

  double get rollDegrees => roll * 180.0 / 3.141592653589793;
}

/// Representa un objeto colocado en la escena
/// de realidad aumentada.
class PlacedArObject {
  const PlacedArObject({
    required this.instanceId,
    required this.type,
    this.normalizedX = 0.5,
    this.normalizedY = 0.45,
    this.scale = 1.0,
    this.rotationZ = 0.0,
    this.opacity = 0.96,
    this.customLabel,
  });

  final String instanceId;
  final ArObjectType type;

  /// Posición horizontal normalizada.
  final double normalizedX;

  /// Posición vertical normalizada.
  final double normalizedY;

  /// Tamaño del objeto.
  final double scale;

  /// Rotación del objeto.
  final double rotationZ;

  /// Transparencia del objeto.
  final double opacity;

  /// Etiqueta personalizada.
  final String? customLabel;

  PlacedArObject copyWith({
    ArObjectType? type,
    double? normalizedX,
    double? normalizedY,
    double? scale,
    double? rotationZ,
    double? opacity,
    String? customLabel,
  }) {
    return PlacedArObject(
      instanceId: instanceId,
      type: type ?? this.type,
      normalizedX: normalizedX ?? this.normalizedX,
      normalizedY: normalizedY ?? this.normalizedY,
      scale: scale ?? this.scale,
      rotationZ: rotationZ ?? this.rotationZ,
      opacity: opacity ?? this.opacity,
      customLabel: customLabel ?? this.customLabel,
    );
  }
}
