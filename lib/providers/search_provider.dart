import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/movie_model.dart';
import '../models/tv_model.dart';
import '../services/search_service.dart';

final searchServiceProvider = Provider((ref) => SearchService());

final searchQueryProvider = StateProvider<String>((ref) => '');

final searchMoviesProvider = FutureProvider<List<Movie>>((ref) {
  final query = ref.watch(searchQueryProvider);
  if (query.trim().isEmpty) return Future.value([]);
  return ref.read(searchServiceProvider).searchMovies(query.trim());
});

final searchTvProvider = FutureProvider<List<TvShow>>((ref) {
  final query = ref.watch(searchQueryProvider);
  if (query.trim().isEmpty) return Future.value([]);
  return ref.read(searchServiceProvider).searchTv(query.trim());
});
