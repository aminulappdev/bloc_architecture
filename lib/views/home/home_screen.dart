import 'package:bloc_architecture/bloc/movie_bloc/movie_bloc.dart';
import 'package:bloc_architecture/bloc/movie_bloc/movie_event.dart';
import 'package:bloc_architecture/bloc/movie_bloc/movie_state.dart';
import 'package:bloc_architecture/config/routes/routes_name.dart';
import 'package:bloc_architecture/main.dart';
import 'package:bloc_architecture/services/storage/local_storage.dart';
import 'package:bloc_architecture/utils/enums.dart' show Status;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late MovieBloc movieBloc;

  @override
  void initState() {
    super.initState();

    movieBloc = MovieBloc(moviesRepository: getIt());
  }

  @override
  void dispose() {
    movieBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Screen'),
        actions: [
          IconButton(
            onPressed: () {
              LocalStorage localStorage = LocalStorage();
              localStorage.clearValue('token').then((value) {
                localStorage.clearValue('isLogin').then((value) {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    RoutesName.loginScreen,
                    (route) => false,
                  );
                });
              });
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),

      body: BlocProvider(
        create: (context) => movieBloc..add(MovieFetchEvent()),
        child: BlocBuilder<MovieBloc, MovieState>(
          builder: (context, state) {
            switch (state.movieList.status) {
              case Status.loading:
                return const Center(child: CircularProgressIndicator());
              case Status.completed:
                if (state.movieList.data == null) {
                  return Text(state.movieList.message.toString());
                }
                final movies = state.movieList.data!;
                return ListView.builder(
                  itemCount: movies.tvShows.length,
                  itemBuilder: (context, index) {
                    final movie = movies.tvShows[index];
                    return ListTile(title: Text(movie.name.toString()));
                  },
                );
              case Status.error:
                if (state.movieList.message == 'No Internet Connection') {
                  return const Center(child: Text('No Internet Connection'));
                }
                return Center(child: Text(state.movieList.message.toString()));
              default:
                return Container();
            }
          },
        ),
      ),
    );
  }
}
