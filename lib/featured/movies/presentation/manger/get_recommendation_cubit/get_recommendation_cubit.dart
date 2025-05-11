import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/featured/movies/domain/entities/recammendation_entity.dart';
import 'package:movie_app/featured/movies/domain/use_case/get_recammendation_use_case.dart';

part 'get_recommendation_state.dart';

class GetRecammendationCubit extends Cubit<GetRecammendationState> {
  GetRecammendationCubit(this.recammendationUseCase)
    : super(GetRecammendationInitial());

  final GetRecammendationUseCase recammendationUseCase;

  getRecammendation(GetRecammendationParam moviesId) async {
    final result = await recammendationUseCase(moviesId);

    result.fold(
      (failure) {
        emit(GetRecammendationFailure(errMessage: failure.errorMessage));
      },
      (recammendation) {
        emit(GetRecammendationSuccess(recammendation: recammendation));
      },
    );
  }
}
