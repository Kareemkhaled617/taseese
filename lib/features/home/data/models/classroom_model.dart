import '../../domain/entities/classroom_entity.dart';

class ClassroomModel extends ClassroomEntity {
  const ClassroomModel({
    required super.id,
    required super.name,
    super.img,
    required super.systemId,
    required super.stageId,
  });

  factory ClassroomModel.fromJson(Map<String, dynamic> json) {
    return ClassroomModel(
      id: json['id'],
      name: json['name'] ?? '',
      img: json['img'],
      systemId: json['system_id'],
      stageId: json['stage_id'],
    );
  }
}
