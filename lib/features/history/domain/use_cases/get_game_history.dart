import '../entities/game_history_entity.dart';
import '../repositories/history_repository.dart';

class GetGameHistory {
  final HistoryRepository repository;

  GetGameHistory(this.repository);

  Future<List<GameHistoryEntity>> call() {
    return repository.getHistory();
  }
}