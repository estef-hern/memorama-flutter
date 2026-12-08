import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:memorama/features/history/presentation/viewmodels/history_viewmodel.dart';

class HistoryScreen extends StatefulWidget {
  final HistoryViewModel viewModel;

  const HistoryScreen({
    super.key,
    required this.viewModel,
  });

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.loadHistory();
  }

  String _formatName(String value) {
    return value[0].toUpperCase() + value.substring(1);
  }

  Future<void> _confirmDelete(int id) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar partida'),
        content: const Text('¿Deseas eliminar este registro?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await widget.viewModel.deleteGame(id);
    }
  }

  Future<void> _confirmClear() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Borrar historial'),
        content: const Text('¿Deseas eliminar todas las partidas guardadas?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Borrar todo'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await widget.viewModel.clearHistory();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Historial de partidas'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            tooltip: 'Borrar historial',
            onPressed: _confirmClear,
          ),
        ],
      ),
      body: Observer(
        builder: (_) {
          if (widget.viewModel.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (widget.viewModel.history.isEmpty) {
            return const Center(
              child: Text(
                'No hay partidas guardadas',
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          return ListView.builder(
            itemCount: widget.viewModel.history.length,
            itemBuilder: (context, index) {
              final game = widget.viewModel.history[index];

              return Card(
                margin: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: ListTile(
                  leading: const Icon(
                    Icons.extension,
                    color: Colors.teal,
                    size: 35,
                  ),
                  title: Text(
                    '${_formatName(game.category)} - ${_formatName(game.difficulty)}',
                  ),
                  subtitle: Text(
                    'Movimientos: ${game.moves}\n'
                        'Fecha: ${game.playedAt.toLocal().toString().substring(0, 16)}',
                  ),
                  isThreeLine: true,
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => _confirmDelete(game.id!),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}