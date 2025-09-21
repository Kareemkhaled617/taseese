import '../../domain/entities/path_entity.dart';

class PathModel extends PathEntity {
  const PathModel({
    required super.id,
    required super.name,
    required super.systemId,
    required super.stageId,
    required super.classroomId,
    required super.termId,
  });

  factory PathModel.fromJson(Map<String, dynamic> json) {
    return PathModel(
      id: json['id'],
      name: json['name'] ?? '',
      systemId: json['system_id'],
      stageId: json['stage_id'],
      classroomId: json['classroom_id'],
      termId: json['term_id'],
    );
  }
}
