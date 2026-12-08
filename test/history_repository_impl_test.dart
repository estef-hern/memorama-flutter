import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:path/path.dart';

import 'package:memorama/features/history/data/datasources/history_database.dart';
import 'package:memorama/features/history/data/repositories/history_repository_impl.dart';
import 'package:memorama/features/history/domain/entities/game_history_entity.dart';

void main() {
  late Directory tempDirectory;
  late String databasePath;
  late HistoryDatabase database;
  late HistoryRepositoryImpl repository;

  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  setUp(() async {
    tempDirectory = await Directory.systemTemp.createTemp('memorama_test_');
    databasePath = join(tempDirectory.path, 'test_history.db');
    database = HistoryDatabase.forTesting(databasePath);
    repository = HistoryRepositoryImpl(database);
  });

  tearDown(() async {
    await database.close();
    await tempDirectory.delete(recursive: true);
  });

  GameHistoryEntity createGame({
    String category = 'peces',
    String difficulty = 'basico',
    int moves = 10,
    DateTime? playedAt,
  }) {
    return GameHistoryEntity(
      category: category,
      difficulty: difficulty,
      moves: moves,
      playedAt: playedAt ?? DateTime(2026, 12, 1),
    );
  }

  test('Guarda una partida y devuelve su ID', () async {
    final game = createGame();

    final id = await repository.saveGame(game);

    expect(id, greaterThan(0));
  });

  test('Consulta las partidas guardadas', () async {
    await repository.saveGame(createGame());

    final history = await repository.getHistory();

    expect(history.length, 1);
    expect(history.first.category, 'peces');
    expect(history.first.difficulty, 'basico');
    expect(history.first.moves, 10);
  });

  test('Elimina una partida por su ID', () async {
    final id = await repository.saveGame(createGame());
    await repository.saveGame(createGame(category: 'flores'));

    final deleted = await repository.deleteGame(id);
    final history = await repository.getHistory();

    expect(deleted, 1);
    expect(history.length, 1);
    expect(history.first.category, 'flores');
  });

  test('Borra todo el historial', () async {
    await repository.saveGame(createGame());
    await repository.saveGame(createGame(category: 'frutas'));

    final deleted = await repository.clearHistory();
    final history = await repository.getHistory();

    expect(deleted, 2);
    expect(history, isEmpty);
  });

  test('Mantiene los datos al cerrar y volver a abrir la base', () async {
    await repository.saveGame(createGame(moves: 14));

    await database.close();

    database = HistoryDatabase.forTesting(databasePath);
    repository = HistoryRepositoryImpl(database);

    final history = await repository.getHistory();

    expect(history.length, 1);
    expect(history.first.moves, 14);
  });

  test('Ordena el historial del más reciente al más antiguo', () async {
    await repository.saveGame(
      createGame(playedAt: DateTime(2026, 11, 1)),
    );
    await repository.saveGame(
      createGame(
        category: 'flores',
        playedAt: DateTime(2026, 12, 1),
      ),
    );

    final history = await repository.getHistory();

    expect(history.first.category, 'flores');
    expect(history.last.category, 'peces');
  });
}
