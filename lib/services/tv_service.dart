import '../core/api_client.dart';
import '../models/tv_model.dart';

class TvService {
  Future<List<TvShow>> getTrendingTv() async {
    final res = await ApiClient.instance.get('/trending/tv/week');
    return (res.data['results'] as List)
        .map((e) => TvShow.fromJson(e))
        .toList();
  }

  Future<List<TvShow>> getPopularTv() async {
    final res = await ApiClient.instance.get('/tv/popular');
    return (res.data['results'] as List)
        .map((e) => TvShow.fromJson(e))
        .toList();
  }

  Future<List<TvShow>> getTopRatedTv() async {
    final res = await ApiClient.instance.get('/tv/top_rated');
    return (res.data['results'] as List)
        .map((e) => TvShow.fromJson(e))
        .toList();
  }

  Future<Map<String, dynamic>> getTvDetail(int id) async {
    final res = await ApiClient.instance.get(
      '/tv/$id',
      queryParameters: {'append_to_response': 'credits,videos'},
    );
    return res.data;
  }
}
