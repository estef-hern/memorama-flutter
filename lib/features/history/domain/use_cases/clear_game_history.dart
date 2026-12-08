import '../repositories/history_repository.dart';

class ClearGameHistory {
  final HistoryRepository repository;

  ClearGameHistory(this.repository);

  Future<int> call() {
    return repository.clearHistory();
  }
}