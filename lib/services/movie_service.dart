import '../core/api_client.dart';
import '../models/movie_model.dart';

class MovieService {
  Future<List<Movie>> getTrending() async {
    final res = await ApiClient.instance.get('/trending/movie/week');
    return (res.data['results'] as List).map((e) => Movie.fromJson(e)).toList();
  }

  Future<List<Movie>> getPopular() async {
    final res = await ApiClient.instance.get('/movie/popular');
    return (res.data['results'] as List).map((e) => Movie.fromJson(e)).toList();
  }

  Future<List<Movie>> getNowPlaying() async {
    final res = await ApiClient.instance.get('/movie/now_playing');
    return (res.data['results'] as List).map((e) => Movie.fromJson(e)).toList();
  }

  Future<Map<String, dynamic>> getMovieDetail(int id) async {
    final res = await ApiClient.instance.get(
      '/movie/$id',
      queryParameters: {'append_to_response': 'credits,videos'},
    );
    return res.data;
  }

  Future<List<Movie>> searchMovies(String query) async {
    final res = await ApiClient.instance.get(
      '/search/movie',
      queryParameters: {'query': query},
    );
    return (res.data['results'] as List).map((e) => Movie.fromJson(e)).toList();
  }
}
