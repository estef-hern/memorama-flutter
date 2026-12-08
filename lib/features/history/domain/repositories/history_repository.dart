import '../entities/game_history_entity.dart';

abstract class HistoryRepository {
  Future<int> saveGame(GameHistoryEntity game);
  Future<List<GameHistoryEntity>> getHistory();
  Future<int> deleteGame(int id);
  Future<int> clearHistory();
}