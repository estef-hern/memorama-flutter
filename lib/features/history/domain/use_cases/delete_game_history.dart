import '../repositories/history_repository.dart';

class DeleteGameHistory {
  final HistoryRepository repository;

  DeleteGameHistory(this.repository);

  Future<int> call(int id) {
    return repository.deleteGame(id);
  }
}