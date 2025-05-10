import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/core/use_case/base_use_case.dart';
import 'package:movie_app/featured/movies/domain/entities/movies_entity.dart';
import 'package:movie_app/featured/movies/domain/use_case/get_top_rating_list_view_use_case.dart';

part 'get_top_rating_list_view_state.dart';

class GetTopRatingListViewCubit extends Cubit<GetTopRatingListViewState> {
  GetTopRatingListViewCubit(this.getTopRatingListViewUseCase)
    : super(GetTopRatingListViewInitial());

  final GetTopRatingListViewUseCase getTopRatingListViewUseCase;
  getTopratingListView() async {
    emit(GetTopRatingListViewLoading());
    final result = await getTopRatingListViewUseCase(NoParam());

    result.fold(
      (failure) {
        emit(GetTopRatingListViewFailure(errMesage: failure.errorMessage));
      },
      (movies) {
        emit(GetTopRatingListViewSuccess(movies: movies));
      },
    );
  }
}
