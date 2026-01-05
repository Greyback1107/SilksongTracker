import '../models/materium.dart';
import 'embedded_data_service.dart'; // Este será generado por Python

class DataService {
  static Future<List<Materium>> loadMateriumData() async {
    try {
      // Usar datos embebidos generados por Python
      final embeddedData = EmbeddedDataService.getAllMaterium();
      print('✅ Datos embebidos cargados: ${embeddedData.length} elementos');
      return embeddedData;
    } catch (e) {
      print('❌ Error cargando datos embebidos: $e');
      // Datos de respaldo en caso de error
      return _getFallbackData();
    }
  }

  static List<Materium> _getFallbackData() {
    return [
      Materium(
        id: 1,
        name: "Voltridian",
        image: "https://via.placeholder.com/150/4a148c/FFFFFF?text=V",
        details: "Hard, stone-like material",
        howToGet: "Mine from deposits",
        mapImage: "https://via.placeholder.com/300/7b1fa2/FFFFFF?text=Map",
      ),
      Materium(
        id: 2,
        name: "Luminite",
        image: "https://via.placeholder.com/150/2196f3/FFFFFF?text=L",
        details: "Glowing crystal",
        howToGet: "Found in caves",
        mapImage: null,
      ),
    ];
  }
}