import 'dart:math';

import 'package:bloc_architecture/bloc/movie_bloc/movie_event.dart';
import 'package:bloc_architecture/bloc/movie_bloc/movie_state.dart';
import 'package:bloc_architecture/data/response/api_response.dart';
import 'package:bloc_architecture/repository/movies/movies_repositories.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MovieBloc extends Bloc<MovieEvent, MovieState> {
  MoviesRepository moviesRepository;
  MovieBloc({required this.moviesRepository})
    : super(MovieState(movieList: ApiResponse.loading())) {
    on<MovieEvent>(fetchMivieListApi);
  }

  Future<void> fetchMivieListApi(
    MovieEvent event,
    Emitter<MovieState> emit,
  ) async {
    await moviesRepository
        .fetchMovies()
        .then((value) {
          emit(state.copyWith(movieList: ApiResponse.completed(value)));
        })
        .onError((error, stackTrace) {
          emit(state.copyWith(movieList: ApiResponse.error(error.toString())));
        });
  }
}
