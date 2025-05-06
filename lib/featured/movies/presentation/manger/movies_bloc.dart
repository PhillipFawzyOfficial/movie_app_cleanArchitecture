import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/featured/movies/data/data_source/movies_remote_data_source.dart';
import 'package:movie_app/featured/movies/data/repo/movies_repo_impl.dart';
import 'package:movie_app/featured/movies/domain/repo/movies_repo.dart';
import 'package:movie_app/featured/movies/domain/use_case/get_playing_now_use_case.dart';
import 'package:movie_app/featured/movies/presentation/manger/movies_event.dart';
import 'package:movie_app/featured/movies/presentation/manger/movies_state.dart';

class MoviesBloc extends Bloc<MoviesEvent, MoviesState> {
  MoviesBloc() : super(MoviesInitial()) {
    on<GetPlayingNowEvent>((event, emit) async {
      MoviesRemoteDataSource moviesRemoteDataSource =
          MoviesRemoteDataSourceImpl();
      MoviesRepo moviesRepo = MoviesRepoImpl(
        moviesRemoteDataSource: moviesRemoteDataSource,
      );
      var result = await GetPlayingNowUseCase(moviesRepo: moviesRepo).excute();
      result.fold(
        (l) => emit(MoviesFailure(errMesage: l.errorMessage)),

        (r) => emit(MoviesSuccess(movies: r)),
      );
    });
  }
}
