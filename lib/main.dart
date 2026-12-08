import 'package:flutter/material.dart';
import 'core/di/injection.dart';
import 'features/memorama/presentation/screens/home_screen.dart';
import 'features/memorama/presentation/viewmodels/game_viewmodel.dart';

void main() {
  setupDependencies();
  runApp(const MemoramaApp());
}

class MemoramaApp extends StatelessWidget {
  const MemoramaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Memorama',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
        ),
        useMaterial3: true,
      ),
      home: HomeScreen(
        viewModel: getIt<GameViewModel>(),
      ),
    );
  }
}