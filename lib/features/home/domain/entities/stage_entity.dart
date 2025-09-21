import 'package:equatable/equatable.dart';

class StageEntity extends Equatable {
  final int id;
  final String name;
  final String? img;
  final String? endYear;
  final int systemId;

  const StageEntity({
    required this.id,
    required this.name,
    this.img,
    this.endYear,
    required this.systemId,
  });

  @override
  List<Object?> get props => [id, name, img, endYear, systemId];
}
