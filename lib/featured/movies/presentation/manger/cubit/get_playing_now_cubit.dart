import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/featured/movies/data/data_source/movies_remote_data_source.dart';
import 'package:movie_app/featured/movies/data/repo/movies_repo_impl.dart';
import 'package:movie_app/featured/movies/domain/entities/movies_entity.dart';
import 'package:movie_app/featured/movies/domain/repo/movies_repo.dart';
import 'package:movie_app/featured/movies/domain/use_case/get_playing_now_use_case.dart';

part 'get_playing_now_state.dart';

class GetPlayingNowCubit extends Cubit<GetPlayingNowState> {
  GetPlayingNowCubit() : super(MoviesInitial());

  getPlayingNow() async {
    MoviesRemoteDataSource moviesRemoteDataSource =
        MoviesRemoteDataSourceImpl();
    MoviesRepo moviesRepo = MoviesRepoImpl(
      moviesRemoteDataSource: moviesRemoteDataSource,
    );
    final resutl = await GetPlayingNowUseCase(moviesRepo: moviesRepo).excute();

    print(resutl);
  }
}
