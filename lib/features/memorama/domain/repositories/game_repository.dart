import '../entities/card_entity.dart';
import '../entities/category_entity.dart';
import '../entities/difficulty_entity.dart';

abstract class GameRepository {
  Future<List<CardEntity>> createGame({
    required CategoryEntity category,
    required DifficultyEntity difficulty,
  });
}