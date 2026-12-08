// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'history_viewmodel.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$HistoryViewModel on HistoryViewModelBase, Store {
  late final _$historyAtom = Atom(
    name: 'HistoryViewModelBase.history',
    context: context,
  );

  @override
  ObservableList<GameHistoryEntity> get history {
    _$historyAtom.reportRead();
    return super.history;
  }

  @override
  set history(ObservableList<GameHistoryEntity> value) {
    _$historyAtom.reportWrite(value, super.history, () {
      super.history = value;
    });
  }

  late final _$isLoadingAtom = Atom(
    name: 'HistoryViewModelBase.isLoading',
    context: context,
  );

  @override
  bool get isLoading {
    _$isLoadingAtom.reportRead();
    return super.isLoading;
  }

  @override
  set isLoading(bool value) {
    _$isLoadingAtom.reportWrite(value, super.isLoading, () {
      super.isLoading = value;
    });
  }

  late final _$errorMessageAtom = Atom(
    name: 'HistoryViewModelBase.errorMessage',
    context: context,
  );

  @override
  String? get errorMessage {
    _$errorMessageAtom.reportRead();
    return super.errorMessage;
  }

  @override
  set errorMessage(String? value) {
    _$errorMessageAtom.reportWrite(value, super.errorMessage, () {
      super.errorMessage = value;
    });
  }

  late final _$loadHistoryAsyncAction = AsyncAction(
    'HistoryViewModelBase.loadHistory',
    context: context,
  );

  @override
  Future<void> loadHistory() {
    return _$loadHistoryAsyncAction.run(() => super.loadHistory());
  }

  late final _$saveGameAsyncAction = AsyncAction(
    'HistoryViewModelBase.saveGame',
    context: context,
  );

  @override
  Future<void> saveGame(GameHistoryEntity game) {
    return _$saveGameAsyncAction.run(() => super.saveGame(game));
  }

  late final _$deleteGameAsyncAction = AsyncAction(
    'HistoryViewModelBase.deleteGame',
    context: context,
  );

  @override
  Future<void> deleteGame(int id) {
    return _$deleteGameAsyncAction.run(() => super.deleteGame(id));
  }

  late final _$clearHistoryAsyncAction = AsyncAction(
    'HistoryViewModelBase.clearHistory',
    context: context,
  );

  @override
  Future<void> clearHistory() {
    return _$clearHistoryAsyncAction.run(() => super.clearHistory());
  }

  @override
  String toString() {
    return '''
history: ${history},
isLoading: ${isLoading},
errorMessage: ${errorMessage}
    ''';
  }
}
