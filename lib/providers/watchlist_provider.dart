import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/movie_model.dart';

class WatchlistNotifier extends StateNotifier<List<Movie>> {
  final Box<Movie> _box;

  WatchlistNotifier(this._box) : super(_box.values.toList());

  void addMovie(Movie movie) {
    if (!state.any((m) => m.id == movie.id && m.type == movie.type)) {
      _box.put('${movie.type}_${movie.id}', movie);
      state = [...state, movie];
    }
  }

  void removeMovie(int id) {
    _box.delete('movie_$id');
    _box.delete('tv_$id');
    state = state.where((m) => m.id != id).toList();
  }

  void clearAll() {
    _box.clear();
    state = [];
  }

  bool isInWatchlist(int id) => state.any((m) => m.id == id);
}

final watchlistProvider =
    StateNotifierProvider<WatchlistNotifier, List<Movie>>((ref) {
  final box = Hive.box<Movie>('watchlist');
  return WatchlistNotifier(box);
});
