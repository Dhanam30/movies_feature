import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_feature/core/api_service.dart';
import 'features/movies/presentation/screens/movie_list_screen.dart';
import 'features/movies/presentation/bloc/movie_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BlocProvider(
        create: (_) => MovieBloc(ApiService())..add(LoadMovies()),
        child: const MovieListScreen(),
      ),
    );
  }
}