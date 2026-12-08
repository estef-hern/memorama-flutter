class CardEntity {
  final int id;
  final String imagePath;
  final bool isFlipped;
  final bool isMatched;

  const CardEntity({
    required this.id,
    required this.imagePath,
    this.isFlipped = false,
    this.isMatched = false,
  });

  CardEntity copyWith({
    bool? isFlipped,
    bool? isMatched,
  }) {
    return CardEntity(
      id: id,
      imagePath: imagePath,
      isFlipped: isFlipped ?? this.isFlipped,
      isMatched: isMatched ?? this.isMatched,
    );
  }
}