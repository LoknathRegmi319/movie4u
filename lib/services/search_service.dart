import '../core/api_client.dart';
import '../models/movie_model.dart';
import '../models/tv_model.dart';

class SearchService {
  Future<List<Movie>> searchMovies(String query) async {
    final res = await ApiClient.instance.get(
      '/search/movie',
      queryParameters: {'query': query},
    );
    return (res.data['results'] as List).map((e) => Movie.fromJson(e)).toList();
  }

  Future<List<TvShow>> searchTv(String query) async {
    final res = await ApiClient.instance.get(
      '/search/tv',
      queryParameters: {'query': query},
    );
    return (res.data['results'] as List)
        .map((e) => TvShow.fromJson(e))
        .toList();
  }
}
