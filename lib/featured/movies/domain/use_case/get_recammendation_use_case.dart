import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:movie_app/core/error/failure.dart';
import 'package:movie_app/core/use_case/base_use_case.dart';
import 'package:movie_app/featured/movies/domain/entities/recammendation_entity.dart';
import 'package:movie_app/featured/movies/domain/repo/movies_repo.dart';

class GetRecammendationUseCase
    extends BaseUseCase<List<RecammendationEntity>, GetRecammendationParam> {
  final MoviesRepo moviesRepo;

  GetRecammendationUseCase({required this.moviesRepo});
  @override
  Future<Either<Failure, List<RecammendationEntity>>> call(
    GetRecammendationParam param,
  ) async {
    return await moviesRepo.getRecammendation(param);
  }
}

class GetRecammendationParam extends Equatable {
  final int moviesId;

  const GetRecammendationParam({required this.moviesId});

  @override
  List<Object?> get props => [moviesId];
}
