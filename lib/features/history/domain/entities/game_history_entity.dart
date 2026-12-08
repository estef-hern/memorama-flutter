class GameHistoryEntity {
  final int? id;
  final String category;
  final String difficulty;
  final int moves;
  final DateTime playedAt;

  const GameHistoryEntity({
    this.id,
    required this.category,
    required this.difficulty,
    required this.moves,
    required this.playedAt,
  });
}