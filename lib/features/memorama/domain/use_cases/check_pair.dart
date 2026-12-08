import '../entities/card_entity.dart';

class CheckPair {
  bool call(CardEntity first, CardEntity second) {
    return first.imagePath == second.imagePath;
  }
}