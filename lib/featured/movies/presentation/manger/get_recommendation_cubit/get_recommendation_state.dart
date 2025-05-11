part of 'get_recommendation_cubit.dart';

sealed class GetRecammendationState extends Equatable {
  const GetRecammendationState();

  @override
  List<Object> get props => [];
}

final class GetRecammendationInitial extends GetRecammendationState {}

final class GetRecammendationLoading extends GetRecammendationState {}

final class GetRecammendationSuccess extends GetRecammendationState {
  final List<RecammendationEntity> recammendation;

  const GetRecammendationSuccess({required this.recammendation});
}

final class GetRecammendationFailure extends GetRecammendationState {
  final String errMessage;

  const GetRecammendationFailure({required this.errMessage});
}
