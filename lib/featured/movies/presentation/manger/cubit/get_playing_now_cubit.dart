import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:movie_app/featured/movies/domain/entities/movies_entity.dart';
import 'package:movie_app/featured/movies/domain/use_case/get_playing_now_use_case.dart';

part 'get_playing_now_state.dart';

class GetPlayingNowCubit extends Cubit<GetPlayingNowState> {
  GetPlayingNowCubit(this.getPlayingNowUseCase) : super(MoviesInitial());

  final GetPlayingNowUseCase getPlayingNowUseCase;

  getPlayingNow() async {
    emit(MoviesLoading());
    final resutl = await getPlayingNowUseCase.excute();
    resutl.fold(
      (failure) {
        emit(MoviesFailure(errMesage: failure.errorMessage));
      },
      (movies) {
        emit(MoviesSuccess(movies: movies));
      },
    );
  }
}
