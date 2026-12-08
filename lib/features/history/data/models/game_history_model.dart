import '../../domain/entities/game_history_entity.dart';

class GameHistoryModel extends GameHistoryEntity {
  const GameHistoryModel({
    super.id,
    required super.category,
    required super.difficulty,
    required super.moves,
    required super.playedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'category': category,
      'difficulty': difficulty,
      'moves': moves,
      'playedAt': playedAt.toIso8601String(),
    };
  }

  factory GameHistoryModel.fromMap(Map<String, dynamic> map) {
    return GameHistoryModel(
      id: map['id'] as int?,
      category: map['category'] as String,
      difficulty: map['difficulty'] as String,
      moves: map['moves'] as int,
      playedAt: DateTime.parse(map['playedAt'] as String),
    );
  }
}