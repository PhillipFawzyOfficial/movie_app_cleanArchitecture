import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/core/use_case/base_use_case.dart';

import 'package:movie_app/featured/movies/domain/entities/movies_entity.dart';
import 'package:movie_app/featured/movies/domain/use_case/get_playing_now_use_case.dart';

part 'get_playing_now_state.dart';

class GetPlayingNowCubit extends Cubit<GetPlayingNowState> {
  GetPlayingNowCubit(this.getPlayingNowUseCase) : super(PlayNowMoviesInitial());

  final GetPlayingNowUseCase getPlayingNowUseCase;

  getPlayingNow() async {
    emit(PlayNowMoviesLoading());
    final resutl = await getPlayingNowUseCase(NoParam());
    resutl.fold(
      (failure) {
        emit(PlayNowMoviesFailure(errMesage: failure.errorMessage));
      },
      (movies) {
        emit(PlayNowMoviesSuccess(movies: movies));
      },
    );
  }
}
