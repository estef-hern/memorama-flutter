import '../entities/card_entity.dart';
import '../entities/category_entity.dart';
import '../entities/difficulty_entity.dart';
import '../repositories/game_repository.dart';

class CreateGame {
  final GameRepository repository;

  CreateGame(this.repository);

  Future<List<CardEntity>> call({
    required CategoryEntity category,
    required DifficultyEntity difficulty,
  }) {
    return repository.createGame(
      category: category,
      difficulty: difficulty,
    );
  }
}