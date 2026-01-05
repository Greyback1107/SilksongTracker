import 'package:flutter/material.dart';
import '../models/materium.dart';
import '../services/excel_service.dart';
import '../services/storage_service.dart';
import '../widgets/materium_card.dart';
import '../widgets/stats_widget.dart';
import '../widgets/materium_search_bar.dart';
import '../services/data_service.dart';

class MateriumListScreen extends StatefulWidget {
  const MateriumListScreen({super.key});

  @override
  State<MateriumListScreen> createState() => _MateriumListScreenState();
}

class _MateriumListScreenState extends State<MateriumListScreen> {
  List<Materium> _allMaterium = [];
  List<Materium> _filteredMaterium = [];
  String _searchQuery = '';
  String _filter = 'all';
  bool _isLoading = true;
  String? _errorMessage;
  int _loadedCount = 0;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      print('🚀 Iniciando carga de datos...');

      // 1. Cargar datos del Excel
      final excelData = await DataService.loadMateriumData();
      _loadedCount = excelData.length;

      // 2. Cargar estado guardado
      final savedData = await StorageService.loadMateriumState();
      print('💾 Estado guardado cargado: ${savedData.length} elementos');

      // 3. Combinar datos
      if (savedData.isNotEmpty) {
        final savedMap = {for (var m in savedData) m.id: m};
        _allMaterium = excelData.map((excelItem) {
          final savedItem = savedMap[excelItem.id];
          if (savedItem != null) {
            return excelItem.copyWith(found: savedItem.found);
          }
          return excelItem;
        }).toList();
        print('🔗 Datos combinados con estado guardado');
      } else {
        _allMaterium = excelData;
        print('🆕 Usando datos nuevos sin estado guardado');
      }

      _applyFilters();

      setState(() {
        _isLoading = false;
      });

      print('✅ Carga completada exitosamente');

    } catch (e) {
      print('❌ Error en _loadData: $e');
      setState(() {
        _isLoading = false;
        _errorMessage = 'Error al cargar los datos: $e';
        _allMaterium = ExcelService.getSampleData();
        _loadedCount = _allMaterium.length;
        _applyFilters();
      });
    }
  }

  void _applyFilters() {
    setState(() {
      _filteredMaterium = _allMaterium.where((materium) {
        // Aplicar filtro
        if (_filter == 'found' && !materium.found) return false;
        if (_filter == 'missing' && materium.found) return false;

        // Aplicar búsqueda
        if (_searchQuery.isNotEmpty) {
          final query = _searchQuery.toLowerCase();
          return materium.name.toLowerCase().contains(query) ||
              materium.details.toLowerCase().contains(query) ||
              materium.howToGet.toLowerCase().contains(query);
        }

        return true;
      }).toList();
    });
  }

  Future<void> _toggleFoundStatus(Materium materium, bool found) async {
    setState(() {
      final index = _allMaterium.indexWhere((m) => m.id == materium.id);
      if (index != -1) {
        _allMaterium[index] = materium.copyWith(found: found);
      }
    });

    _applyFilters();
    await StorageService.saveMateriumState(_allMaterium);
  }

  Future<void> _resetProgress() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reiniciar Progreso'),
        content: const Text('¿Estás seguro de que quieres reiniciar todo el progreso?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Reiniciar'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      setState(() {
        for (var i = 0; i < _allMaterium.length; i++) {
          _allMaterium[i] = _allMaterium[i].copyWith(found: false);
        }
      });

      _applyFilters();
      await StorageService.saveMateriumState(_allMaterium);

      // Mostrar snackbar de confirmación
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Progreso reiniciado correctamente'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  Widget _buildLoadingScreen() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hollow Knight: Silksong'),
        backgroundColor: const Color(0xFF4a148c),
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 20),
            Text('Cargando datos de Materium...'),
            SizedBox(height: 10),
            Text(
              'Leyendo archivo Excel...',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorScreen() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hollow Knight: Silksong'),
        backgroundColor: const Color(0xFF4a148c),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 64, color: Colors.red),
              const SizedBox(height: 20),
              const Text(
                'Error al cargar los datos',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Text(
                _errorMessage ?? 'Error desconocido',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 20),
              Text(
                'Se cargaron $_loadedCount elementos de respaldo',
                style: const TextStyle(fontSize: 12, fontStyle: FontStyle.italic),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: _loadData,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4a148c),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                ),
                child: const Text('Reintentar Carga'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMainScreen() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hollow Knight: Silksong'),
        backgroundColor: const Color(0xFF4a148c),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _resetProgress,
            tooltip: 'Reiniciar Progreso',
          ),
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Información'),
                  content: Text('Cargados $_loadedCount elementos desde el Excel'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('OK'),
                    ),
                  ],
                ),
              );
            },
            tooltip: 'Información',
          ),
        ],
      ),
      body: Column(
        children: [
          // Estadísticas
          StatsWidget(materiumList: _allMaterium),

          // Búsqueda y Filtros
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: MateriumSearchBar(
              onSearchChanged: (query) {
                setState(() {
                  _searchQuery = query;
                  _applyFilters();
                });
              },
              onFilterAll: () {
                setState(() {
                  _filter = 'all';
                  _applyFilters();
                });
              },
              onFilterFound: () {
                setState(() {
                  _filter = 'found';
                  _applyFilters();
                });
              },
              onFilterMissing: () {
                setState(() {
                  _filter = 'missing';
                  _applyFilters();
                });
              },
              currentFilter: _filter,
            ),
          ),

          // Contador de resultados
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Mostrando ${_filteredMaterium.length} de ${_allMaterium.length} elementos',
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                ),
                if (_loadedCount > 0)
                  Text(
                    'Desde Excel: $_loadedCount',
                    style: const TextStyle(
                      color: Colors.green,
                      fontSize: 12,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          // Lista de Materium
          Expanded(
            child: _filteredMaterium.isEmpty
                ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.search_off, size: 64, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'No se encontraron materium',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Prueba con otros términos de búsqueda o cambia el filtro',
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            )
                : ListView.builder(
              itemCount: _filteredMaterium.length,
              itemBuilder: (context, index) {
                final materium = _filteredMaterium[index];
                return MateriumCard(
                  materium: materium,
                  onToggleFound: (found) => _toggleFoundStatus(materium, found),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return _buildLoadingScreen();
    }

    if (_errorMessage != null && _loadedCount <= 4) {
      return _buildErrorScreen();
    }

    return _buildMainScreen();
  }
}