import 'package:flutter/material.dart';
import '../models/movie.dart';

class FavoritesProvider extends ChangeNotifier {
  final List<Movie> favoriteMovies = [];

  void addFavorite(Movie movie) {
    favoriteMovies.add(movie);
    notifyListeners();
  }

  void removeFavorite(Movie movie) {
    favoriteMovies.removeWhere((item) => item.id == movie.id);
    notifyListeners();
  }

  bool isFavorite(Movie movie) {
    return favoriteMovies.any((item) => item.id == movie.id);
  }

  void toggleFavorite(Movie movie) {
    if (isFavorite(movie)) {
      removeFavorite(movie);
    } else {
      addFavorite(movie);
    }
  }
}