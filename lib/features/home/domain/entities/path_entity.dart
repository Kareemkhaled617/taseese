import 'package:equatable/equatable.dart';

class PathEntity extends Equatable {
  final int id;
  final String name;
  final int systemId;
  final int stageId;
  final int classroomId;
  final int termId;

  const PathEntity({
    required this.id,
    required this.name,
    required this.systemId,
    required this.stageId,
    required this.classroomId,
    required this.termId,
  });

  @override
  List<Object?> get props => [id, name, systemId, stageId, classroomId, termId];
}
