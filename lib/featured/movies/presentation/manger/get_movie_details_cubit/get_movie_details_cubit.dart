import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/featured/movies/domain/entities/movies_detail_entity.dart';
import 'package:movie_app/featured/movies/domain/use_case/get_movie_details_use_case.dart';

part 'get_movie_details_state.dart';

class GetMovieDetailsCubit extends Cubit<GetMovieDetailsState> {
  GetMovieDetailsCubit(this.getMovieDetailsUseCase)
    : super(GetMovieDetailsInitial());

  final GetMovieDetailsUseCase getMovieDetailsUseCase;

  getMovieDetails(GetMovieDetailsParam moviesId) async {
    emit(GetMovieDetailsLoading());
    final resutl = await getMovieDetailsUseCase(moviesId);
    resutl.fold(
      (failure) {
        emit(GetMovieDetailsFailure(errMessage: failure.errorMessage));
      },
      (moviesDetail) {
        emit(GetMovieDetailsSuccess(moviesDetail: moviesDetail));
      },
    );
  }
}
