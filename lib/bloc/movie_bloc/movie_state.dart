import 'package:bloc_architecture/data/response/api_response.dart';
import 'package:bloc_architecture/model/movies/movies.dart';
import 'package:equatable/equatable.dart';

class MovieState extends Equatable {
  final ApiResponse<MoviesModel> movieList;
  const MovieState({required this.movieList});

  MovieState copyWith({
    ApiResponse<MoviesModel>? movieList,
  }) {
    return MovieState(
      movieList: movieList ?? this.movieList,
    );
  }

  @override
  List<Object> get props => [movieList];
}
