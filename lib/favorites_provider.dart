import 'package:flutter/material.dart';

class FavoritePlace {
  final String title;
  final String duration;
  final String price;
  final String rating;
  final String image;
  final String location;
  final String category;
  final String description;
  final String history;

  FavoritePlace({
    required this.title,
    required this.duration,
    required this.price,
    required this.rating,
    required this.image,
    required this.location,
    required this.category,
    required this.description,
    required this.history,
  });

  Map<String, String> toMap() {
    return {
      'title': title,
      'duration': duration,
      'price': price,
      'rating': rating,
      'image': image,
      'location': location,
      'category': category,
      'description': description,
      'history': history,
    };
  }
}

class FavoritesProvider extends ChangeNotifier {
  final List<FavoritePlace> _favorites = [];

  List<FavoritePlace> get favorites => _favorites;

  int get favoritesCount => _favorites.length;

  bool isFavorite(String title) {
    return _favorites.any((place) => place.title == title);
  }

  void toggleFavorite(FavoritePlace place) {
    final index = _favorites.indexWhere((p) => p.title == place.title);

    if (index >= 0) {
      _favorites.removeAt(index);
    } else {
      _favorites.add(place);
    }

    notifyListeners();
  }

  void removeFavorite(int index) {
    if (index >= 0 && index < _favorites.length) {
      _favorites.removeAt(index);
      notifyListeners();
    }
  }

  void addFavoriteBack(int index, FavoritePlace place) {
    if (index >= 0 && index <= _favorites.length) {
      _favorites.insert(index, place);
      notifyListeners();
    }
  }
}
