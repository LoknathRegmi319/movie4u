import '../core/constants.dart';

class TvShow {
  final int id;
  final String name;
  final String overview;
  final String? posterPath;
  final String? backdropPath;
  final double voteAverage;
  final String firstAirDate;
  final List<int> genreIds;

  TvShow({
    required this.id,
    required this.name,
    required this.overview,
    this.posterPath,
    this.backdropPath,
    required this.voteAverage,
    required this.firstAirDate,
    required this.genreIds,
  });

  factory TvShow.fromJson(Map<String, dynamic> json) => TvShow(
        id: json['id'],
        name: json['name'] ?? '',
        overview: json['overview'] ?? '',
        posterPath: json['poster_path'],
        backdropPath: json['backdrop_path'],
        voteAverage: (json['vote_average'] ?? 0).toDouble(),
        firstAirDate: json['first_air_date'] ?? '',
        genreIds: List<int>.from(json['genre_ids'] ?? []),
      );

  String get fullPosterUrl =>
      posterPath != null ? '${AppConstants.imageBaseUrl}$posterPath' : '';
}
