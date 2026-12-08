import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:memorama/core/di/injection.dart';

import 'package:memorama/features/memorama/domain/entities/card_entity.dart';
import 'package:memorama/features/memorama/domain/entities/category_entity.dart';
import 'package:memorama/features/memorama/domain/entities/difficulty_entity.dart';
import 'package:memorama/features/memorama/domain/repositories/game_repository.dart';
import 'package:memorama/features/memorama/domain/use_cases/create_game.dart';
import 'package:memorama/features/memorama/domain/use_cases/check_pair.dart';
import 'package:memorama/features/memorama/presentation/screens/home_screen.dart';
import 'package:memorama/features/memorama/presentation/screens/result_screen.dart';
import 'package:memorama/features/memorama/presentation/viewmodels/game_viewmodel.dart';

import 'package:memorama/features/history/domain/entities/game_history_entity.dart';
import 'package:memorama/features/history/domain/repositories/history_repository.dart';
import 'package:memorama/features/history/domain/use_cases/save_game_history.dart';
import 'package:memorama/features/history/domain/use_cases/get_game_history.dart';
import 'package:memorama/features/history/domain/use_cases/delete_game_history.dart';
import 'package:memorama/features/history/domain/use_cases/clear_game_history.dart';
import 'package:memorama/features/history/presentation/screens/history_screen.dart';
import 'package:memorama/features/history/presentation/viewmodels/history_viewmodel.dart';

