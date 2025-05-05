import 'package:flutter/material.dart';
import 'package:movie_app/featured/movies/data/data_source/movies_remote_data_source.dart';
import 'package:movie_app/featured/movies/data/repo/movies_repo_impl.dart';
import 'package:movie_app/featured/movies/domain/repo/movies_repo.dart';
import 'package:movie_app/featured/movies/domain/use_case/get_playing_now_use_case.dart';

class MoviesHome extends StatefulWidget {
  const MoviesHome({super.key});

  @override
  State<MoviesHome> createState() => _MoviesHomeState();
}

class _MoviesHomeState extends State<MoviesHome> {
  @override
  void initState() {
    super.initState();
    getdata();
  }

  void getdata() async {
    MoviesRemoteDataSource moviesRemoteDataSource =
        MoviesRemoteDataSourceImpl();
    MoviesRepo moviesRepo = MoviesRepoImpl(
      moviesRemoteDataSource: moviesRemoteDataSource,
    );
    final result = await GetPlayingNowUseCase(moviesRepo: moviesRepo).excute();

    print(result);
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold();
  }
}
