part of 'get_popular_list_view_cubit.dart';

sealed class GetPopularListViewState extends Equatable {
  const GetPopularListViewState();

  @override
  List<Object> get props => [];
}

final class GetPopularListViewInitial extends GetPopularListViewState {}

final class GetPopularListViewLoading extends GetPopularListViewState {}

final class GetPopularListViewSuccess extends GetPopularListViewState {
  final List<MoviesEntity> movies;

  const GetPopularListViewSuccess({required this.movies});
}

final class GetPopularListViewFailure extends GetPopularListViewState {
  final String errMessage;

  const GetPopularListViewFailure({required this.errMessage});
}
