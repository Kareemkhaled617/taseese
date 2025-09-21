import '../../domain/entities/term_entity.dart';

class TermModel extends TermEntity {
  const TermModel({
    required super.id,
    required super.name,
    super.price,
    super.img,
    required super.termNum,
    required super.systemId,
    required super.stageId,
    required super.classroomId,
    super.pathsCount = 0,
  });

  factory TermModel.fromJson(Map<String, dynamic> json) {
    return TermModel(
      id: json['id'],
      name: json['name'] ?? '',
      price: json['price'],
      img: json['img'],
      termNum: json['term_num'] ?? 1,
      systemId: json['system_id'],
      stageId: json['stage_id'],
      classroomId: json['classroom_id'],
      pathsCount: json['paths_count'] ?? 0,
    );
  }
}
