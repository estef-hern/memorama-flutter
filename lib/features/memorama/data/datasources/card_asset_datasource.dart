import 'package:flutter/services.dart';
import '../../domain/entities/category_entity.dart';

class CardAssetDatasource {
  Future<List<String>> getImages(CategoryEntity category) async {
    final String folder = switch (category) {
      CategoryEntity.peces => 'peces',
      CategoryEntity.flores => 'flores',
      CategoryEntity.frutas => 'frutas',
      CategoryEntity.banderas => 'banderas',
    };

    final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);

    return manifest.listAssets()
        .where(
          (path) =>
      path.startsWith('assets/images/$folder/') &&
          path.endsWith('.png'),
    )
        .toList();
  }
}