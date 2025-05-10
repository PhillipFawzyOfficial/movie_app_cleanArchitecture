import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/core/use_case/base_use_case.dart';
import 'package:movie_app/featured/movies/domain/entities/movies_entity.dart';
import 'package:movie_app/featured/movies/domain/use_case/get_popular_list_view_use_case.dart';

part 'get_popular_list_view_state.dart';

class GetPopularListViewCubit extends Cubit<GetPopularListViewState> {
  GetPopularListViewCubit(this.getPopularListViewUseCase)
    : super(GetPopularListViewInitial());

  final GetPopularListViewUseCase getPopularListViewUseCase;

  getPopularListView() async {
    emit(GetPopularListViewLoading());
    final resutl = await getPopularListViewUseCase(NoParam());
    resutl.fold(
      (failure) {
        emit(GetPopularListViewFailure(errMessage: failure.errorMessage));
      },
      (movies) {
        emit(GetPopularListViewSuccess(movies: movies));
      },
    );
  }
}
