import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/featured/movies/presentation/manger/movies_bloc.dart';
import 'package:movie_app/featured/movies/presentation/manger/movies_event.dart';
import 'package:movie_app/featured/movies/presentation/manger/movies_state.dart';

class MoviesHome extends StatelessWidget {
  const MoviesHome({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MoviesBloc()..add(GetPlayingNowEvent()),
      child: BlocBuilder<MoviesBloc, MoviesState>(
        builder: (context, state) {
          return const Scaffold();
        },
      ),
    );
  }
}
