import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:memorama/features/history/presentation/screens/history_screen.dart';
import '../../../history/presentation/viewmodels/history_viewmodel.dart';
import '../viewmodels/game_viewmodel.dart';
import 'category_screen.dart';

class HomeScreen extends StatelessWidget {
  final GameViewModel viewModel;

  const HomeScreen({
    super.key,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenHeight < 650 || screenWidth < 360;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(isSmallScreen ? 16 : 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.extension,
                  size: isSmallScreen ? 75 : 100,
                  color: Colors.teal,
                ),
                SizedBox(height: isSmallScreen ? 12 : 20),
                Text(
                  'MEMORAMA',
                  style: TextStyle(
                    fontSize: isSmallScreen ? 30 : 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal,
                  ),
                ),
                SizedBox(height: isSmallScreen ? 8 : 12),
                Text(
                  '¡Pon a prueba tu memoria!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: isSmallScreen ? 16 : 18,
                  ),
                ),
                SizedBox(height: isSmallScreen ? 28 : 40),
                SizedBox(
                  width: 190,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CategoryScreen(
                            viewModel: viewModel,
                          ),
                        ),
                      );
                    },
                    child: const Text(
                      'Jugar',
                      style: TextStyle(fontSize: 22),
                    ),
                  ),
                ),
                SizedBox(height: isSmallScreen ? 12 : 15),
                SizedBox(
                  width: 190,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => HistoryScreen(
                            viewModel: GetIt.instance<HistoryViewModel>(),
                          ),
                        ),
                      );
                    },
                    child: const Text(
                      'Historial',
                      style: TextStyle(fontSize: 22),
                    ),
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
