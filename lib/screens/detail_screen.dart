import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/api_client.dart';
import '../core/constants.dart';
import '../models/cast_model.dart';
import '../models/movie_model.dart';
import '../providers/movie_provider.dart';
import '../providers/watchlist_provider.dart';

final movieDetailProvider =
    FutureProvider.family<Map<String, dynamic>, int>((ref, id) async {
  final res = await ApiClient.instance.get(
    '/movie/$id',
    queryParameters: {'append_to_response': 'credits,videos'},
  );
  return res.data;
});

class DetailScreen extends ConsumerWidget {
  final int movieId;
  const DetailScreen({super.key, required this.movieId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detail = ref.watch(movieDetailProvider(movieId));
    final recommendations = ref.watch(recommendationsProvider(movieId));
    final isInWatchlist =
        ref.watch(watchlistProvider).any((m) => m.id == movieId);
    final size = MediaQuery.of(context).size;
    final h = size.height;
    final w = size.width.clamp(0.0, 600.0);

    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      body: detail.when(
        data: (data) {
          final cast = (data['credits']['cast'] as List)
              .take(10)
              .map((e) => Cast.fromJson(e))
              .toList();
          final backdropUrl =
              '${AppConstants.backdropBaseUrl}${data['backdrop_path']}';
          final genres = (data['genres'] as List?) ?? [];

          return CustomScrollView(
            slivers: [
              // Backdrop
              SliverAppBar(
                expandedHeight: h * 0.30,
                pinned: true,
                backgroundColor: const Color(0xFF0D0D0D),
                // ✅ Bookmark button add garyo
                actions: [
                  IconButton(
                    icon: Icon(
                      isInWatchlist ? Icons.bookmark : Icons.bookmark_border,
                      color: isInWatchlist ? Colors.redAccent : Colors.white,
                    ),
                    onPressed: () {
                      final movie = Movie(
                        id: data['id'],
                        title: data['title'] ?? '',
                        overview: data['overview'] ?? '',
                        posterPath: data['poster_path'],
                        backdropPath: data['backdrop_path'],
                        voteAverage: (data['vote_average'] ?? 0).toDouble(),
                        releaseDate: data['release_date'] ?? '',
                        genreIds: [],
                      );
                      if (isInWatchlist) {
                        ref
                            .read(watchlistProvider.notifier)
                            .removeMovie(movieId);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Removed from watchlist'),
                            backgroundColor: Colors.grey,
                            duration: Duration(seconds: 1),
                          ),
                        );
                      } else {
                        ref.read(watchlistProvider.notifier).addMovie(movie);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Movie is added to watchlist! 🎬'),
                            backgroundColor: Colors.redAccent,
                            duration: Duration(seconds: 1),
                          ),
                        );
                      }
                    },
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      CachedNetworkImage(
                        imageUrl: backdropUrl,
                        fit: BoxFit.cover,
                        errorWidget: (_, __, ___) =>
                            const Icon(Icons.broken_image, color: Colors.grey),
                      ),
                      const DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Color(0xFF0D0D0D),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data['title'] ?? '',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 16),
                          const SizedBox(width: 4),
                          Text(
                            (data['vote_average'] ?? 0).toStringAsFixed(1),
                            style: const TextStyle(color: Colors.white70),
                          ),
                          const SizedBox(width: 16),
                          const Icon(Icons.calendar_today,
                              color: Colors.grey, size: 14),
                          const SizedBox(width: 4),
                          Text(
                            data['release_date'] ?? '',
                            style: const TextStyle(color: Colors.white54),
                          ),
                          const SizedBox(width: 16),
                          const Icon(Icons.access_time,
                              color: Colors.grey, size: 14),
                          const SizedBox(width: 4),
                          Text(
                            '${data['runtime'] ?? 0} min',
                            style: const TextStyle(color: Colors.white54),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      if (genres.isNotEmpty)
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: genres.map((g) {
                            return Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 4),
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.redAccent),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                g['name'],
                                style: const TextStyle(
                                    color: Colors.redAccent, fontSize: 12),
                              ),
                            );
                          }).toList(),
                        ),
                      const SizedBox(height: 16),
                      const Text(
                        'Overview',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        data['overview'] ?? '',
                        style:
                            const TextStyle(color: Colors.white70, height: 1.6),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'Cast',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: h * 0.15,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: cast.length,
                          itemBuilder: (_, i) => Container(
                            width: w * 0.18,
                            margin: const EdgeInsets.only(right: 10),
                            child: Column(
                              children: [
                                ClipOval(
                                  child: CachedNetworkImage(
                                    imageUrl: cast[i].fullProfileUrl,
                                    width: w * 0.12,
                                    height: w * 0.12,
                                    fit: BoxFit.cover,
                                    errorWidget: (_, __, ___) =>
                                        const CircleAvatar(
                                      child: Icon(Icons.person),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  cast[i].name,
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                      color: Colors.white70, fontSize: 10),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'You Might Also Like',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      recommendations.when(
                        data: (movies) => movies.isEmpty
                            ? const Text(
                                'No recommendations found',
                                style: TextStyle(color: Colors.grey),
                              )
                            : SizedBox(
                                height: h * 0.28,
                                child: ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: movies.length,
                                  itemBuilder: (_, i) {
                                    final m = movies[i];
                                    return GestureDetector(
                                      onTap: () => Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) =>
                                              DetailScreen(movieId: m.id),
                                        ),
                                      ),
                                      child: Container(
                                        width: w * 0.32,
                                        margin:
                                            const EdgeInsets.only(right: 12),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Expanded(
                                              child: ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                child: CachedNetworkImage(
                                                  imageUrl: m.fullPosterUrl,
                                                  width: w * 0.32,
                                                  fit: BoxFit.cover,
                                                  errorWidget: (_, __, ___) =>
                                                      const Icon(
                                                          Icons.broken_image,
                                                          color: Colors.grey),
                                                ),
                                              ),
                                            ),
                                            const SizedBox(height: 6),
                                            Text(
                                              m.title,
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 12,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            Row(
                                              children: [
                                                const Icon(Icons.star,
                                                    color: Colors.amber,
                                                    size: 12),
                                                const SizedBox(width: 3),
                                                Text(
                                                  m.voteAverage
                                                      .toStringAsFixed(1),
                                                  style: const TextStyle(
                                                      color: Colors.grey,
                                                      fontSize: 11),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                        loading: () =>
                            const Center(child: CircularProgressIndicator()),
                        error: (e, _) => Text('Error: $e',
                            style: const TextStyle(color: Colors.red)),
                      ),
                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
          child: Text('Error: $e', style: const TextStyle(color: Colors.red)),
        ),
      ),
    );
  }
}
