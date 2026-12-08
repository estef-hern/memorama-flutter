import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../domain/entities/category_entity.dart';
import '../../domain/entities/difficulty_entity.dart';
import '../viewmodels/game_viewmodel.dart';
import 'result_screen.dart';

class GameScreen extends StatefulWidget {
  final CategoryEntity category;
  final DifficultyEntity difficulty;
  final GameViewModel viewModel;

  const GameScreen({
    super.key,
    required this.category,
    required this.difficulty,
    required this.viewModel,
  });

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  bool _resultOpened = false;

  @override
  void initState() {
    super.initState();

    widget.viewModel.startGame(
      category: widget.category,
      difficulty: widget.difficulty,
    );
  }

  void _openResultScreen() {
    if (_resultOpened) return;

    _resultOpened = true;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => ResultScreen(
            moves: widget.viewModel.moves,
            category: widget.category,
            difficulty: widget.difficulty,
            viewModel: widget.viewModel,
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 360;

    final padding = isSmallScreen ? 8.0 : 12.0;
    final spacing = isSmallScreen ? 5.0 : 8.0;
    final textSize = isSmallScreen ? 14.0 : 18.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Memorama'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Observer(
          builder: (_) {
            final viewModel = widget.viewModel;
            final cards = viewModel.cards;

            if (viewModel.isGameOver) {
              _openResultScreen();
            }

            if (cards.isEmpty) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            const columns = 4;
            final rows = (cards.length / columns).ceil();

            return Padding(
              padding: EdgeInsets.all(padding),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(
                          'Movimientos: ${viewModel.moves}',
                          style: TextStyle(
                            fontSize: textSize,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          'Parejas: ${viewModel.matchedPairs}/${widget.difficulty.pairs}',
                          textAlign: TextAlign.end,
                          style: TextStyle(
                            fontSize: textSize,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: isSmallScreen ? 8 : 12),
                  Expanded(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final cardWidth =
                            (constraints.maxWidth -
                                spacing * (columns - 1)) /
                                columns;

                        final cardHeight = cardWidth;

                        final gridHeight =
                            cardHeight * rows +
                                spacing * (rows - 1);

                        return Align(
                          alignment: Alignment.topCenter,
                          child: SizedBox(
                            height: gridHeight <= constraints.maxHeight
                                ? gridHeight
                                : constraints.maxHeight,
                            child: GridView.builder(
                              physics:
                              const NeverScrollableScrollPhysics(),
                              itemCount: cards.length,
                              gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: columns,
                                crossAxisSpacing: 8,
                                mainAxisSpacing: 8,
                                childAspectRatio: 1.0,
                              ),
                              itemBuilder: (context, index) {
                                final card = cards[index];

                                if (card.isMatched) {
                                  return Container(
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade200,
                                      borderRadius:
                                      BorderRadius.circular(12),
                                    ),
                                  );
                                }

                                return GestureDetector(
                                  onTap: () {
                                    viewModel.flipCard(index);
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: card.isFlipped
                                          ? Colors.white
                                          : Colors.teal,
                                      borderRadius:
                                      BorderRadius.circular(12),
                                      border: Border.all(
                                        color: Colors.teal.shade700,
                                        width: 2,
                                      ),
                                    ),
                                    child: card.isFlipped
                                        ? ClipRRect(
                                      borderRadius:
                                      BorderRadius.circular(10),
                                      child: Image.asset(
                                        card.imagePath,
                                        fit: BoxFit.contain,
                                      ),
                                    )
                                        : Center(
                                      child: Icon(
                                        Icons.question_mark,
                                        color: Colors.white,
                                        size: isSmallScreen
                                            ? 24
                                            : 32,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
