import 'package:mobx/mobx.dart';
import '../../domain/entities/game_history_entity.dart';
import '../../domain/use_cases/save_game_history.dart';
import '../../domain/use_cases/get_game_history.dart';
import '../../domain/use_cases/delete_game_history.dart';
import '../../domain/use_cases/clear_game_history.dart';

part 'history_viewmodel.g.dart';

abstract class HistoryViewModelBase with Store {
  final SaveGameHistory saveGameHistory;
  final GetGameHistory getGameHistory;
  final DeleteGameHistory deleteGameHistory;
  final ClearGameHistory clearGameHistory;

  HistoryViewModelBase({
    required this.saveGameHistory,
    required this.getGameHistory,
    required this.deleteGameHistory,
    required this.clearGameHistory,
  });

  @observable
  ObservableList<GameHistoryEntity> history =
  ObservableList<GameHistoryEntity>();

  @observable
  bool isLoading = false;

  @observable
  String? errorMessage;

  @action
  Future<void> loadHistory() async {
    isLoading = true;
    errorMessage = null;

    try {
      final result = await getGameHistory();
      history = ObservableList.of(result);
    } catch (e) {
      errorMessage = 'No se pudo cargar el historial.';
    } finally {
      isLoading = false;
    }
  }

  @action
  Future<void> saveGame(GameHistoryEntity game) async {
    try {
      await saveGameHistory(game);
      await loadHistory();
    } catch (e) {
      errorMessage = 'No se pudo guardar la partida.';
    }
  }

  @action
  Future<void> deleteGame(int id) async {
    try {
      await deleteGameHistory(id);
      await loadHistory();
    } catch (e) {
      errorMessage = 'No se pudo eliminar la partida.';
    }
  }

  @action
  Future<void> clearHistory() async {
    try {
      await clearGameHistory();
      history.clear();
    } catch (e) {
      errorMessage = 'No se pudo borrar el historial.';
    }
  }
}

class HistoryViewModel = HistoryViewModelBase with _$HistoryViewModel;