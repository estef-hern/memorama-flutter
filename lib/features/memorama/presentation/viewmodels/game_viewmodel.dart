import 'dart:async';
import 'package:mobx/mobx.dart';
import '../../domain/entities/card_entity.dart';
import '../../domain/entities/category_entity.dart';
import '../../domain/entities/difficulty_entity.dart';
import '../../domain/use_cases/create_game.dart';
import '../../domain/use_cases/check_pair.dart';

part 'game_viewmodel.g.dart';

abstract class GameViewModelBase with Store {
  final CreateGame createGameUseCase;
  final CheckPair checkPairUseCase;

  GameViewModelBase(
      this.createGameUseCase,
      this.checkPairUseCase,
      );

  @observable
  ObservableList<CardEntity> cards = ObservableList<CardEntity>();

  @observable
  int moves = 0;

  @observable
  int matchedPairs = 0;

  @observable
  bool isGameOver = false;

  int _firstSelectedIndex = -1;
  int _totalPairs = 0;

  @action
  Future<void> startGame({
    required CategoryEntity category,
    required DifficultyEntity difficulty,
  }) async {
    moves = 0;
    matchedPairs = 0;
    isGameOver = false;
    _firstSelectedIndex = -1;
    _totalPairs = difficulty.pairs;
    cards.clear();

    final newCards = await createGameUseCase(
      category: category,
      difficulty: difficulty,
    );

    cards = ObservableList.of(newCards);
  }

  @action
  Future<void> flipCard(int index) async {
    if (isGameOver) return;

    final card = cards[index];

    if (card.isFlipped || card.isMatched) return;

    cards[index] = card.copyWith(isFlipped: true);

    if (_firstSelectedIndex == -1) {
      _firstSelectedIndex = index;
      return;
    }

    final firstIndex = _firstSelectedIndex;
    final firstCard = cards[firstIndex];
    final secondCard = cards[index];

    _firstSelectedIndex = -1;
    moves++;

    if (checkPairUseCase.call(firstCard, secondCard)) {
      cards[firstIndex] = firstCard.copyWith(isMatched: true);
      cards[index] = secondCard.copyWith(isMatched: true);

      matchedPairs++;

      if (matchedPairs == _totalPairs) {
        isGameOver = true;
      }

      return;
    }

    Future.delayed(const Duration(seconds: 2), () {
      if (firstIndex < cards.length && !cards[firstIndex].isMatched) {
        cards[firstIndex] = cards[firstIndex].copyWith(isFlipped: false);
      }

      if (index < cards.length && !cards[index].isMatched) {
        cards[index] = cards[index].copyWith(isFlipped: false);
      }
    });
  }
}

class GameViewModel = GameViewModelBase with _$GameViewModel;
