import '../../domain/entities/card_entity.dart';
import '../../domain/entities/category_entity.dart';
import '../../domain/entities/difficulty_entity.dart';
import '../../domain/repositories/game_repository.dart';
import '../datasources/card_asset_datasource.dart';

class GameRepositoryImpl implements GameRepository {
  final CardAssetDatasource datasource;

  GameRepositoryImpl(this.datasource);

  @override
  Future<List<CardEntity>> createGame({
    required CategoryEntity category,
    required DifficultyEntity difficulty,
  }) async {
    final images = await datasource.getImages(category);
    if (images.length < difficulty.pairs) {
      throw Exception('No hay suficientes imágenes para esta dificultad.');
    }
    images.shuffle();
    final selectedImages = images.take(difficulty.pairs).toList();

    final cards = <CardEntity>[];
    var id = 0;

    for (final image in selectedImages) {
      cards.add(CardEntity(id: id++, imagePath: image));
      cards.add(CardEntity(id: id++, imagePath: image));
    }

    cards.shuffle();

    return cards;
  }
}