import 'package:equatable/equatable.dart';

class RecammendationEntity extends Equatable {
  final int id;
  final String? backdropPath;

  const RecammendationEntity({required this.id, this.backdropPath});

  @override
  List<Object?> get props => [id, backdropPath];
}
