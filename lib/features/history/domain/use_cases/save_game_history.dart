import '../entities/game_history_entity.dart';
import '../repositories/history_repository.dart';

class SaveGameHistory {
  final HistoryRepository repository;

  SaveGameHistory(this.repository);

  Future<int> call(GameHistoryEntity game) {
    return repository.saveGame(game);
  }
}