import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/core/services/service_locator.dart';
import 'package:movie_app/featured/movies/presentation/manger/cubit/get_playing_now_cubit.dart';

class MoviesHome extends StatelessWidget {
  const MoviesHome({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetPlayingNowCubit(getIt())..getPlayingNow(),
      lazy: false,
      child: BlocBuilder<GetPlayingNowCubit, GetPlayingNowState>(
        builder: (context, state) {
          return const Scaffold();
        },
      ),
    );
  }
}
