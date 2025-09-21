import 'package:equatable/equatable.dart';

class ClassroomEntity extends Equatable {
  final int id;
  final String name;
  final String? img;
  final int systemId;
  final int stageId;

  const ClassroomEntity({
    required this.id,
    required this.name,
    this.img,
    required this.systemId,
    required this.stageId,
  });

  @override
  List<Object?> get props => [id, name, img, systemId, stageId];
}
