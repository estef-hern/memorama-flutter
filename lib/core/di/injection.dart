import 'package:get_it/get_it.dart';

import '../../features/memorama/data/datasources/card_asset_datasource.dart';
import '../../features/memorama/data/repositories/game_repository_impl.dart';
import '../../features/memorama/domain/repositories/game_repository.dart';
import '../../features/memorama/domain/use_cases/create_game.dart';
import '../../features/memorama/domain/use_cases/check_pair.dart';
import '../../features/memorama/presentation/viewmodels/game_viewmodel.dart';

import '../../features/history/data/datasources/history_database.dart';
import '../../features/history/data/repositories/history_repository_impl.dart';
import '../../features/history/domain/repositories/history_repository.dart';
import '../../features/history/domain/use_cases/save_game_history.dart';
import '../../features/history/domain/use_cases/get_game_history.dart';
import '../../features/history/domain/use_cases/delete_game_history.dart';
import '../../features/history/domain/use_cases/clear_game_history.dart';
import '../../features/history/presentation/viewmodels/history_viewmodel.dart';

final GetIt getIt = GetIt.instance;

void setupDependencies() {
  getIt.registerLazySingleton<CardAssetDatasource>(
        () => CardAssetDatasource(),
  );

  getIt.registerLazySingleton<GameRepository>(
        () => GameRepositoryImpl(getIt<CardAssetDatasource>()),
  );

  getIt.registerLazySingleton<CreateGame>(
        () => CreateGame(getIt<GameRepository>()),
  );

  getIt.registerLazySingleton<CheckPair>(
        () => CheckPair(),
  );

  getIt.registerFactory<GameViewModel>(
        () => GameViewModel(
      getIt<CreateGame>(),
      getIt<CheckPair>(),
    ),
  );

  getIt.registerLazySingleton<HistoryDatabase>(
        () => HistoryDatabase.instance,
  );

  getIt.registerLazySingleton<HistoryRepository>(
        () => HistoryRepositoryImpl(getIt<HistoryDatabase>()),
  );

  getIt.registerLazySingleton<SaveGameHistory>(
        () => SaveGameHistory(getIt<HistoryRepository>()),
  );

  getIt.registerLazySingleton<GetGameHistory>(
        () => GetGameHistory(getIt<HistoryRepository>()),
  );

  getIt.registerLazySingleton<DeleteGameHistory>(
        () => DeleteGameHistory(getIt<HistoryRepository>()),
  );

  getIt.registerLazySingleton<ClearGameHistory>(
        () => ClearGameHistory(getIt<HistoryRepository>()),
  );

  getIt.registerFactory<HistoryViewModel>(
        () => HistoryViewModel(
      saveGameHistory: getIt<SaveGameHistory>(),
      getGameHistory: getIt<GetGameHistory>(),
      deleteGameHistory: getIt<DeleteGameHistory>(),
      clearGameHistory: getIt<ClearGameHistory>(),
    ),
  );
}