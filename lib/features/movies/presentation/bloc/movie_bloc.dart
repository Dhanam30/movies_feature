import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_feature/core/api_service.dart';
import '../../data/movie_model.dart';

abstract class MovieEvent {}
class LoadMovies extends MovieEvent {}

abstract class MovieState {}
class MovieLoading extends MovieState {}
class MovieLoaded extends MovieState {
  final List<Movie> movies;
  MovieLoaded(this.movies);
}
class MovieError extends MovieState {}

class MovieBloc extends Bloc<MovieEvent, MovieState> {
  final ApiService api;

  MovieBloc(this.api) : super(MovieLoading()) {
    on<LoadMovies>((event, emit) async {
      try {
        final movies = await api.fetchMovies();
        emit(MovieLoaded(movies));
      } catch (_) {
        emit(MovieError());
      }
    });
  }
}