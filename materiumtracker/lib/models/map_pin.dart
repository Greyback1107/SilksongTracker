class MapPin {
  final String id;
  final String icon;
  final double x;
  final double y;
  bool found;

  MapPin({
    required this.id,
    required this.icon,
    required this.x,
    required this.y,
    this.found = false,
  });

  factory MapPin.fromGeoJson(Map<String, dynamic> feature) {
    final props = feature['properties'] ?? {};
    final coords = feature['geometry']?['coordinates'] ?? [0.0, 0.0];

    String mapIcon(String? raw) {
      switch (raw) {
        case 'memory_locket':
          return 'ic_memory_locket.png';
        case 'mask_shard':
          return 'ic_mask_shard.png';
        case 'spool_fragment':
          return 'ic_spool_fragment.png';
        default:
          return 'ic_unknown.png';
      }
    }

    return MapPin(
      id: props['id']?.toString() ?? 'unknown',
      icon: mapIcon(props['icon']?.toString()),
      x: (coords[0] as num?)?.toDouble() ?? 0,
      y: (coords[1] as num?)?.toDouble() ?? 0,
    );
  }
}
