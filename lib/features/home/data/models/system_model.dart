import '../../domain/entities/system_entity.dart';
import 'stage_model.dart';

class SystemModel extends SystemEntity {
  const SystemModel({
    required super.id,
    required super.name,
    super.img,
    super.stages = const [],
  });

  factory SystemModel.fromJson(Map<String, dynamic> json) {
    final stagesJson = (json['stages'] as List?) ?? const [];
    return SystemModel(
      id: json['id'],
      name: json['name'] ?? '',
      img: json['img'],
      stages: stagesJson.map((e) => StageModel.fromJson(e)).toList(),
    );
  }
}
