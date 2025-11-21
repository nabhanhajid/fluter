import 'package:flutter/foundation.dart';
import '../models/destination_model.dart';

class FavoriteProvider with ChangeNotifier {
  final List<Destination> _favorites = [];

  List<Destination> get favorites => List.unmodifiable(_favorites);

  void toggleFavorite(Destination dest) {
    if (_favorites.any((d) => d.id == dest.id)) {
      _favorites.removeWhere((d) => d.id == dest.id);
    } else {
      _favorites.add(dest);
    }
    notifyListeners();
  }

  bool isFavorite(String id) => _favorites.any((d) => d.id == id);

  void clear() {
    _favorites.clear();
    notifyListeners();
  }
}
