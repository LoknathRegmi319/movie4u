import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/api_client.dart';
import '../models/movie_model.dart';
import '../services/movie_service.dart';

final movieServiceProvider = Provider((ref) => MovieService());

final trendingMoviesProvider = FutureProvider<List<Movie>>((ref) {
  return ref.read(movieServiceProvider).getTrending();
});

final popularMoviesProvider = FutureProvider<List<Movie>>((ref) {
  return ref.read(movieServiceProvider).getPopular();
});

final nowPlayingProvider = FutureProvider<List<Movie>>((ref) {
  return ref.read(movieServiceProvider).getNowPlaying();
});

final searchQueryProvider = StateProvider<String>((ref) => '');

final searchResultsProvider = FutureProvider<List<Movie>>((ref) {
  final query = ref.watch(searchQueryProvider);
  if (query.trim().isEmpty) return Future.value([]);
  return ref.read(movieServiceProvider).searchMovies(query.trim());
});

final recommendationsProvider =
    FutureProvider.family<List<Movie>, int>((ref, id) async {
  final res = await ApiClient.instance.get('/movie/$id/recommendations');
  return (res.data['results'] as List).map((e) => Movie.fromJson(e)).toList();
});
