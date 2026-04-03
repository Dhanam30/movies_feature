
import 'package:dio/dio.dart';
import '../features/movies/data/movie_model.dart';

class ApiService {
  final Dio dio = Dio();

  Future<List<Movie>> fetchMovies() async {
    final response = await dio.get(
      "https://api.themoviedb.org/3/movie/popular",
      queryParameters: {
        "api_key": "f74c200bfc69e0f2162b914025071247",
      },
    );

    return (response.data['results'] as List)
        .map((e) => Movie.fromJson(e))
        .toList();
  }
}
