import 'dart:typed_data';
import 'package:flutter/services.dart';
import 'package:excel/excel.dart';
import '../models/materium.dart';

class ExcelService {
  static Future<List<Materium>> loadMateriumFromExcel() async {
    try {
      print('🔍 Iniciando carga de archivo Excel...');

      // 1. Cargar el archivo desde assets
      ByteData data = await rootBundle.load('assets/data/materium_data.xlsx');
      Uint8List bytes = data.buffer.asUint8List();

      print('✅ Archivo Excel cargado desde assets');

      // 2. Decodificar Excel
      var excel = Excel.decodeBytes(bytes);

      // 3. Obtener la primera hoja
      var sheetName = excel.tables.keys.first;
      var sheet = excel.tables[sheetName]!;

      print('📊 Hoja encontrada: $sheetName con ${sheet.rows.length} filas');

      List<Materium> materiumList = [];

      // 4. Leer filas (empezar desde 1 para saltar encabezados)
      for (int rowIndex = 1; rowIndex < sheet.rows.length; rowIndex++) {
        var row = sheet.rows[rowIndex];

        // Verificar que la fila no esté vacía
        if (row.isEmpty || _getCellValue(row[0]) == null) {
          print('⏭️ Saltando fila $rowIndex: vacía o sin datos');
          continue;
        }

        try {
          // 5. Extraer datos de cada columna según tu estructura
          // Asumiendo: Item, Imagen, Details, Get, Mapa
          String name = _getCellValue(row[0]) ?? 'Sin nombre';
          String? image = _getCellValue(row[1]);
          String details = _getCellValue(row[2]) ?? 'Sin detalles';
          String howToGet = _getCellValue(row[3]) ?? 'Sin información';
          String? mapImage = _getCellValue(row[4]);

          // 6. Validar que al menos tenga nombre
          if (name.isEmpty || name == 'Sin nombre') {
            print('⏭️ Saltando fila $rowIndex: nombre inválido');
            continue;
          }

          // 7. Crear objeto Materium
          Materium materium = Materium(
            id: rowIndex,
            name: name.trim(),
            image: image?.trim(),
            details: details.trim(),
            howToGet: howToGet.trim(),
            mapImage: mapImage?.trim(),
          );

          materiumList.add(materium);
          print('📥 Cargado: $name');

        } catch (e) {
          print('❌ Error en fila $rowIndex: $e');
          continue;
        }
      }

      print('🎉 Carga completada: ${materiumList.length} elementos cargados');

      // Si no se cargaron elementos, usar datos de ejemplo
      if (materiumList.isEmpty) {
        print('⚠️ No se cargaron elementos, usando datos de ejemplo');
        return getSampleData();
      }

      return materiumList;

    } catch (e) {
      print('❌ Error crítico al cargar Excel: $e');
      print('🔄 Usando datos de respaldo...');
      return getSampleData();
    }
  }

  // Función corregida para obtener valores de celdas
  static String? _getCellValue(dynamic cell) {
    try {
      if (cell == null) return null;

      // En la nueva versión del paquete excel, las celdas son de tipo Data
      // Data tiene una propiedad 'value' que contiene el valor real
      if (cell is Data) {
        final value = cell.value;

        if (value == null) return null;

        // Convertir diferentes tipos de datos a String
        if (value is String) {
          return value.isNotEmpty ? value : null;
        } else if (value is int || value is double) {
          return value.toString();
        } else if (value is bool) {
          return value.toString();
        } else {
          return value.toString();
        }
      }

      // Si no es Data, intentar convertir directamente
      return cell.toString();

    } catch (e) {
      print('Error al obtener valor de celda: $e');
      return null;
    }
  }

  // Datos de ejemplo solo para emergencias
  static List<Materium> getSampleData() {
    print('⚠️ Usando datos de ejemplo');
    return [
      Materium(
        id: 1,
        name: "Voltridian",
        image: "https://via.placeholder.com/150/4a148c/FFFFFF?text=V",
        details: "Hard, stone-like material found in deep caves",
        howToGet: "Mine from Voltridian deposits in Crystal Peaks",
        mapImage: "https://via.placeholder.com/300/7b1fa2/FFFFFF?text=Map",
      ),
      Materium(
        id: 2,
        name: "Luminite",
        image: "https://via.placeholder.com/150/2196f3/FFFFFF?text=L",
        details: "Glowing crystal that emits soft light",
        howToGet: "Found in luminescent caves",
        mapImage: "https://via.placeholder.com/300/2196f3/FFFFFF?text=Map",
      ),
      Materium(
        id: 3,
        name: "Shadow Silk",
        image: "https://via.placeholder.com/150/9c27b0/FFFFFF?text=S",
        details: "Ethereal silk woven from shadow threads",
        howToGet: "Collect from Shadow Weavers",
        mapImage: null,
      ),
      Materium(
        id: 4,
        name: "Crystal Shard",
        image: "https://via.placeholder.com/150/00bcd4/FFFFFF?text=C",
        details: "Sharp, reflective crystal fragments",
        howToGet: "Break crystal formations",
        mapImage: "https://via.placeholder.com/300/00bcd4/FFFFFF?text=Map",
      ),
    ];
  }
}