void main() {
  setUp(() {
    getIt.reset();
    setupDependencies();
  });

  testWidgets('La pantalla de inicio muestra sus elementos', (
      WidgetTester tester,
      ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: HomeScreen(
          viewModel: getIt<GameViewModel>(),
        ),
      ),
    );

    expect(find.text('MEMORAMA'), findsOneWidget);
    expect(find.text('¡Pon a prueba tu memoria!'), findsOneWidget);
    expect(find.text('Jugar'), findsOneWidget);
    expect(find.text('Historial'), findsOneWidget);
  });

  late GameViewModel viewModel;

  setUp(() {
    viewModel = GameViewModel(
      CreateGame(TestGameRepository()),
      CheckPair(),
    );
  });

  test('startGame genera las cartas y reinicia los contadores', () async {
    viewModel.moves = 5;
    viewModel.matchedPairs = 2;

    await viewModel.startGame(
      category: CategoryEntity.peces,
      difficulty: DifficultyEntity.basico,
    );

    expect(viewModel.cards.length, 8);
    expect(viewModel.moves, 0);
    expect(viewModel.matchedPairs, 0);
    expect(viewModel.isGameOver, false);
  });

  test('Al revelar dos cartas iguales aumenta movimientos y parejas', () async {
    await viewModel.startGame(
      category: CategoryEntity.peces,
      difficulty: DifficultyEntity.basico,
    );

    await viewModel.flipCard(0);
    await viewModel.flipCard(1);

    expect(viewModel.cards[0].isMatched, true);
    expect(viewModel.cards[1].isMatched, true);
    expect(viewModel.moves, 1);
    expect(viewModel.matchedPairs, 1);
    expect(viewModel.isGameOver, false);
  });

  test('Al encontrar todas las parejas termina la partida', () async {
    await viewModel.startGame(
      category: CategoryEntity.peces,
      difficulty: DifficultyEntity.basico,
    );

    for (var i = 0; i < 8; i += 2) {
      await viewModel.flipCard(i);
      await viewModel.flipCard(i + 1);
    }

    expect(viewModel.matchedPairs, 4);
    expect(viewModel.moves, 4);
    expect(viewModel.isGameOver, true);
  });

  testWidgets('ResultScreen muestra el resultado y sus botones', (
      WidgetTester tester,
      ) async {
    getIt.unregister<HistoryViewModel>();

    getIt.registerSingleton<HistoryViewModel>(
      createTestHistoryViewModel(),
    );

    final gameViewModel = GameViewModel(
      CreateGame(TestGameRepository()),
      CheckPair(),
    );

    await tester.pumpWidget(
      MaterialApp(
        home: ResultScreen(
          moves: 12,
          category: CategoryEntity.peces,
          difficulty: DifficultyEntity.basico,
          viewModel: gameViewModel,
        ),
      ),
    );

    await tester.pump();

    expect(find.text('¡Felicidades!'), findsOneWidget);
    expect(find.text('¡Completaste el memorama!'), findsOneWidget);
    expect(find.text('Movimientos: 12'), findsOneWidget);
    expect(find.text('Jugar otra vez'), findsOneWidget);
    expect(find.text('Volver al menú'), findsOneWidget);
    expect(find.text('Ver historial'), findsOneWidget);
  });

  testWidgets('HistoryScreen muestra el mensaje cuando no hay partidas', (
      WidgetTester tester,
      ) async {
    final historyViewModel = createTestHistoryViewModel();

    await tester.pumpWidget(
      MaterialApp(
        home: HistoryScreen(
          viewModel: historyViewModel,
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Historial de partidas'), findsOneWidget);
    expect(find.text('No hay partidas guardadas'), findsOneWidget);
  });

  testWidgets('HistoryScreen muestra las partidas guardadas', (
      WidgetTester tester,
      ) async {
    final historyViewModel = createTestHistoryViewModel();

    await historyViewModel.saveGame(
      GameHistoryEntity(
        id: 1,
        category: 'peces',
        difficulty: 'basico',
        moves: 10,
        playedAt: DateTime(2026, 12, 8, 10, 30),
      ),
    );

    await tester.pumpWidget(
      MaterialApp(
        home: HistoryScreen(
          viewModel: historyViewModel,
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Peces - Basico'), findsOneWidget);
    expect(find.textContaining('Movimientos: 10'), findsOneWidget);
  });

  group('Pruebas adicionales del juego', () {
    late GameViewModel viewModel;

    setUp(() {
      viewModel = GameViewModel(
        CreateGame(TestGameRepository()),
        CheckPair(),
      );
    });

    test('Una carta emparejada no puede seleccionarse nuevamente', () async {
      await viewModel.startGame(
        category: CategoryEntity.peces,
        difficulty: DifficultyEntity.basico,
      );

      await viewModel.flipCard(0);
      await viewModel.flipCard(1);

      final movesBefore = viewModel.moves;

      await viewModel.flipCard(0);

      expect(viewModel.cards[0].isMatched, true);
      expect(viewModel.moves, movesBefore);
      expect(viewModel.matchedPairs, 1);
    });

    test('Las cartas diferentes se ocultan después de dos segundos', () async {
      await viewModel.startGame(
        category: CategoryEntity.peces,
        difficulty: DifficultyEntity.basico,
      );

      await viewModel.flipCard(0);
      await viewModel.flipCard(2);

      expect(viewModel.cards[0].isFlipped, true);
      expect(viewModel.cards[2].isFlipped, true);

      await Future.delayed(const Duration(seconds: 2));

      expect(viewModel.cards[0].isFlipped, false);
      expect(viewModel.cards[2].isFlipped, false);
      expect(viewModel.moves, 1);
    });
  });

  group('Pruebas adicionales del historial', () {
    late TestHistoryRepository repository;
    late HistoryViewModel viewModel;

    setUp(() {
      repository = TestHistoryRepository();

      viewModel = HistoryViewModel(
        saveGameHistory: SaveGameHistory(repository),
        getGameHistory: GetGameHistory(repository),
        deleteGameHistory: DeleteGameHistory(repository),
        clearGameHistory: ClearGameHistory(repository),
      );
    });

    test('Guarda una partida y actualiza el historial', () async {
      await viewModel.saveGame(
        GameHistoryEntity(
          id: 1,
          category: 'peces',
          difficulty: 'basico',
          moves: 10,
          playedAt: DateTime(2026, 12, 8),
        ),
      );

      expect(viewModel.history.length, 1);
      expect(viewModel.history.first.moves, 10);
      expect(viewModel.errorMessage, null);
    });

    test('Elimina una partida del historial', () async {
      await viewModel.saveGame(
        GameHistoryEntity(
          id: 1,
          category: 'peces',
          difficulty: 'basico',
          moves: 10,
          playedAt: DateTime(2026, 12, 8),
        ),
      );

      await viewModel.saveGame(
        GameHistoryEntity(
          id: 2,
          category: 'flores',
          difficulty: 'intermedio',
          moves: 15,
          playedAt: DateTime(2026, 12, 8),
        ),
      );

      await viewModel.deleteGame(1);

      expect(viewModel.history.length, 1);
      expect(viewModel.history.first.id, 2);
    });

    test('Limpia todo el historial', () async {
      await viewModel.saveGame(
        GameHistoryEntity(
          id: 1,
          category: 'peces',
          difficulty: 'basico',
          moves: 10,
          playedAt: DateTime(2026, 12, 8),
        ),
      );

      await viewModel.saveGame(
        GameHistoryEntity(
          id: 2,
          category: 'flores',
          difficulty: 'intermedio',
          moves: 15,
          playedAt: DateTime(2026, 12, 8),
        ),
      );

      await viewModel.clearHistory();

      expect(viewModel.history, isEmpty);
      expect(repository.games, isEmpty);
    });
  });

  group('Pruebas de dificultad y límites', () {
    late GameViewModel viewModel;

    setUp(() {
      viewModel = GameViewModel(
        CreateGame(TestGameRepository()),
        CheckPair(),
      );
    });

    test('Dificultad básica genera 8 cartas', () async {
      await viewModel.startGame(
        category: CategoryEntity.peces,
        difficulty: DifficultyEntity.basico,
      );

      expect(viewModel.cards.length, 8);
    });

    test('Dificultad intermedia genera 12 cartas', () async {
      await viewModel.startGame(
        category: CategoryEntity.peces,
        difficulty: DifficultyEntity.intermedio,
      );

      expect(viewModel.cards.length, 12);
    });

    test('Dificultad avanzada genera 16 cartas', () async {
      await viewModel.startGame(
        category: CategoryEntity.peces,
        difficulty: DifficultyEntity.avanzado,
      );

      expect(viewModel.cards.length, 16);
    });

    test('La partida no termina si quedan parejas sin encontrar', () async {
      await viewModel.startGame(
        category: CategoryEntity.peces,
        difficulty: DifficultyEntity.basico,
      );

      await viewModel.flipCard(0);
      await viewModel.flipCard(1);

      expect(viewModel.matchedPairs, 1);
      expect(viewModel.isGameOver, false);
    });
  });

  group('Pruebas de validación de selección', () {
    late GameViewModel viewModel;

    setUp(() {
      viewModel = GameViewModel(
        CreateGame(TestGameRepository()),
        CheckPair(),
      );
    });

    test('No permite seleccionar nuevamente una carta ya revelada', () async {
      await viewModel.startGame(
        category: CategoryEntity.peces,
        difficulty: DifficultyEntity.basico,
      );

      await viewModel.flipCard(0);

      expect(viewModel.cards[0].isFlipped, true);
      expect(viewModel.moves, 0);

      await viewModel.flipCard(0);

      expect(viewModel.cards[0].isFlipped, true);
      expect(viewModel.moves, 0);
    });

    test('No permite seleccionar una carta ya emparejada', () async {
      await viewModel.startGame(
        category: CategoryEntity.peces,
        difficulty: DifficultyEntity.basico,
      );

      await viewModel.flipCard(0);
      await viewModel.flipCard(1);

      expect(viewModel.cards[0].isMatched, true);
      expect(viewModel.cards[1].isMatched, true);

      await viewModel.flipCard(0);

      expect(viewModel.moves, 1);
      expect(viewModel.matchedPairs, 1);
    });

    test('No permite realizar movimientos después de terminar', () async {
      await viewModel.startGame(
        category: CategoryEntity.peces,
        difficulty: DifficultyEntity.basico,
      );

      for (var i = 0; i < 8; i += 2) {
        await viewModel.flipCard(i);
        await viewModel.flipCard(i + 1);
      }

      final previousMoves = viewModel.moves;

      await viewModel.flipCard(0);

      expect(viewModel.isGameOver, true);
      expect(viewModel.moves, previousMoves);
      expect(viewModel.matchedPairs, 4);
    });
  });

  group('Pruebas de manejo de errores', () {
    late GameViewModel viewModel;

    setUp(() {
      viewModel = GameViewModel(
        CreateGame(FailingGameRepository()),
        CheckPair(),
      );
    });

    test('Gestiona un error al intentar crear una partida', () async {
      await expectLater(
        viewModel.startGame(
          category: CategoryEntity.peces,
          difficulty: DifficultyEntity.basico,
        ),
        throwsException,
      );

      expect(viewModel.cards, isEmpty);
      expect(viewModel.moves, 0);
      expect(viewModel.matchedPairs, 0);
      expect(viewModel.isGameOver, false);
    });

    test('Detecta un índice inválido al seleccionar una carta', () async {
      final testViewModel = GameViewModel(
        CreateGame(TestGameRepository()),
        CheckPair(),
      );

      await testViewModel.startGame(
        category: CategoryEntity.peces,
        difficulty: DifficultyEntity.basico,
      );

      await expectLater(
        testViewModel.flipCard(100),
        throwsRangeError,
      );
    });
  });

  group('Pruebas de manejo de errores del historial', () {
    late HistoryViewModel viewModel;

    setUp(() {
      final repository = FailingHistoryRepository();

      viewModel = HistoryViewModel(
        saveGameHistory: SaveGameHistory(repository),
        getGameHistory: GetGameHistory(repository),
        deleteGameHistory: DeleteGameHistory(repository),
        clearGameHistory: ClearGameHistory(repository),
      );
    });

    test('Gestiona un error al guardar una partida', () async {
      await viewModel.saveGame(
        GameHistoryEntity(
          category: 'peces',
          difficulty: 'basico',
          moves: 10,
          playedAt: DateTime(2026, 12, 8),
        ),
      );

      expect(viewModel.errorMessage, 'No se pudo guardar la partida.');
    });

    test('Gestiona un error al cargar el historial', () async {
      await viewModel.loadHistory();

      expect(viewModel.errorMessage, 'No se pudo cargar el historial.');
      expect(viewModel.isLoading, false);
    });

    test('Gestiona un error al eliminar una partida', () async {
      await viewModel.deleteGame(1);

      expect(viewModel.errorMessage, 'No se pudo eliminar la partida.');
    });

    test('Gestiona un error al limpiar el historial', () async {
      await viewModel.clearHistory();

      expect(viewModel.errorMessage, 'No se pudo borrar el historial.');
    });
  });
}

class FailingHistoryRepository implements HistoryRepository {
  @override
  Future<int> saveGame(GameHistoryEntity game) async {
    throw Exception('Error al guardar');
  }

  @override
  Future<List<GameHistoryEntity>> getHistory() async {
    throw Exception('Error al consultar');
  }

  @override
  Future<int> deleteGame(int id) async {
    throw Exception('Error al eliminar');
  }

  @override
  Future<int> clearHistory() async {
    throw Exception('Error al limpiar');
  }
}

HistoryViewModel createTestHistoryViewModel() {
  final repository = TestHistoryRepository();

  return HistoryViewModel(
    saveGameHistory: SaveGameHistory(repository),
    getGameHistory: GetGameHistory(repository),
    deleteGameHistory: DeleteGameHistory(repository),
    clearGameHistory: ClearGameHistory(repository),
  );
}

class TestGameRepository implements GameRepository {
  @override
  Future<List<CardEntity>> createGame({
    required CategoryEntity category,
    required DifficultyEntity difficulty,
  }) async {
    return List.generate(
      difficulty.pairs * 2,
          (index) => CardEntity(
        id: index,
        imagePath: 'imagen${index ~/ 2}.png',
      ),
    );
  }
}

class FailingGameRepository implements GameRepository {
  @override
  Future<List<CardEntity>> createGame({
    required CategoryEntity category,
    required DifficultyEntity difficulty,
  }) async {
    throw Exception('Error al cargar las cartas');
  }
}

class TestHistoryRepository implements HistoryRepository {
  final List<GameHistoryEntity> games = [];

  @override
  Future<int> saveGame(GameHistoryEntity game) async {
    games.add(
      GameHistoryEntity(
        id: games.length + 1,
        category: game.category,
        difficulty: game.difficulty,
        moves: game.moves,
        playedAt: game.playedAt,
      ),
    );
    return games.length;
  }

  @override
  Future<List<GameHistoryEntity>> getHistory() async {
    return List.from(games.reversed);
  }

  @override
  Future<int> deleteGame(int id) async {
    games.removeWhere((game) => game.id == id);
    return 1;
  }

  @override
  Future<int> clearHistory() async {
    final count = games.length;
    games.clear();
    return count;
  }
}

