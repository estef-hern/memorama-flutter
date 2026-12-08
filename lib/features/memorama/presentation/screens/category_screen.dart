import 'package:flutter/material.dart';
import '../../domain/entities/category_entity.dart';
import '../viewmodels/game_viewmodel.dart';
import 'difficulty_screen.dart';


class CategoryScreen extends StatelessWidget {
  final GameViewModel viewModel;

  const CategoryScreen({
    super.key,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    final isLandscape = MediaQuery.of(context).orientation ==
        Orientation.landscape;

    final padding = isLandscape ? 8.0 : 20.0;
    final spacing = isLandscape ? 20.0 : 16.0;
    final iconSize = isLandscape ? 30.0 : 60.0;
    final titleSize = isLandscape ? 17.0 : 22.0;
    final contentSpacing = isLandscape ? 4.0 : 12.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Selecciona una categoría'),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(padding),
        child: isLandscape
            ? Center(
          child: SizedBox(
            width: 500,
            child: GridView.count(
              shrinkWrap: true,
              crossAxisCount: 2,
              crossAxisSpacing: 20,
              mainAxisSpacing: 12,
              childAspectRatio: 2.4,
              children: [
                _buildCategoryCard(
                  context,
                  'Peces',
                  Icons.water,
                  CategoryEntity.peces,
                  iconSize,
                  titleSize,
                  contentSpacing,
                  isLandscape,
                ),
                _buildCategoryCard(
                  context,
                  'Flores',
                  Icons.local_florist,
                  CategoryEntity.flores,
                  iconSize,
                  titleSize,
                  contentSpacing,
                  isLandscape,
                ),
                _buildCategoryCard(
                  context,
                  'Frutas',
                  Icons.apple,
                  CategoryEntity.frutas,
                  iconSize,
                  titleSize,
                  contentSpacing,
                  isLandscape,
                ),
                _buildCategoryCard(
                  context,
                  'Banderas',
                  Icons.flag,
                  CategoryEntity.banderas,
                  iconSize,
                  titleSize,
                  contentSpacing,
                  isLandscape,
                ),
              ],
            ),
          ),
        )
            : GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: spacing,
          mainAxisSpacing: spacing,
          childAspectRatio: 1.0,
          children: [
            _buildCategoryCard(
              context,
              'Peces',
              Icons.water,
              CategoryEntity.peces,
              iconSize,
              titleSize,
              contentSpacing,
              isLandscape,
            ),
            _buildCategoryCard(
              context,
              'Flores',
              Icons.local_florist,
              CategoryEntity.flores,
              iconSize,
              titleSize,
              contentSpacing,
              isLandscape,
            ),
            _buildCategoryCard(
              context,
              'Frutas',
              Icons.apple,
              CategoryEntity.frutas,
              iconSize,
              titleSize,
              contentSpacing,
              isLandscape,
            ),
            _buildCategoryCard(
              context,
              'Banderas',
              Icons.flag,
              CategoryEntity.banderas,
              iconSize,
              titleSize,
              contentSpacing,
              isLandscape,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryCard(
      BuildContext context,
      String title,
      IconData icon,
      CategoryEntity category,
      double iconSize,
      double titleSize,
      double contentSpacing,
      bool isLandscape,
      ) {
    return Center(
      child: SizedBox(
        width: isLandscape ? 220 : double.infinity,
        height: isLandscape ? 100 : double.infinity,
        child: Card(
          elevation: 5,
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DifficultyScreen(
                    category: category,
                    viewModel: viewModel,
                  ),
                ),
              );
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  size: iconSize,
                  color: Colors.teal,
                ),
                SizedBox(height: contentSpacing),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: titleSize,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
