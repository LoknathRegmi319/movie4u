import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/tv_model.dart';
import '../services/tv_service.dart';

final tvServiceProvider = Provider((ref) => TvService());

final trendingTvProvider = FutureProvider<List<TvShow>>((ref) {
  return ref.read(tvServiceProvider).getTrendingTv();
});

final popularTvProvider = FutureProvider<List<TvShow>>((ref) {
  return ref.read(tvServiceProvider).getPopularTv();
});

final topRatedTvProvider = FutureProvider<List<TvShow>>((ref) {
  return ref.read(tvServiceProvider).getTopRatedTv();
});
