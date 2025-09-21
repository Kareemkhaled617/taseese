import 'package:equatable/equatable.dart';
import 'stage_entity.dart';

class SystemEntity extends Equatable {
  final int id;
  final String name;
  final String? img;
  final List<StageEntity> stages;

  const SystemEntity({
    required this.id,
    required this.name,
    this.img,
    this.stages = const [],
  });

  @override
  List<Object?> get props => [id, name, img, stages];
}
