import '../../domain/entities/game_history_entity.dart';
import '../../domain/repositories/history_repository.dart';
import '../datasources/history_database.dart';
import '../models/game_history_model.dart';

class HistoryRepositoryImpl implements HistoryRepository {
  final HistoryDatabase database;

  HistoryRepositoryImpl(this.database);

  @override
  Future<int> saveGame(GameHistoryEntity game) async {
    final db = await database.database;

    final model = GameHistoryModel(
      category: game.category,
      difficulty: game.difficulty,
      moves: game.moves,
      playedAt: game.playedAt,
    );

    return db.insert('game_history', model.toMap());
  }

  @override
  Future<List<GameHistoryEntity>> getHistory() async {
    final db = await database.database;

    final result = await db.query(
      'game_history',
      orderBy: 'playedAt DESC',
    );

    return result.map(GameHistoryModel.fromMap).toList();
  }

  @override
  Future<int> deleteGame(int id) async {
    final db = await database.database;

    return db.delete(
      'game_history',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  @override
  Future<int> clearHistory() async {
    final db = await database.database;

    return db.delete('game_history');
  }
}