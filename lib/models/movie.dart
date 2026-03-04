class Movie {
  final String title;
  final String imageUrl;
  final String description;
  final double rating;
  final int year;
  final String director;
  final List<Map<String, String>> cast;
  final List<Map<String, String>> reviews;

  bool isInWatchlist;
  bool isWatched;

  Movie({
    required this.title,
    required this.imageUrl,
    required this.description,
    required this.rating,
    required this.year,
    required this.director,
    required this.cast,
    required this.reviews,
    this.isInWatchlist = false,
    this.isWatched = false,
  });
}
