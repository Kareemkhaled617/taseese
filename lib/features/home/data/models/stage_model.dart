import '../../domain/entities/stage_entity.dart';

class StageModel extends StageEntity {
  const StageModel({
    required super.id,
    required super.name,
    super.img,
    super.endYear,
    required super.systemId,
  });

  factory StageModel.fromJson(Map<String, dynamic> json) {
    return StageModel(
      id: json['id'],
      name: json['name'] ?? '',
      img: json['img'],
      endYear: json['end_year'],
      systemId: json['system_id'],
    );
  }
}
