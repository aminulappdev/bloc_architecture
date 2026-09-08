import 'package:bloc_architecture/config/app_urls.dart';
import 'package:bloc_architecture/data/network/network_api_services.dart';
import 'package:bloc_architecture/model/movies/movies.dart';
import 'package:bloc_architecture/repository/movies/movies_repositories.dart';

class MovieHttpApiRepo implements MoviesRepository {

  final _apiServices = NetworkApiServices();
    
    @override
    Future<MoviesModel> fetchMovies() async {
    final response = await _apiServices.getApi(AppUrls.moviesUrl);
    return MoviesModel.fromJson(response);
  }

  
}

