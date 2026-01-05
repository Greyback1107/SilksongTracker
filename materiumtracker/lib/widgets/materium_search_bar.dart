import 'package:flutter/material.dart';

class MateriumSearchBar extends StatefulWidget {
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onFilterAll;
  final VoidCallback onFilterFound;
  final VoidCallback onFilterMissing;
  final String currentFilter;

  const MateriumSearchBar({
    super.key,
    required this.onSearchChanged,
    required this.onFilterAll,
    required this.onFilterFound,
    required this.onFilterMissing,
    required this.currentFilter,
  });

  @override
  State<MateriumSearchBar> createState() => _MateriumSearchBarState();
}

class _MateriumSearchBarState extends State<MateriumSearchBar> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: _controller,
          decoration: InputDecoration(
            hintText: 'Buscar materium...',
            prefixIcon: const Icon(Icons.search),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            suffixIcon: _controller.text.isNotEmpty
                ? IconButton(
              icon: const Icon(Icons.clear),
              onPressed: () {
                _controller.clear();
                widget.onSearchChanged('');
              },
            )
                : null,
          ),
          onChanged: widget.onSearchChanged,
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              FilterChip(
                label: const Text('Todos'),
                selected: widget.currentFilter == 'all',
                onSelected: (_) => widget.onFilterAll(),
              ),
              const SizedBox(width: 8),
              FilterChip(
                label: const Text('Encontrados'),
                selected: widget.currentFilter == 'found',
                onSelected: (_) => widget.onFilterFound(),
              ),
              const SizedBox(width: 8),
              FilterChip(
                label: const Text('Faltantes'),
                selected: widget.currentFilter == 'missing',
                onSelected: (_) => widget.onFilterMissing(),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}