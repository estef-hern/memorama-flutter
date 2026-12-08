import 'package:flutter/material.dart';
import '../../domain/entities/category_entity.dart';
import '../../domain/entities/difficulty_entity.dart';
import '../viewmodels/game_viewmodel.dart';
import 'game_screen.dart';

class DifficultyScreen extends StatelessWidget {
  final CategoryEntity category;
  final GameViewModel viewModel;

  const DifficultyScreen({
    super.key,
    required this.category,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    final isLandscape = MediaQuery.of(context).orientation ==
        Orientation.landscape;

    final buttonHeight = isLandscape ? 55.0 : 90.0;
    final spacing = isLandscape ? 8.0 : 20.0;
    final padding = isLandscape ? 12.0 : 24.0;
    final titleSize = isLandscape ? 18.0 : 22.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Selecciona la dificultad'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(padding),
            child: isLandscape
                ? SizedBox(
              width: 400,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildDifficultyButton(
                    context,
                    'Básico',
                    '4 parejas · 8 cartas',
                    DifficultyEntity.basico,
                    buttonHeight,
                    titleSize,
                  ),
                  SizedBox(height: spacing),
                  _buildDifficultyButton(
                    context,
                    'Intermedio',
                    '6 parejas · 12 cartas',
                    DifficultyEntity.intermedio,
                    buttonHeight,
                    titleSize,
                  ),
                  SizedBox(height: spacing),
                  _buildDifficultyButton(
                    context,
                    'Avanzado',
                    '8 parejas · 16 cartas',
                    DifficultyEntity.avanzado,
                    buttonHeight,
                    titleSize,
                  ),
                ],
              ),
            )
                : Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildDifficultyButton(
                  context,
                  'Básico',
                  '4 parejas · 8 cartas',
                  DifficultyEntity.basico,
                  buttonHeight,
                  titleSize,
                ),
                SizedBox(height: spacing),
                _buildDifficultyButton(
                  context,
                  'Intermedio',
                  '6 parejas · 12 cartas',
                  DifficultyEntity.intermedio,
                  buttonHeight,
                  titleSize,
                ),
                SizedBox(height: spacing),
                _buildDifficultyButton(
                  context,
                  'Avanzado',
                  '8 parejas · 16 cartas',
                  DifficultyEntity.avanzado,
                  buttonHeight,
                  titleSize,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDifficultyButton(
      BuildContext context,
      String title,
      String description,
      DifficultyEntity difficulty,
      double height,
      double titleSize,
      ) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => GameScreen(
                category: category,
                difficulty: difficulty,
                viewModel: viewModel,
              ),
            ),
          );
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: titleSize,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            Text(description),
          ],
        ),
      ),
    );
  }
}