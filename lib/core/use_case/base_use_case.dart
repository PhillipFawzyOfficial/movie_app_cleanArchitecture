import 'package:dartz/dartz.dart';
import 'package:movie_app/core/error/failure.dart';

abstract class BaseUseCase<T, param> {
  Future<Either<Failure, T>> call(param param);
}

class NoParam {}
