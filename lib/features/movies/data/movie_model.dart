
class Movie {
  final String title;
  final String overview;
  final int id;
  final String posterPath;

  Movie({
    required this.title,
    required this.id,
    required this.overview,
    required this.posterPath,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      title: json['title'],
      id: json['id'],
      overview: json['overview'],
      posterPath: json['poster_path'],
    );
  }
}
