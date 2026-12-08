// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_viewmodel.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$GameViewModel on GameViewModelBase, Store {
  late final _$cardsAtom = Atom(
    name: 'GameViewModelBase.cards',
    context: context,
  );

  @override
  ObservableList<CardEntity> get cards {
    _$cardsAtom.reportRead();
    return super.cards;
  }

  @override
  set cards(ObservableList<CardEntity> value) {
    _$cardsAtom.reportWrite(value, super.cards, () {
      super.cards = value;
    });
  }

  late final _$movesAtom = Atom(
    name: 'GameViewModelBase.moves',
    context: context,
  );

  @override
  int get moves {
    _$movesAtom.reportRead();
    return super.moves;
  }

  @override
  set moves(int value) {
    _$movesAtom.reportWrite(value, super.moves, () {
      super.moves = value;
    });
  }

  late final _$matchedPairsAtom = Atom(
    name: 'GameViewModelBase.matchedPairs',
    context: context,
  );

  @override
  int get matchedPairs {
    _$matchedPairsAtom.reportRead();
    return super.matchedPairs;
  }

  @override
  set matchedPairs(int value) {
    _$matchedPairsAtom.reportWrite(value, super.matchedPairs, () {
      super.matchedPairs = value;
    });
  }

  late final _$isGameOverAtom = Atom(
    name: 'GameViewModelBase.isGameOver',
    context: context,
  );

  @override
  bool get isGameOver {
    _$isGameOverAtom.reportRead();
    return super.isGameOver;
  }

  @override
  set isGameOver(bool value) {
    _$isGameOverAtom.reportWrite(value, super.isGameOver, () {
      super.isGameOver = value;
    });
  }

  late final _$startGameAsyncAction = AsyncAction(
    'GameViewModelBase.startGame',
    context: context,
  );

  @override
  Future<void> startGame({
    required CategoryEntity category,
    required DifficultyEntity difficulty,
  }) {
    return _$startGameAsyncAction.run(
      () => super.startGame(category: category, difficulty: difficulty),
    );
  }

  late final _$flipCardAsyncAction = AsyncAction(
    'GameViewModelBase.flipCard',
    context: context,
  );

  @override
  Future<void> flipCard(int index) {
    return _$flipCardAsyncAction.run(() => super.flipCard(index));
  }

  @override
  String toString() {
    return '''
cards: ${cards},
moves: ${moves},
matchedPairs: ${matchedPairs},
isGameOver: ${isGameOver}
    ''';
  }
}
