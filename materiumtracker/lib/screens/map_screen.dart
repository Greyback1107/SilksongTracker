import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({Key? key}) : super(key: key);

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final TransformationController _controller = TransformationController();

  List<_MapPin> _pins = [];
  bool _loading = true;

  // 🔧 Ajuste fino eje Y (el que ya descubriste)
  static const double yCompression = 0.27;

  // Tamaño base del icono
  static const double baseIconSize = 28;

  double _currentScale = 1.0;

  @override
  void initState() {
    super.initState();
    _loadPins();

    _controller.addListener(() {
      setState(() {
        _currentScale = _controller.value.getMaxScaleOnAxis();
      });
    });
  }

  Future<void> _loadPins() async {
    try {
      debugPrint('🗺️ Cargando geojson...');
      final raw = await rootBundle.loadString('assets/pins_norm.geojson');
      final jsonData = json.decode(raw);

      final features = jsonData['features'] as List;

      _pins = features.map((f) {
        final props = f['properties'];
        final coords = f['geometry']['coordinates'];

        return _MapPin(
          kind: props['kind'],
          name: props['name'],
          x: coords[0].toDouble(),
          y: coords[1].toDouble(),
        );
      }).toList();

      debugPrint('📍 Pines encontrados: ${_pins.length}');
    } catch (e) {
      debugPrint('❌ ERROR cargando mapa');
      debugPrint(e.toString());
    }

    setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final height = constraints.maxHeight;

        return InteractiveViewer(
          transformationController: _controller,
          minScale: 1,
          maxScale: 7,
          child: Stack(
            children: [
              // 🗺️ MAPA BASE
              Image.asset(
                'assets/map_base.png',
                width: width,
                height: height,
                fit: BoxFit.contain,
              ),

              // 📍 PINES
              ..._pins.map((pin) {
                final left = (pin.x / 100) * width;
                final top =
                    ((pin.y / 100) * height * yCompression) +
                        (height * (1 - yCompression) / 2);

                final iconSize = baseIconSize / _currentScale;

                return Positioned(
                  left: left - iconSize / 2,
                  top: top - iconSize / 2,
                  child: Image.asset(
                    'assets/icons/${_iconForKind(pin.kind)}',
                    width: iconSize,
                    height: iconSize,
                  ),
                );
              }).toList(),
            ],
          ),
        );
      },
    );
  }

  String _iconForKind(String kind) {
    switch (kind) {
      case 'mask_shard':
        return 'ic_mask_shard.png';
      case 'memory_locket':
        return 'ic_memory_locket.png';
      case 'spool_fragment':
        return 'ic_spool_fragment.png';
      default:
        return 'ic_unknown.png';
    }
  }
}

class _MapPin {
  final String kind;
  final String name;
  final double x;
  final double y;

  _MapPin({
    required this.kind,
    required this.name,
    required this.x,
    required this.y,
  });
}
