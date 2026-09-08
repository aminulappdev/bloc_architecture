import 'package:bloc_architecture/model/movies/movies.dart';

abstract class MoviesRepository {
  Future<MoviesModel> fetchMovies();
}
