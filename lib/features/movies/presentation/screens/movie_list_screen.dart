import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/services.dart';
import '../bloc/movie_bloc.dart';


class MovieListScreen extends StatelessWidget {
  const MovieListScreen({super.key});

  static const channel = MethodChannel("movie_channel");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Movies")),
      body: BlocBuilder<MovieBloc, MovieState>(
        builder: (context, state) {
          if (state is MovieLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is MovieLoaded) {
            return ListView.builder(
              itemCount: state.movies.length,
              itemBuilder: (context, index) {
                final movie = state.movies[index];

                return Card(
                  child: ListTile(
                    leading: Image.network(
                      "https://image.tmdb.org/t/p/w200${movie.posterPath}",
                    ),
                    title: Text(movie.title),
                    subtitle: Text(movie.overview),
                   onTap: () {
  print("CLICKED MOVIE");

  WidgetsBinding.instance.addPostFrameCallback((_) async {
    await const MethodChannel('movie_channel').invokeMethod(
      'selected_movie',
      {
        'title': movie.title ?? '',
      },
    );
  });
}
                  ),
                );
              },
            );
          }
          return const Center(child: Text("Error"));
        },
      ),
    );
  }
}