import 'package:bloc_architecture/config/routes/routes.dart';
import 'package:bloc_architecture/config/routes/routes_name.dart';
import 'package:bloc_architecture/repository/auth/login_repository.dart';
import 'package:bloc_architecture/repository/movies/movie_http_api_repo.dart';
import 'package:bloc_architecture/repository/movies/movies_repositories.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

GetIt getIt = GetIt.instance;
void main() {
  serviceLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key}); 

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      initialRoute: RoutesName.splashScreen,
      onGenerateRoute: Routes.generateRoute,
    );
  }
}

void serviceLocator() {
  getIt.registerLazySingleton<LoginRepository>(() => LoginRepository());
  getIt.registerLazySingleton<MoviesRepository>(() => MovieHttpApiRepo());
}
