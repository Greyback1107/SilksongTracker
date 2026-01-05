import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/map_marker.dart';

class MapRepository {
  Future<List<MapMarker>> getMarkers() async {
    // 1. Carga tu archivo GeoJSON existente
    final String response = await rootBundle.loadString('assets/data/pins_norm.geojson');
    final Map<String, dynamic> geoJsonData = json.decode(response);

    // 2. Accede a la lista de "features"
    final List<dynamic> features = geoJsonData['features'];

    // 3. Mapea cada "feature" a un objeto MapMarker usando el factory que creamos
    return features.map((feature) {
      return MapMarker.fromGeoJsonFeature(feature as Map<String, dynamic>);
    }).toList();
  }
}