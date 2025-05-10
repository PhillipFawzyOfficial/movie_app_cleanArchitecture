import 'package:equatable/equatable.dart';

class RecammendationEntity extends Equatable {
  final int id;
  final String backdropPath;

  const RecammendationEntity({required this.id, required this.backdropPath});

  @override
  List<Object?> get props => [id, backdropPath];
}
