import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import '../../domain/entities/category_entity.dart';
import '../../domain/entities/difficulty_entity.dart';
import '../../../history/domain/entities/game_history_entity.dart';
import '../../../history/presentation/screens/history_screen.dart';
import '../../../history/presentation/viewmodels/history_viewmodel.dart';
import '../viewmodels/game_viewmodel.dart';
import 'category_screen.dart';
import 'game_screen.dart';

class ResultScreen extends StatefulWidget {
  final int moves;
  final CategoryEntity category;
  final DifficultyEntity difficulty;
  final GameViewModel viewModel;

  const ResultScreen({
    super.key,
    required this.moves,
    required this.category,
    required this.difficulty,
    required this.viewModel,
  });

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  final HistoryViewModel historyViewModel =
  GetIt.instance<HistoryViewModel>();

  @override
  void initState() {
    super.initState();
    _saveGame();
  }

  Future<void> _saveGame() async {
    final game = GameHistoryEntity(
      category: widget.category.name,
      difficulty: widget.difficulty.name,
      moves: widget.moves,
      playedAt: DateTime.now(),
    );

    await historyViewModel.saveGame(game);
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenHeight < 700 || screenWidth < 360;

    final iconSize = isSmallScreen ? 70.0 : 100.0;
    final titleSize = isSmallScreen ? 26.0 : 30.0;
    final textSize = isSmallScreen ? 17.0 : 20.0;
    final movesSize = isSmallScreen ? 19.0 : 22.0;
    final spacing = isSmallScreen ? 12.0 : 15.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Resultado'),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(isSmallScreen ? 16 : 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.emoji_events,
                    size: iconSize,
                    color: Colors.amber,
                  ),
                  SizedBox(height: isSmallScreen ? 12 : 20),
                  Text(
                    '¡Felicidades!',
                    style: TextStyle(
                      fontSize: titleSize,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '¡Completaste el memorama!',
                    style: TextStyle(fontSize: textSize),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: isSmallScreen ? 20 : 30),
                  Text(
                    'Movimientos: ${widget.moves}',
                    style: TextStyle(fontSize: movesSize),
                  ),
                  SizedBox(height: isSmallScreen ? 20 : 30),
                  SizedBox(
                    width: 190,
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => GameScreen(
                              category: widget.category,
                              difficulty: widget.difficulty,
                              viewModel: widget.viewModel,
                            ),
                          ),
                        );
                      },
                      child: const Text(
                        'Jugar otra vez',
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                  ),
                  SizedBox(height: spacing),
                  SizedBox(
                    width: 190,
                    height: 50,
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (_) => CategoryScreen(
                              viewModel: widget.viewModel,
                            ),
                          ),
                              (route) => false,
                        );
                      },
                      child: const Text('Volver al menú'),
                    ),
                  ),
                  SizedBox(height: spacing),
                  SizedBox(
                    width: 190,
                    height: 50,
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => HistoryScreen(
                              viewModel: historyViewModel,
                            ),
                          ),
                        );
                      },
                      child: const Text('Ver historial'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}